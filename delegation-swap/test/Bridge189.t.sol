// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface IBM { function bridge2Eth(address, uint256, uint256, bytes memory) external payable; function nonces(address, uint256) external view returns (uint256); }
interface INFT { function ownerOf(uint256) external view returns (address); function exists(uint256) external view returns (bool); function transferFrom(address, address, uint256) external; }
// the code the fresh key K delegates to for one transaction (EIP-7702)
contract OneShot {
    function go(address m, address col, uint256 id, bytes calldata s, address to, address back) external {
        IBM(m).bridge2Eth(col, id, 0, s);
        INFT(col).transferFrom(address(this), to, id);
        IOwnable(m).transferOwnership(back);
    }
}
contract Bridge189Test is Base {
    address constant M = 0x189d2ea2cf7E0073b29DD5E5108d337cef6841cE;
    address constant COL = 0x04a65E2f51274493dAff25F12B050e42e2435540;
    uint256 constant ID = 987654;
    function voucher(uint256 pk, address caller, uint256 id) internal view returns (bytes memory) {
        return sig(pk, ethHash(keccak256(abi.encodePacked(caller, M, COL, id, uint256(0), IBM(M).nonces(COL, id)))));
    }
    function b2e(uint256 id, bytes memory s) internal pure returns (bytes memory) { return abi.encodeCall(IBM.bridge2Eth, (COL, id, 0, s)); }
    function test_route() public {
        vm.createSelectFork(vm.envString("RPC"), 26600000);
        address admin = IOwnable(M).owner(); address K = vm.addr(FRESH);
        emit log_named_address("owner today", admin);
        // before: a forged owner key mints. A test key stands in for the recovered one.
        uint256 s = vm.snapshotState();
        vm.prank(admin); IOwnable(M).transferOwnership(vm.addr(OLD));
        accepted(THIEF, M, b2e(ID, voucher(OLD, THIEF, ID)), "before the change, the owner key's voucher mints an NFT to a thief");
        eq(INFT(COL).ownerOf(ID), THIEF, "the thief holds the NFT");
        vm.revertToState(s);
        // the route
        OneShot code = new OneShot(); bytes32 n2 = keccak256("next");
        PQOwner C = new PQOwner();
        vm.prank(admin); IOwnable(M).transferOwnership(address(C));
        eq(IOwnable(M).owner(), address(C), "the owner hands the bridge to C");
        bytes memory ks = voucher(FRESH, K, ID);
        Call[] memory c = new Call[](2);
        c[0] = Call(M, abi.encodeCall(IOwnable.transferOwnership, (K)));
        c[1] = Call(K, abi.encodeCall(OneShot.go, (M, COL, ID, ks, USER, address(C))));
        C.arm(commit("secret", c, n2));
        refused(admin, M, abi.encodeCall(IOwnable.transferOwnership, (THIEF)), "the old owner passing ownership on");
        refused(THIEF, M, b2e(ID, voucher(OLD, THIEF, ID)), "the old owner key's voucher while C owns the bridge");
        refused(K, M, b2e(ID, ks), "K's voucher while C owns the bridge");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        Call[] memory bad = new Call[](1); bad[0] = Call(M, abi.encodeCall(IOwnable.transferOwnership, (THIEF)));
        refused(THIEF, address(C), runData("secret", bad, n2), "a copied proof with other calls");
        yes(!INFT(COL).exists(ID), "the NFT does not exist yet");
        vm.signAndAttachDelegation(address(code), FRESH);
        accepted(ANY, address(C), runData("secret", c, n2), "one transaction: ownership to K, K's voucher, NFT forwarded, ownership back");
        eq(INFT(COL).ownerOf(ID), USER, "the rightful recipient holds the NFT");
        eq(IOwnable(M).owner(), address(C), "C owns the bridge again");
        refused(K, M, b2e(ID, ks), "replay of K's voucher");
        refused(THIEF, M, b2e(ID + 1, voucher(FRESH, THIEF, ID + 1)), "a new voucher from K's exposed key");
        refused(K, M, abi.encodeCall(IOwnable.transferOwnership, (THIEF)), "K passing ownership on");
        refused(THIEF, address(C), runData("secret", c, n2), "the same proof a second time");
    }
}
