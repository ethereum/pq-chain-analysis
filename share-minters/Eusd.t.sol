// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
import {Lz, T, En, Or, Oa} from "./Tellers.t.sol";
interface Tel { function allowMessagesFromChain(uint32, address) external; function stopMessagesFromChain(uint32) external; function bulkWithdraw(address, uint256, uint256, address) external returns (uint256); function getAmountCanBeReceived(uint32) external view returns (uint256, uint256); function setDelegate(address) external; }
// eUSD's teller: shut today, what happens once its Safe lets messages in again
contract Eusd is Lz {
    address constant TL = 0xCc9A7620D0358a521A068B444846E3D5DebEa8fA; address constant V = 0x939778D83b46B456224A33Fb59630B11DEC56663; address constant US = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48; address constant SAFE = 0xCEA8039076E35a825854c5C2f85659430b06ec96;
    function mint(uint32 e, uint256 sh, bool s) internal returns (uint256) { return deliver(TL, e, abi.encode((sh << 160) | uint160(ME)), s, T(V)); }
    function testShut() public { uint256 a = mint(30111, 1e18, false); require(a == 0, "optimism open"); a = mint(30214, 1e18, false); require(a == 0, "scroll open"); emit log("both routes refuse a fully signed message today"); }
    function testStranger() public { vm.prank(ME); (bool ok,) = TL.call(abi.encodeCall(Tel.allowMessagesFromChain, (30111, TL))); require(!ok, "stranger"); emit log("a stranger cannot open a route"); vm.prank(SAFE); Tel(TL).setDelegate(ME); require(EP2.delegates(TL) == ME, "delegate"); emit log("the Safe can name who sets the verifiers"); }
    function open_() internal { vm.prank(SAFE); Tel(TL).allowMessagesFromChain(30111, TL); emit log("the Safe lets messages from Optimism in again, in one call"); }
    function testOpen() public { open_(); (, uint256 room) = Tel(TL).getAmountCanBeReceived(30111); emit log_named_uint("limit, raw shares", room); emit log_named_uint("shares before, raw", T(V).totalSupply()); uint256 got = mint(30111, room, false); require(got == room, "mint"); emit log_named_uint("minted, raw shares", got);
        uint256 cash = T(US).balanceOf(V); emit log_named_uint("vault holds USDC, raw", cash); uint256 use = cash * 1e12 * 1e18 / 1065720237279480362; if (use > got) use = got; vm.prank(ME); uint256 p = Tel(TL).bulkWithdraw(US, use, 0, ME); emit log_named_uint("FORGER PAID at once, raw USDC", p); emit log_named_uint("left, raw USDC", T(US).balanceOf(V)); }
    function testShort() public { open_(); mint(30111, 1e18, true); } function testOver() public { open_(); (, uint256 room) = Tel(TL).getAmountCanBeReceived(30111); require(mint(30111, room + 1, false) == 0, "over"); emit log("over the limit: refused"); }
}
