// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function load(address, bytes32) external view returns (bytes32); }
interface ISafe { function getOwners() external view returns (address[] memory); function getThreshold() external view returns (uint256); function nonce() external view returns (uint256); function approveHash(bytes32) external; function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns (bytes32); function execTransaction(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address payable,bytes calldata) external payable returns (bool); }
/// A new implementation that keeps the proxy working: enough for both upgrade checks (ERC-1967/UUPS).
contract NewImpl { function proxiableUUID() external pure returns (bytes32) { return 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc; } function pq() external pure returns (uint256) { return 8141; } }
/// Each Safe carries out the card's fix with a real execTransaction, approved by its own owners.
contract SafeFix {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes32(string k, bytes32 v);
    function exec(ISafe s, address to, bytes memory d, bool enough) internal returns (bool ok) {
        emit log_named_bytes32("guard slot", vm.load(address(s), 0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8));
        address[] memory o = s.getOwners(); uint256 t = s.getThreshold(); if (!enough) t--;
        for (uint256 i; i < o.length; i++) for (uint256 j = i + 1; j < o.length; j++) if (o[j] < o[i]) (o[i], o[j]) = (o[j], o[i]);
        bytes32 h = s.getTransactionHash(to, 0, d, 0, 0, 0, 0, address(0), address(0), s.nonce()); bytes memory sig;
        for (uint256 i; i < t; i++) { vm.prank(o[i]); s.approveHash(h); sig = abi.encodePacked(sig, bytes32(uint256(uint160(o[i]))), bytes32(0), uint8(1)); }
        (ok,) = address(s).call(abi.encodeWithSelector(ISafe.execTransaction.selector, to, 0, d, 0, 0, 0, 0, address(0), address(0), sig)); emit log_named_uint(enough ? "execTransaction with the threshold's approvals" : "execTransaction one approval short", ok ? 1 : 0);
    }
    function pq(address p) internal view returns (bool) { (bool ok, bytes memory r) = p.staticcall(abi.encodeWithSignature("pq()")); return ok && r.length == 32 && abi.decode(r, (uint256)) == 8141; }
    function up() internal returns (address n) { vm.createSelectFork(vm.envString("RPC"), 26717100); n = address(new NewImpl()); }
    function test_immutable_bridge() public { address n = up(); address p = 0xBa5E35E26Ae59c7aea6F029B68c6460De2d13eB6; bytes memory d = abi.encodeWithSignature("upgrade(address,address)", p, n); ISafe s = ISafe(0xD2C37fC6fD89563187f3679304975655e448D192); exec(s, 0xdE2BCd3F0297d29c25e83228E5A33C0b43b51Ec8, d, false); exec(s, 0xdE2BCd3F0297d29c25e83228E5A33C0b43b51Ec8, d, true); emit log_named_uint("bridge runs the new code", pq(p) ? 1 : 0); require(pq(p)); }
    function test_immutable_adaptor() public { address n = up(); address p = 0x4f49B53928A71E553bB1B0F66a5BcB54Fd4E8932; bytes memory d = abi.encodeWithSignature("upgrade(address,address)", p, n); exec(ISafe(0xD2C37fC6fD89563187f3679304975655e448D192), 0xdE2BCd3F0297d29c25e83228E5A33C0b43b51Ec8, d, true); emit log_named_uint("adaptor runs the new code", pq(p) ? 1 : 0); require(pq(p)); }
    function test_carbon() public { address n = up(); address p = 0x4AB44c7e881Ee37CB02bc0c98547A0bBfaD9291B; bytes memory d = abi.encodeWithSignature("upgradeToAndCall(address,bytes)", n, bytes("")); ISafe s = ISafe(0x69CfA6d0F45C02aE6a24Db4A214013d0de4c6016); exec(s, p, d, false); exec(s, p, d, true); emit log_named_uint("gateway runs the new code", pq(p) ? 1 : 0); require(pq(p)); }
    function test_q_manager() public { up(); address m = 0x50885eD2D42FaaD83915c8524F6288afec6444ED; bytes memory d = abi.encodeWithSignature("execute(address,bytes)", m, abi.encodeWithSignature("transferOwnership(address)", address(this))); exec(ISafe(0xe9b4a352497598c896842E0180C742D0Bc1877E2), 0xeCb7FF2892b343Cb6F9Bf71D0E50Bd0521Ba82Da, d, true); (, bytes memory r) = m.staticcall(abi.encodeWithSignature("owner()")); emit log_named_uint("the manager obeyed the Safe", abi.decode(r, (address)) == address(this) ? 1 : 0); require(abi.decode(r, (address)) == address(this)); }
}
