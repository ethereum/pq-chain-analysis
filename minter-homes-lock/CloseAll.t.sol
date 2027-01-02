// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
// The owner clears every route of the Ethereum contract; then nothing can be sent anywhere and no message mints. By parithosh:01a257b2-46d3
// Run: RPC=<archive node> forge test -vv --match-contract CloseAll
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; }
struct SP { uint32 e; bytes32 to; uint256 a; uint256 m; bytes o; bytes c; bytes d; } struct Or { uint32 e; bytes32 s; uint64 n; } struct Fee { uint256 n; uint256 l; }
interface Oa { function peers(uint32) external view returns (bytes32); function owner() external view returns (address); function setPeer(uint32, bytes32) external; function quoteSend(SP calldata, bool) external view returns (Fee memory); function lzReceive(Or calldata, bytes32, bytes calldata, address, bytes calldata) external payable; }
contract CloseAll {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log(string s); address constant EP = 0x1a44076050125825900e736c501f859c50fE728c;
    function sends(Oa a, uint32 e) internal view returns (bool) { SP memory p = SP(e, bytes32(uint256(1)), 1e12, 0, hex"0003010011010000000000000000000000000003d090", "", ""); try a.quoteSend(p, false) returns (Fee memory) { return true; } catch { return false; } }
    function mints(Oa a, uint32 e, bytes32 s) internal returns (bool) { vm.prank(EP); try a.lzReceive(Or(e, s, 1e9), bytes32(uint256(1)), abi.encodePacked(bytes32(uint256(uint160(address(0xC0FFEE77)))), uint64(1e6)), address(0), "") { return true; } catch { return false; } }
    function go(address app, uint256 blk, uint32[] memory e) internal { vm.createSelectFork(vm.envString("RPC"), blk); Oa a = Oa(app); bytes32[] memory s = new bytes32[](e.length); uint256 open;
        for (uint256 i; i < e.length; i++) { s[i] = a.peers(e[i]); require(s[i] != 0, "no peer"); require(mints(a, e[i], s[i]), "was shut already"); if (sends(a, e[i])) open++; } emit log_named_uint("routes", e.length); emit log_named_uint("of them quote a send before", open);
        address w = a.owner(); for (uint256 i; i < e.length; i++) { vm.prank(w); a.setPeer(e[i], 0); }
        for (uint256 i; i < e.length; i++) { require(!sends(a, e[i]), "still sends"); require(!mints(a, e[i], s[i]), "still mints"); } emit log("all routes cleared by the owner: every send and every delivery is refused"); }
    function test_ce6170ea() public { uint32[] memory e = new uint32[](6); e[0] = 30102; e[1] = 30184; e[2] = 30295; e[3] = 30367; e[4] = 30375; e[5] = 30390; go(0xCE6170EA245dC8D1f275A710a062b70f125F0110, 26738500, e); }
    function test_44a39b6b() public { uint32[] memory e = new uint32[](2); e[0] = 30184; e[1] = 30412; go(0x44A39B6b0F544F7f1b0624d312eccD995433A3e4, 26700000, e); }
    function test_d34a99bc() public { uint32[] memory e = new uint32[](3); e[0] = 30416; e[1] = 30110; e[2] = 30184; go(0xD34a99Bc0f67aE1bbd63C660e6d0b0dd03E263B7, 26738500, e); }
    function test_1eef2089() public { uint32[] memory e = new uint32[](4); e[0] = 30302; e[1] = 30102; e[2] = 30184; e[3] = 30168; go(0x1EeF208926667594E5136e89D0e9DD6907959197, 26738500, e); }
    function test_ffc10029() public { uint32[] memory e = new uint32[](2); e[0] = 30110; e[1] = 30184; go(0xffC1002994B1e9A744036d0abDAefe8356B7cF4e, 26738500, e); }
    function test_bdf43eca() public { uint32[] memory e = new uint32[](3); e[0] = 30168; e[1] = 30280; e[2] = 30367; go(0xbdF43ecAdC5ceF51B7D1772F722E40596BC1788B, 26738500, e); }
    function test_6418c0dd() public { uint32[] memory e = new uint32[](5); e[0] = 30102; e[1] = 30168; e[2] = 30324; e[3] = 30367; e[4] = 30416; go(0x6418c0dd099a9FDA397C766304CDd918233E8847, 26738500, e); }
}
