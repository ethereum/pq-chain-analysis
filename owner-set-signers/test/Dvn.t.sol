// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
// Verifiers with verify(header, payloadHash, confirmations, signature): the signer signs (header, payloadHash, chainid).
interface IDVN { function verify(bytes calldata, bytes32, uint64, bytes calldata) external; function setDvnSigner(address) external; function setSigner(address, bool) external; function setKeeper(address) external; function keeper() external view returns (address); }
contract DvnTest is Base {
    uint32 constant EID = 30416;
    function vdata(uint256 pk, Pkt memory p) internal view returns (bytes memory) {
        return abi.encodeCall(IDVN.verify, (p.header, p.payloadHash, 1000, sig(pk, ethHash(keccak256(abi.encodePacked(p.header, p.payloadHash, block.chainid))))));
    }
    function msgTo(address token, address to, bytes32 g) internal view returns (Pkt memory) {
        return packet(EID, bytes32(uint256(uint160(token))), token, abi.encodePacked(bytes32(uint256(uint160(to))), uint64(1_000_000e6)), g);
    }
    function run(address dvn, address token, address sgn2) internal {
        vm.createSelectFork(vm.envString("RPC"), 26700000);
        bool many = sgn2 != address(0); // a list of signers
        (bool hk,) = dvn.staticcall(abi.encodeCall(IDVN.keeper, ())); // a keeper that can set signers too
        address admin = IOwnable(dvn).owner(); address K = vm.addr(FRESH);
        uint256 s = vm.snapshotState();
        // before: a test key stands in for the recovered one
        vm.prank(admin); if (many) IDVN(dvn).setSigner(vm.addr(OLD), true); else IDVN(dvn).setDvnSigner(vm.addr(OLD));
        Pkt memory f = msgTo(token, THIEF, keccak256("forged"));
        accepted(THIEF, dvn, vdata(OLD, f), "before the change, the verifier passes a message forged with its key");
        accepted(THIEF, address(ULN), commitData(f), "the forged message is committed");
        accepted(THIEF, address(EP), receiveData(f), "the forged message is delivered");
        yes(IERC20(token).balanceOf(THIEF) == 1_000_000e18, "a thief holds 1,000,000 minted tokens");
        vm.revertToState(s);
        // the handover: the forgeable key is the signer until C is in charge
        vm.prank(admin); if (many) IDVN(dvn).setSigner(vm.addr(OLD), true); else IDVN(dvn).setDvnSigner(vm.addr(OLD));
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2");
        vm.prank(admin); IOwnable(dvn).transferOwnership(address(C));
        Call[] memory h = new Call[](many ? 4 : hk ? 2 : 1);
        if (many) {
            h[0] = Call(dvn, abi.encodeCall(IDVN.setKeeper, (address(C))));
            h[1] = Call(dvn, abi.encodeCall(IDVN.setSigner, (vm.addr(OLD), false)));
            h[2] = Call(dvn, abi.encodeCall(IDVN.setSigner, (0x935C568ecfc37CFb449c06F59A99671BcC720000, false)));
            h[3] = Call(dvn, abi.encodeCall(IDVN.setSigner, (sgn2, false)));
        } else {
            h[0] = Call(dvn, abi.encodeCall(IDVN.setDvnSigner, (address(C))));
            if (hk) h[1] = Call(dvn, abi.encodeCall(IDVN.setKeeper, (address(C))));
        }
        address keeper0 = hk ? IDVN(dvn).keeper() : address(0);
        if (hk) {
            uint256 s2 = vm.snapshotState();
            accepted(keeper0, dvn, many ? abi.encodeCall(IDVN.setSigner, (THIEF, true)) : abi.encodeCall(IDVN.setDvnSigner, (THIEF)), "before C takes that role, the keeper can still name a signer");
            vm.revertToState(s2);
        }
        // the first run's commitment names the second run
        Pkt memory p = msgTo(token, USER, keccak256("genuine"));
        Call[] memory c = new Call[](5);
        c[0] = Call(dvn, many ? abi.encodeCall(IDVN.setSigner, (K, true)) : abi.encodeCall(IDVN.setDvnSigner, (K)));
        c[1] = Call(dvn, vdata(FRESH, p));
        c[2] = Call(dvn, many ? abi.encodeCall(IDVN.setSigner, (K, false)) : abi.encodeCall(IDVN.setDvnSigner, (address(C))));
        c[3] = Call(address(ULN), commitData(p));
        c[4] = Call(address(EP), receiveData(p));
        bytes32 n1 = commit("s2", c, n2);
        C.arm(commit("s1", h, n1));
        eq(IOwnable(dvn).owner(), address(C), "C owns the verifier");
        accepted(ANY, address(C), runData("s1", h, n1), many ? "C removes every signer and takes the keeper's role" : hk ? "C removes the forgeable signer and takes the keeper's role" : "C removes the forgeable signer");
        if (hk) {
            eq(IDVN(dvn).keeper(), address(C), "the keeper is C");
            refused(keeper0, dvn, many ? abi.encodeCall(IDVN.setSigner, (THIEF, true)) : abi.encodeCall(IDVN.setDvnSigner, (THIEF)), "the old keeper setting a signer");
            refused(keeper0, dvn, abi.encodeCall(IDVN.setKeeper, (THIEF)), "the old keeper naming a keeper");
        }
        refused(admin, dvn, many ? abi.encodeCall(IDVN.setSigner, (THIEF, true)) : abi.encodeCall(IDVN.setDvnSigner, (THIEF)), "the old owner setting a signer");
        refused(THIEF, dvn, vdata(OLD, f), "a message forged with the old key");
        refused(THIEF, dvn, vdata(FRESH, p), "K's signature before the transaction");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        Call[] memory bad = new Call[](1); bad[0] = Call(dvn, abi.encodeCall(IOwnable.transferOwnership, (THIEF)));
        refused(THIEF, address(C), runData("s2", bad, n2), "a copied proof with other calls");
        // a forger who recovers K while the transaction is pending swaps the code of K's account first
        vm.signAndAttachDelegation(address(new Snatcher()), FRESH);
        accepted(THIEF, THIEF, "", "a forger with K's key points K's account at his own code");
        yes(K.code.length == 23, "K's account runs the forger's code");
        accepted(ANY, address(C), runData("s2", c, n2), "one transaction: K becomes signer, passes the message, is removed; the message is delivered");
        yes(IERC20(token).balanceOf(USER) == 1_000_000e18, "the rightful recipient holds 1,000,000 tokens");
        eq(IOwnable(dvn).owner(), address(C), "C still owns the verifier");
        Pkt memory g = msgTo(token, THIEF, keccak256("forged later"));
        refused(THIEF, dvn, vdata(FRESH, g), "a new message forged with K's exposed key");
        refused(THIEF, dvn, vdata(OLD, g), "a new message forged with the old key");
        refused(THIEF, address(ULN), commitData(g), "committing a message the verifier has not passed");
        refused(THIEF, address(C), runData("s2", c, n2), "the same proof a second time");
    }
    function test_multipools_5db1ccc7() public { run(0x5dB1CCC7f96c0E08E584a5c976BF7339155Fd649, 0xe2432118B34c36D0f8f1085e57E6f923190Df964, address(0)); }
    function test_5c9e2fbe() public { run(0x5C9e2fBE672D29562A955B7B7cb11c804f460000, 0x39eDE40a8B26962AC0B8a9eF403afd0cA0D4175b, address(0)); }
    function test_82931035() public { run(0x829310352947Cc868c910DD133038Bd837EF0000, 0xFfdf46706c5fC8e808b9132a7AE368e31d514f82, 0xD251f0a8Add55EB91251E3c887855c88f2A10000); }
}
