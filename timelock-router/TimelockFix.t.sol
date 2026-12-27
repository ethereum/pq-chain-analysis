// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function load(address, bytes32) external view returns (bytes32); }
interface ISafe { function getOwners() external view returns (address[] memory); function getThreshold() external view returns (uint256); function nonce() external view returns (uint256); function approveHash(bytes32) external; function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns (bytes32); }
interface IPool { function getRouter() external view returns (address); function owner() external view returns (address); }
interface ITimelock { function getMinDelay() external view returns (uint256); }
contract NewRouter { function pq() external pure returns (uint256) { return 8141; } }
/// RUBT's CCIP pool: its owner is a timelock; the Safe that holds the timelock's proposer and executor roles sets a new router.
contract TimelockFix {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes32(string k, bytes32 v); event log_named_address(string k, address v);
    ISafe constant SAFE = ISafe(0x298694225Dcb938240Bd25e74FC7F200434a7173); address constant TL = 0x5Eb52f8AfDb5C252fC7d63e8Dbe419b882CaDC95; IPool constant POOL = IPool(0x22B8B1ea06AEE07880436a90dA396594350D4f19);
    function exec(address to, bytes memory d, bool enough) internal returns (bool ok) {
        address[] memory o = SAFE.getOwners(); uint256 t = SAFE.getThreshold(); if (!enough) t--;
        for (uint256 i; i < o.length; i++) for (uint256 j = i + 1; j < o.length; j++) if (o[j] < o[i]) (o[i], o[j]) = (o[j], o[i]);
        bytes32 h = SAFE.getTransactionHash(to, 0, d, 0, 0, 0, 0, address(0), address(0), SAFE.nonce()); bytes memory s;
        for (uint256 i; i < t; i++) { vm.prank(o[i]); SAFE.approveHash(h); s = abi.encodePacked(s, bytes32(uint256(uint160(o[i]))), bytes32(0), uint8(1)); }
        (ok,) = address(SAFE).call(abi.encodeWithSignature("execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)", to, 0, d, 0, 0, 0, 0, address(0), address(0), s));
    }
    function test_setRouter_through_the_timelock() public {
        vm.createSelectFork(vm.envString("RPC"), 26700000); address n = address(new NewRouter()); require(POOL.owner() == TL);
        emit log_named_bytes32("Safe guard slot", vm.load(address(SAFE), 0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8)); emit log_named_uint("timelock's minimum delay", ITimelock(TL).getMinDelay()); emit log_named_address("router before", POOL.getRouter());
        bytes memory d = abi.encodeWithSignature("setRouter(address)", n); bytes memory sch = abi.encodeWithSignature("schedule(address,uint256,bytes,bytes32,bytes32,uint256)", address(POOL), 0, d, bytes32(0), bytes32(0), 0); bytes memory ex = abi.encodeWithSignature("execute(address,uint256,bytes,bytes32,bytes32)", address(POOL), 0, d, bytes32(0), bytes32(0));
        (bool bad,) = TL.call(sch); require(!bad); emit log_named_uint("schedule by any other account", bad ? 1 : 0);
        bool one = exec(TL, sch, false); require(!one); emit log_named_uint("schedule by the Safe, one approval short", one ? 1 : 0);
        require(exec(TL, sch, true)); emit log_named_uint("schedule by the Safe", 1); (bad,) = TL.call(ex); require(!bad); emit log_named_uint("execute by any other account", 0);
        require(exec(TL, ex, true)); emit log_named_uint("execute by the Safe, same block", 1); emit log_named_uint("the pool uses the new router", POOL.getRouter() == n ? 1 : 0); require(POOL.getRouter() == n);
    }
}
