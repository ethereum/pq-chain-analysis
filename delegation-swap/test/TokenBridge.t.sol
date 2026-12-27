// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface ITB { struct Sig { uint8 v; bytes32 r; bytes32 s; } function withdraw(address, uint256, uint256, bytes32, Sig calldata) external; function addSigner(address) external; function renounceSigner() external; function isSigner(address) external view returns (bool); }
// the code K delegates to in the recorded run: only the new contract can make K leave the signer list
contract Leave { address immutable boss; constructor(address b) { boss = b; } function leave(address b) external { require(msg.sender == boss); ITB(b).renounceSigner(); } }
contract Stay { function leave(address) external {} }
// C with one more rule: K must run the approved code before it is listed
contract GuardedOwner2 {
    bytes32 public commitment; address immutable deployer = msg.sender;
    function arm(bytes32 c) external { require(msg.sender == deployer && commitment == 0, "armed"); commitment = c; }
    function run(bytes calldata secret, Call[] calldata calls, bytes32 next, address who, address code) external {
        require(keccak256(abi.encode(secret, calls, next, who, code)) == commitment, "stand-in PQ check failed");
        require(who.codehash == keccak256(abi.encodePacked(hex"ef0100", code)), "delegated code changed");
        commitment = next;
        for (uint256 i; i < calls.length; i++) { (bool ok, bytes memory r) = calls[i].to.call(calls[i].data); if (!ok) assembly { revert(add(r, 32), mload(r)) } }
    }
}
contract TokenBridgeTest is Base {
    address constant A = 0x884Edd7637165c24149aEB91AabB71e25D2a1EDf;
    IERC20 constant T = IERC20(0xBbd900e05b4aF2124390D206F70bc4E583B1bE85);
    function wd(uint256 pk, address caller, uint256 amt, bytes32 id) internal pure returns (bytes memory) {
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(pk, ethHash(keccak256(abi.encodePacked(A, caller, address(T), amt, uint256(56), uint256(1), id))));
        return abi.encodeCall(ITB.withdraw, (address(T), amt, 56, id, ITB.Sig(v, r, s)));
    }
    function handover(address C) internal {
        address s1 = vm.envAddress("S1"); address s2 = vm.envAddress("S2");
        vm.prank(s1); ITB(A).addSigner(C); vm.prank(s1); ITB(A).renounceSigner(); vm.prank(s2); ITB(A).renounceSigner();
    }
    function calls(address C, address K, uint256 amt) internal pure returns (Call[] memory c) {
        c = new Call[](4);
        c[0] = Call(A, abi.encodeCall(ITB.addSigner, (K))); c[1] = Call(A, wd(FRESH, C, amt, "1"));
        c[2] = Call(address(T), abi.encodeWithSignature("transfer(address,uint256)", USER, amt * 8 / 10)); c[3] = Call(K, abi.encodeCall(Leave.leave, (A)));
    }
    function test_swapped_code_keeps_the_key() public {
        vm.createSelectFork(vm.envString("RPC"), 26700000); uint256 held = T.balanceOf(A); address K = vm.addr(FRESH);
        PQOwner C = new PQOwner(); Stay evil = new Stay(); handover(address(C));
        Call[] memory c = calls(address(C), K, held / 2); C.arm(commit("s", c, bytes32("n")));
        vm.signAndAttachDelegation(address(evil), FRESH); accepted(THIEF, THIEF, "", "the forger points K at his own code");
        accepted(ANY, address(C), runData("s", c, bytes32("n")), "C's transaction as approved");
        yes(ITB(A).isSigner(K), "K IS STILL ON THE SIGNER LIST"); uint256 rest = T.balanceOf(A);
        accepted(THIEF, A, wd(FRESH, THIEF, rest, "2"), "a withdrawal forged with K"); yes(T.balanceOf(A) < rest / 1000 + 1 && T.balanceOf(THIEF) > 0, "THE FORGER TOOK WHAT WAS LEFT");
        emit log_named_uint("held before", held); emit log_named_uint("taken from the bridge", rest);
    }
    function test_guarded() public {
        vm.createSelectFork(vm.envString("RPC"), 26700000); uint256 held = T.balanceOf(A); address K = vm.addr(FRESH);
        GuardedOwner2 C = new GuardedOwner2(); Stay evil = new Stay(); Leave good = new Leave(address(C)); handover(address(C));
        Call[] memory c = calls(address(C), K, held / 2); C.arm(keccak256(abi.encode(bytes("s"), c, bytes32("n"), K, address(good))));
        bytes memory d = abi.encodeCall(GuardedOwner2.run, ("s", c, bytes32("n"), K, address(good))); uint256 s = vm.snapshotState();
        vm.signAndAttachDelegation(address(evil), FRESH); accepted(THIEF, THIEF, "", "the forger points K at his own code");
        refused(ANY, address(C), d, "C's transaction after the swap"); yes(!ITB(A).isSigner(K) && T.balanceOf(A) == held, "K is not a signer and nothing left the bridge");
        vm.revertToState(s);
        vm.signAndAttachDelegation(address(good), FRESH); accepted(ANY, address(C), d, "without a swap the same transaction pays");
        yes(T.balanceOf(USER) > 0 && !ITB(A).isSigner(K), "the receiver is paid and K is off the list");
        refused(THIEF, A, wd(FRESH, THIEF, T.balanceOf(A), "2"), "a withdrawal forged with K afterwards");
    }
}
