// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function store(address, bytes32, bytes32) external; function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function addr(uint256) external returns (address); }
interface SF { function nonce() external view returns (uint256); function getThreshold() external view returns (uint256); function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns (bytes32); function execTransaction(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,bytes calldata) external payable returns (bool); }
contract MoveStake {
  Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string, uint256); event log_named_bytes(string, bytes); event log_named_address(string, address);
  address constant ME = address(0xC0FFEE77); address constant Q = address(uint160(0x000000bbddc7ce488642fb579f8b00f3a590007251)); bytes constant TG = hex"958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"; address constant SYS = 0xffffFFFfFFffffffffffffffFfFFFfffFFFfFFfE;
  function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26738500); }
  function run(address s, address to, uint256 val, bytes memory d, uint256 nk) internal returns (bool ok) {
    uint256 t = SF(s).getThreshold(); uint256[] memory k = new uint256[](t); for (uint i; i < t; i++) k[i] = uint256(keccak256(abi.encode("key", i)));
    for (uint i; i < t; i++) for (uint j = i + 1; j < t; j++) if (vm.addr(k[i]) > vm.addr(k[j])) (k[i], k[j]) = (k[j], k[i]);
    for (uint i; i < t; i++) vm.store(s, keccak256(abi.encode(vm.addr(k[i]), uint256(2))), bytes32(uint256(i < nk ? 1 : 0)));
    bytes32 h = SF(s).getTransactionHash(to, val, d, 0, 0, 0, 0, address(0), address(0), SF(s).nonce()); bytes memory sig;
    for (uint i; i < t; i++) { (uint8 v, bytes32 r, bytes32 q) = vm.sign(k[i], h); sig = abi.encodePacked(sig, r, q, v); }
    vm.prank(ME); bytes memory e; (ok, e) = s.call(abi.encodeWithSelector(SF.execTransaction.selector, to, val, d, 0, 0, 0, 0, address(0), address(0), sig)); if (ok) ok = abi.decode(e, (bool)); else emit log_named_bytes("  refused", e);
  }
  function go(address s, bytes memory pk) internal {
    emit log_named_address("Safe", s); (, bytes memory f) = Q.staticcall(""); uint256 fee = abi.decode(f, (uint256)); emit log_named_uint("fee wei", fee);
    vm.prank(SYS); (bool a, bytes memory before) = Q.call(""); require(a); emit log_named_uint("queue emptied, bytes", before.length);
    bytes memory d = abi.encodePacked(pk, TG); uint256 t = SF(s).getThreshold();
    emit log_named_uint("one key short passes", run(s, Q, fee, d, t - 1) ? 1 : 0); require(run(s, Q, fee, d, t), "refused"); emit log_named_uint("keys", t);
    vm.prank(SYS); (bool ok, bytes memory r) = Q.call(""); require(ok && r.length == 116, "queue"); emit log_named_bytes("request passed to the beacon chain", r); require(keccak256(r) == keccak256(abi.encodePacked(s, pk, TG))); }
  function test_2bf9() public { go(0x2bf916f8169Ed2a77324d3E168284FC252aE4087, hex"a816e6847c918947ac038d9c82335b7ce798a31bf26d868417dc9b620fe897d49a528021aa0721148e3f7a307159d419"); }
  function test_c061() public { go(0xc06145782F31030dB1C40B203bE6B0fD53410B6d, hex"924d87d2b613f811e52fb807513512544694694def1fc24baff9d02e64a538c44eff4313b116339ab79b32556ba7b381"); }
  function test_8306() public { go(0x8306300ffd616049FD7e4b0354a64Da835c1A81C, hex"a49a759a646472c51f0c9dce786ec31eb8c37c97329070ad12d8470705e78cbe3c91ba3538ce15776da67c9b40a6cac8"); }
  function test_2208() public { go(0x220866B1A2219f40e72f5c628B65D54268cA3A9D, hex"acdc373a63c910c1a921ee1fa52f428d816ef86bdd60fbe43ddc5ed6c1bc81c17325c467341875519b69d4558545652f"); }
  function test_51b4() public { address s = address(uint160(0x0051b4096d4bde1b883f6d6ca3b1b7eb54dc20b913)); bytes memory pk = hex"a63fc638aa98171821a5555fa96673e7c56a571459ef2ec332a91da4dd89d38d11fbbd531d5625e748c5241665804f73";
    (, bytes memory f) = Q.staticcall(""); uint256 fee = abi.decode(f, (uint256)); vm.prank(SYS); (bool a,) = Q.call(""); require(a); bytes memory d = abi.encodePacked(pk, TG);
    (bool ok, bytes memory r) = s.call(abi.encodeWithSignature("getOwners()")); address[] memory o = abi.decode(r, (address[])); emit log_named_uint("owners", o.length);
    vm.prank(ME); (ok,) = s.call(abi.encodeWithSignature("submitTransaction(address,uint256,bytes)", Q, fee, d)); require(!ok, "stranger");
    vm.prank(o[0]); (ok, r) = s.call(abi.encodeWithSignature("submitTransaction(address,uint256,bytes)", Q, fee, d)); require(ok, "submit"); uint256 id = abi.decode(r, (uint256));
    vm.prank(o[1]); (ok,) = s.call(abi.encodeWithSignature("confirmTransaction(uint256)", id)); require(ok, "confirm"); (ok, r) = s.staticcall(abi.encodeWithSignature("isConfirmed(uint256)", id)); require(!abi.decode(r, (bool)), "two enough");
    vm.prank(o[2]); (ok,) = s.call(abi.encodeWithSignature("confirmTransaction(uint256)", id)); require(ok, "confirm3");
    vm.prank(SYS); (ok, r) = Q.call(""); require(ok && keccak256(r) == keccak256(abi.encodePacked(s, pk, TG)), "queue"); emit log_named_bytes("request passed to the beacon chain", r); }
  function nxv(address s, bytes memory pk) internal {
    (, bytes memory f) = Q.staticcall(""); uint256 fee = abi.decode(f, (uint256)); vm.prank(SYS); (bool a,) = Q.call(""); require(a); bytes memory d = abi.encodePacked(pk, TG);
    uint256 t = SF(s).getThreshold(); uint256[] memory k = new uint256[](t); for (uint i; i < t; i++) k[i] = uint256(keccak256(abi.encode("key", i)));
    for (uint i; i < t; i++) for (uint j = i + 1; j < t; j++) if (vm.addr(k[i]) > vm.addr(k[j])) (k[i], k[j]) = (k[j], k[i]);
    (, bytes memory r) = s.call(abi.encodeWithSignature("getTransactionHash(address,uint256,bytes,uint8,uint256)", Q, fee, d, 0, 987654322)); bytes32 h = abi.decode(r, (bytes32)); bytes memory sig;
    for (uint i; i < t; i++) { (uint8 v, bytes32 x, bytes32 y) = vm.sign(k[i], h); sig = abi.encodePacked(sig, x, y, v); }
    bytes memory c = abi.encodeWithSignature("execTransaction(address,uint256,bytes,uint8,uint256,bytes)", Q, fee, d, 0, 987654322, sig); bool ok;
    for (uint i; i < t; i++) { vm.prank(ME); (ok,) = s.call(c); require(!ok, "too few"); vm.store(s, keccak256(abi.encode(vm.addr(k[i]), uint256(1))), bytes32(uint256(1))); }
    vm.prank(ME); (ok,) = s.call(c); require(ok, "refused"); emit log_named_uint("keys", t);
    vm.prank(SYS); (ok, r) = Q.call(""); require(ok && keccak256(r) == keccak256(abi.encodePacked(s, pk, TG)), "queue"); emit log_named_bytes("request passed to the beacon chain", r); }
  function test_d19d() public { nxv(address(uint160(0x00d19d8ee0a736bf643f53e3dc5489ac94e947a482)), hex"8e016a3be222395ebc23038ecc4ad26578a8f1776e7a8f82122cdc547d56637337db12c858cf3c03417801b528042ec4"); }
  function test_7491() public { nxv(address(uint160(0x00749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108)), hex"87fa1e89d262bc33700c1c1bdbd4905294887adb3629adc028f17594a729d423a136fea5ef04883278c15c40e2148316"); }
}
