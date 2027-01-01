// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface Vm { function addr(uint256) external pure returns (address); function sign(uint256, bytes32) external pure returns (uint8, bytes32, bytes32); function prank(address) external; function startPrank(address) external; function stopPrank() external; function roll(uint256) external; function snapshotState() external returns (uint256); function revertToState(uint256) external returns (bool); function createSelectFork(string calldata, uint256) external returns (uint256); function getBlockNumber() external view returns (uint256); }
contract Test { Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D); event log_named_uint(string k, uint256 v); event log_named_string(string k, string v); event log_named_bytes(string k, bytes v); }
// Can a node get its bond out before or while a forged double vote takes it? Three staking contracts of one Monero bridge, fork of block 26,750,000.
interface S {
    function stake() external; function requestExit() external; function releaseExit() external; function release() external;
    function setAllowed(address[] calldata a, bool v) external; function deployer() external view returns (address);
    function lockBlocks() external view returns (uint64); function drainBlocks() external view returns (uint64);
    function slash(uint8 k, bytes calldata e) external;
}
interface T { function transfer(address, uint256) external returns (bool); function approve(address, uint256) external returns (bool); function balanceOf(address) external view returns (uint256); }
struct V { uint8 kind; bytes32 chainId; uint64 height; uint32 round; bytes32 blockHash; }
struct C { bytes32 ledgerId; uint64 height; uint32 round; uint8 kind; bytes32 blockHash; }
interface S3 { function slash(C calldata a, bytes calldata sa, C calldata b, bytes calldata sb) external; }
contract ExitTest is Test {
    uint256 K = 0xA11CE; address N; address ME = address(0xA77AC);
    function setUp() public { vm.createSelectFork("http://127.0.0.1:8795", 26750000); N = vm.addr(K); }
    function dom(string memory n, address a) internal pure returns (bytes32) { return keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"), keccak256(bytes(n)), keccak256("1"), uint256(1), a)); }
    function sg(bytes32 d, bytes32 h) internal view returns (bytes memory) { (uint8 v, bytes32 r, bytes32 s) = vm.sign(K, keccak256(abi.encodePacked("\x19\x01", d, h))); return abi.encodePacked(r, s, v); }
    function forged(address s, bool third) internal returns (bool ok) {
        vm.startPrank(ME);
        if (third) {
            C memory a = C(bytes32(uint256(1)), 9, 0, 2, bytes32(uint256(7))); C memory b = C(bytes32(uint256(1)), 9, 0, 2, bytes32(uint256(8)));
            bytes32 t = keccak256("ConsensusVote(bytes32 ledgerId,uint64 height,uint32 round,uint8 kind,bytes32 blockHash)"); bytes32 d = dom("ZeroFi Staking", s);
            (ok,) = s.call(abi.encodeCall(S3.slash, (a, sg(d, keccak256(abi.encode(t, a.ledgerId, a.height, a.round, a.kind, a.blockHash))), b, sg(d, keccak256(abi.encode(t, b.ledgerId, b.height, b.round, b.kind, b.blockHash))))));
        } else {
            V memory a = V(2, bytes32(uint256(1)), 9, 0, bytes32(uint256(7))); V memory b = V(2, bytes32(uint256(1)), 9, 0, bytes32(uint256(8)));
            bytes32 t = keccak256("Vote(uint8 kind,bytes32 chainId,uint64 height,uint32 round,bytes32 blockHash)"); bytes32 d = dom("ZNode", s);
            (ok,) = s.call(abi.encodeCall(S.slash, (1, abi.encode(a, sg(d, keccak256(abi.encode(t, a))), b, sg(d, keccak256(abi.encode(t, b)))))));
        }
        vm.stopPrank();
    }
    function out(address s, address who, bool third) internal returns (bool ok, bytes memory r) { vm.prank(who); (ok, r) = s.call(third ? abi.encodeCall(S.release, ()) : abi.encodeCall(S.releaseExit, ())); }
    function ask(address s, address who) internal returns (bool ok, bytes memory r) { vm.prank(who); (ok, r) = s.call(abi.encodeCall(S.requestExit, ())); }
    function run(address s, address z, address rich, address member, uint256 stakedAt, bool third, bool listed) internal {
        uint256 b0 = vm.getBlockNumber(); uint256 lock = S(s).lockBlocks(); uint256 drain = S(s).drainBlocks(); bool ok; bytes memory r;
        emit log_named_uint("blocks a bond is locked after staking", lock); emit log_named_uint("blocks to wait after asking to leave", drain);
        emit log_named_uint("first block at which the first node's bond can leave", stakedAt + lock);
        uint256 snap = vm.snapshotState();
        (ok, r) = ask(s, member); emit log_named_string("a real committee member asks to leave today", ok ? "accepted" : "refused"); if (!ok) emit log_named_bytes("  reason", r);
        vm.roll(b0 + drain + 1); (ok, r) = out(s, member, third); emit log_named_string("  and takes its bond after that wait", ok ? "paid" : "refused"); if (!ok) emit log_named_bytes("  reason", r);
        vm.revertToState(snap); snap = vm.snapshotState();
        // the committee member once the lock has passed
        vm.roll(stakedAt + lock + 1); (ok, r) = ask(s, member); emit log_named_string("the same member asks once the lock has passed", ok ? "accepted" : "refused"); if (!ok) emit log_named_bytes("  reason", r);
        vm.roll(stakedAt + lock + drain + 2); (ok, r) = out(s, member, third); emit log_named_string("  and takes its bond while still on the committee", ok ? "paid" : "refused"); if (!ok) emit log_named_bytes("  reason", r);
        vm.revertToState(snap);
        // a test node outside the committee
        vm.prank(rich); T(z).transfer(N, 1e24);
        if (listed) { address[] memory l = new address[](1); l[0] = N; address d = S(s).deployer(); vm.prank(d); S(s).setAllowed(l, true); }
        vm.startPrank(N); T(z).approve(s, 1e24); S(s).stake(); vm.stopPrank(); uint256 at = vm.getBlockNumber();
        (ok, r) = ask(s, N); emit log_named_string("a new node asks to leave at once", ok ? "accepted" : "refused"); if (!ok) { emit log_named_bytes("  reason", r); vm.roll(at + lock + 1); (ok,) = ask(s, N); emit log_named_string("  and once the lock has passed", ok ? "accepted" : "refused"); }
        uint256 asked = vm.getBlockNumber(); snap = vm.snapshotState();
        vm.roll(asked + drain - 1); uint256 m0 = T(z).balanceOf(ME); ok = forged(s, third); emit log_named_string("forged votes while it waits to leave", ok ? "accepted" : "refused"); emit log_named_uint("  paid to the forger, ZFI", (T(z).balanceOf(ME) - m0) / 1e18);
        vm.roll(at + lock + drain + 5); (ok,) = out(s, N, third); emit log_named_string("  the node takes its bond after that", ok ? "paid" : "refused");
        vm.revertToState(snap);
        vm.roll(at + lock + drain + 5); uint256 n0 = T(z).balanceOf(N); (ok, r) = out(s, N, third); emit log_named_string("without forged votes, after the whole wait", ok ? "paid" : "refused"); if (!ok) emit log_named_bytes("  reason", r); emit log_named_uint("  returned, ZFI", (T(z).balanceOf(N) - n0) / 1e18);
        ok = forged(s, third); emit log_named_string("forged votes once the bond has left", ok ? "accepted" : "refused");
    }
    function test_b9939dc6() public { run(0xB9939dc65ADCf5Ea9D383B1f61b46F25EA6Bb101, 0x3ECE7B782024c85248998B6fae7758CF7009Bfb7, 0x803bA3Fd8C412d53eA2e9B7211d058545964bC6A, 0x5757115554b345CAF45B1447f4D81f68702D9df5, 26494010, false, true); }
    function test_cab94c7f() public { run(0xCaB94c7FA1Af3276E62A65696df6dF67127a116C, 0xEfdF8C073dbe1905942cAb36ccBfF285f4F14769, 0xB90f162480240aAee3CF3d3cEA713eEf2DDE93ac, 0x02048118C0A5DDF0cC4E9c2d66E2cEd6F0d65354, 26687919, false, false); }
    function test_72e19bc9() public { run(0x72E19Bc94e0ec5EaCd9A8589CE50faA1c67E8458, 0x5F7032eA0F11CAd228655a99AaA522B859E11C58, 0x26A2ad083898875450237aFc216EBc02221594eF, 0x19c59aadB7A604707C3103D151678B9e9F54a33B, 26659332, true, false); }
}
