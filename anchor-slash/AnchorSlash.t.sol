// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function roll(uint256) external; function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function addr(uint256) external returns (address); function mockCall(address, bytes calldata, bytes calldata) external; function etch(address, bytes calldata) external; }
interface T { function balanceOf(address) external view returns (uint256); function approve(address, uint256) external returns (bool); function transfer(address, uint256) external returns (bool); function totalSupply() external view returns (uint256); }
interface W { function bond(uint256) external; function anchor(uint256, bytes32, uint256) external; function withdraw(uint256) external; function bondOf(address) external view returns (uint256); function slashed(address) external view returns (bool); function tipHeight() external view returns (uint256); function tipWork() external view returns (uint256); function lastAnchorBlock(address) external view returns (uint256); }
contract WT {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes(string k, bytes v);
    address constant A = address(uint160(0x002beba454d810eac41c6778e351f81d37a07ae03b)); address constant K = address(uint160(0x008bda622a10fbb1e4a15b37507f65fc5b5755ceb8));
    uint256 constant PK = 0xA11CE; address constant REP = address(0xBEEF);
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26716000); }
    function dig(uint256 h, uint256 r, uint256 w) internal view returns (bytes32) { (bool ok, bytes memory o) = A.staticcall(abi.encodeWithSelector(bytes4(0x35950098), h, r, w)); require(ok); return abi.decode(o, (bytes32)); }
    function sig(uint256 h, uint256 r, uint256 w) internal returns (bytes memory) { (uint8 v, bytes32 a, bytes32 b) = vm.sign(PK, dig(h, r, w)); return abi.encodePacked(a, b, v); }
    function setup_() internal returns (address me) { me = vm.addr(PK); address whale = A; vm.prank(whale); T(K).transfer(me, 20000 ether); vm.prank(me); T(K).approve(A, type(uint256).max); vm.prank(me); W(A).bond(20000 ether); }
    function slash(uint256 h) internal returns (bool ok, bytes memory o) { bytes memory s1 = sig(h, 1, 7); bytes memory s2 = sig(h, 2, 7); vm.prank(REP); (ok, o) = A.call(abi.encodeWithSelector(bytes4(0xc79acf1b), h, uint256(1), uint256(7), s1, uint256(2), uint256(7), s2)); }
    function testSlash() public {
        address me = setup_(); uint256 h = W(A).tipHeight() + 1; uint256 s0 = T(K).totalSupply(); uint256 c0 = T(K).balanceOf(A);
        (bool ok, bytes memory o) = slash(h); emit log_named_uint("slash ok", ok ? 1 : 0); emit log_named_bytes("ret", o); emit log_named_uint("slashed", W(A).slashed(me) ? 1 : 0); emit log_named_uint("bond left", W(A).bondOf(me)); emit log_named_uint("reporter got", T(K).balanceOf(REP)); emit log_named_uint("contract lost", c0 - T(K).balanceOf(A)); emit log_named_uint("supply burned", s0 - T(K).totalSupply()); emit log_named_uint("dead", T(K).balanceOf(address(0xdEaD)));
    }
    function testWithdraw() public { address me = setup_(); uint256 h = W(A).tipHeight() + 1; uint256 w = W(A).tipWork() + 1; vm.prank(me); W(A).anchor(h, bytes32(uint256(1)), w); vm.prank(me); (bool ok,) = A.call(abi.encodeWithSelector(W.withdraw.selector, 20000 ether)); emit log_named_uint("withdraw at once", ok ? 1 : 0); vm.roll(block.number + 129); vm.prank(me); (ok,) = A.call(abi.encodeWithSelector(W.withdraw.selector, 20000 ether)); emit log_named_uint("withdraw after 129 blocks", ok ? 1 : 0); (ok,) = slash(h); emit log_named_uint("slash after withdrawal", ok ? 1 : 0); }
    function testNoAnchor() public { address me = setup_(); vm.prank(me); (bool ok,) = A.call(abi.encodeWithSelector(W.withdraw.selector, 20000 ether)); emit log_named_uint("withdraw without anchoring", ok ? 1 : 0); }
    // EIP-8151: once the bonded account has real code, ecrecover returns nothing for it
    function testVoided() public {
        address me = setup_(); uint256 h = W(A).tipHeight() + 1; uint256 w = W(A).tipWork() + 1; vm.prank(me); W(A).anchor(h, bytes32(uint256(1)), w);
        bytes memory s1 = sig(h, 1, w); bytes memory s2 = sig(h, 2, w);
        vm.mockCall(address(1), "", ""); vm.prank(REP); (bool ok, bytes memory o) = A.call(abi.encodeWithSelector(bytes4(0xc79acf1b), h, uint256(1), w, s1, uint256(2), w, s2)); emit log_named_uint("slash with an empty recovery", ok ? 1 : 0); emit log_named_bytes("revert", o); require(!ok);
        vm.roll(block.number + 129); uint256 b0 = T(K).balanceOf(me); vm.prank(me); W(A).withdraw(20000 ether); emit log_named_uint("signer withdrew", T(K).balanceOf(me) - b0);
    }
    function testRefused() public {
        address me = setup_(); uint256 h = W(A).tipHeight() + 1; bytes memory s1 = sig(h, 1, 7); (bool ok,) = A.call(abi.encodeWithSelector(bytes4(0xc79acf1b), h, uint256(1), uint256(7), s1, uint256(1), uint256(7), s1)); emit log_named_uint("same statement twice", ok ? 1 : 0);
        bytes memory s2 = sig(h + 1, 2, 7); (ok,) = A.call(abi.encodeWithSelector(bytes4(0xc79acf1b), h, uint256(1), uint256(7), s1, uint256(2), uint256(7), s2)); emit log_named_uint("second signature for another height", ok ? 1 : 0); me;
    }
}
