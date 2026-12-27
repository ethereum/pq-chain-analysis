// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface IRewards { struct Recipient { uint256 chainId; uint256 cycle; address wallet; uint256 amount; } function claim(Recipient calldata, uint8, bytes32, bytes32) external; function setSigner(address) external; function rewardsSigner() external view returns (address); }
// the code the claimant's own account delegates to (EIP-7702), so that the claim comes from the claimant inside C's transaction
contract Claimer { function go(address r, IRewards.Recipient calldata x, uint8 v, bytes32 a, bytes32 b) external { IRewards(r).claim(x, v, a, b); } }
contract RewardsTest is Base {
    address constant R = 0x086B9734D33783Bbe4fBc8249DF4C686aAe27054;
    IERC20 constant WETH = IERC20(0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2);
    uint256 constant ME = uint256(keccak256("the claimant's own key"));
    function rec(address w, uint256 a) internal pure returns (IRewards.Recipient memory) { return IRewards.Recipient(1, 1, w, a); }
    function rsv(uint256 key, IRewards.Recipient memory x) internal pure returns (uint8, bytes32, bytes32) {
        bytes32 dom = keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"), keccak256("TOKE Distribution"), keccak256("1"), uint256(1), R));
        return vm.sign(key, keccak256(abi.encodePacked("\x19\x01", dom, keccak256(abi.encode(keccak256("Recipient(uint256 chainId,uint256 cycle,address wallet,uint256 amount)"), x)))));
    }
    function claim(uint256 key, address w, uint256 a) internal pure returns (bytes memory) { (uint8 v, bytes32 r, bytes32 s) = rsv(key, rec(w, a)); return abi.encodeCall(IRewards.claim, (rec(w, a), v, r, s)); }
    function test_route() public {
        vm.createSelectFork(vm.envString("RPC"), 26638000);
        address admin = IOwnable(R).owner(); address K = vm.addr(FRESH); address user = vm.addr(ME); uint256 all = WETH.balanceOf(R);
        uint256 s = vm.snapshotState();
        vm.prank(admin); IRewards(R).setSigner(vm.addr(OLD));
        accepted(THIEF, R, claim(OLD, THIEF, all), "before the change, a claim forged with the signer key takes everything");
        yes(WETH.balanceOf(THIEF) == all && WETH.balanceOf(R) == 0, "a thief holds all the WETH");
        vm.revertToState(s);

        vm.prank(admin); IRewards(R).setSigner(vm.addr(OLD));
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2"); Claimer code = new Claimer();
        vm.prank(admin); IOwnable(R).transferOwnership(address(C));
        Call[] memory h = new Call[](1); h[0] = Call(R, abi.encodeCall(IRewards.setSigner, (address(C))));
        uint256 due = 1 ether; (uint8 v, bytes32 a, bytes32 b) = rsv(FRESH, rec(user, due));
        Call[] memory c = new Call[](3);
        c[0] = Call(R, abi.encodeCall(IRewards.setSigner, (K)));
        c[1] = Call(user, abi.encodeCall(Claimer.go, (R, rec(user, due), v, a, b)));
        c[2] = Call(R, abi.encodeCall(IRewards.setSigner, (address(C))));
        bytes32 n1 = commit("s2", c, n2); C.arm(commit("s1", h, n1));
        eq(IOwnable(R).owner(), address(C), "C owns the distributor");
        accepted(ANY, address(C), runData("s1", h, n1), "C removes the forgeable signer");
        refused(admin, R, abi.encodeCall(IRewards.setSigner, (THIEF)), "the old owner setting a signer");
        refused(THIEF, R, claim(OLD, THIEF, all), "a claim forged with the old key");
        refused(user, R, claim(FRESH, user, due), "K's signature before the transaction");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        Call[] memory bad = new Call[](1); bad[0] = Call(R, abi.encodeCall(IRewards.setSigner, (THIEF)));
        refused(THIEF, address(C), runData("s2", bad, n2), "a copied proof with other calls");
        vm.signAndAttachDelegation(address(code), ME);
        accepted(ANY, address(C), runData("s2", c, n2), "one transaction: K becomes signer, the claimant claims, K is removed");
        yes(WETH.balanceOf(user) == due && WETH.balanceOf(R) == all - due, "the claimant holds 1 WETH, the rest stays");
        eq(IRewards(R).rewardsSigner(), address(C), "the signer slot names C, which has no key");
        refused(THIEF, R, claim(FRESH, THIEF, all - due), "a claim forged with K's exposed key");
        refused(user, R, claim(FRESH, user, due), "replay of K's signature");
        refused(THIEF, address(C), runData("s2", c, n2), "the same proof a second time");
    }
}
