// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
struct W { address addr; uint256 x; uint256 y; uint256 k; }
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function startPrank(address) external; function stopPrank() external; function deal(address, uint256) external; function warp(uint256) external; function roll(uint256) external; function store(address, bytes32, bytes32) external; function load(address, bytes32) external view returns (bytes32); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function createWallet(uint256) external returns (W memory); function addr(uint256) external returns (address); function mockCall(address, bytes calldata, bytes calldata) external; function clearMockedCalls() external; }
interface T { function balanceOf(address) external view returns (uint256); function transfer(address, uint256) external returns (bool); function approve(address, uint256) external returns (bool); function totalSupply() external view returns (uint256); function decimals() external view returns (uint8); }
abstract contract Base {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_address(string k, address v); event log_named_bytes(string k, bytes v); event log(string s);
    address constant ME = address(0xC0FFEE77);
    function setUp() public virtual { vm.createSelectFork(vm.envString("RPC"), 26738500); }
    function sg(uint256 k, bytes32 h) internal returns (bytes memory) { (uint8 v, bytes32 r, bytes32 s) = vm.sign(k, h); return abi.encodePacked(r, s, v); }
    function es(bytes32 h) internal pure returns (bytes32) { return keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", h)); }
}


struct EP { uint32 vid; address target; bytes callData; uint256 expiration; bytes signatures; } struct Ul { uint64 c; uint8 rc; uint8 oc; uint8 ot; address[] r; address[] o; } struct Or { uint32 e; bytes32 s; uint64 n; }
interface Dv { function vid() external view returns (uint32); function quorum() external view returns (uint64); function signerSize() external view returns (uint64); function setSigner(address, bool) external; function hashCallData(uint32, address, bytes calldata, uint256) external view returns (bytes32); function quorumChangeAdmin(EP calldata) external; function execute(EP[] calldata) external; }
interface Lb { function getUlnConfig(address, uint32) external view returns (Ul memory); function verify(bytes calldata, bytes32, uint64) external; function commitVerification(bytes calldata, bytes32) external; }
interface En { function getReceiveLibrary(address, uint32) external view returns (address, bool); function inboundNonce(address, uint32, bytes32) external view returns (uint64); function lzReceive(Or calldata, address, bytes32, bytes calldata, bytes calldata) external payable; function delegates(address) external view returns (address); }
interface Oa { function peers(uint32) external view returns (bytes32); function token() external view returns (address); function sharedDecimals() external view returns (uint8); }
abstract contract Lz is Base {
    En constant EP2 = En(0x1a44076050125825900e736c501f859c50fE728c); uint256[] ks; uint256 keys;
    function k(uint256 i) internal pure returns (uint256) { return uint256(keccak256(abi.encode("pq dvn", i))); }
    function sorted(uint256 n) internal { delete ks; for (uint256 i; i < n; i++) ks.push(k(i)); for (uint256 i; i < n; i++) for (uint256 j = i + 1; j < n; j++) if (vm.addr(ks[j]) < vm.addr(ks[i])) (ks[i], ks[j]) = (ks[j], ks[i]); }
    function sgn(bytes32 h) internal returns (bytes memory r) { for (uint256 i; i < ks.length; i++) r = abi.encodePacked(r, sg(ks[i], es(h))); }
    mapping(address => bool) set_;
    function forgeDvn(address d, address lib, bytes memory hd, bytes32 ph) internal returns (bool) {
        uint64 q; try Dv(d).quorum() returns (uint64 x) { q = x; } catch { emit log_named_address("  NOT a LayerZero DVN contract", d); return false; }
        sorted(q); uint32 v = Dv(d).vid(); uint256 ex = block.timestamp + 1 days; bytes memory cd; if (!set_[d]) { set_[d] = true; cd = abi.encode(ME); bytes memory sig0 = sgn(Dv(d).hashCallData(v, d, cd, ex)); vm.prank(ME); try Dv(d).quorumChangeAdmin(EP(v, d, cd, ex, sig0)) { revert("unlisted keys took a DVN"); } catch {}
        for (uint256 i; i < q; i++) { vm.prank(d); try Dv(d).setSigner(vm.addr(ks[i]), true) {} catch {} } keys += q; vm.prank(ME); Dv(d).quorumChangeAdmin(EP(v, d, cd, ex, sig0)); }
        cd = abi.encodeCall(Lb.verify, (hd, ph, type(uint64).max)); EP[] memory p = new EP[](1); p[0] = EP(v, lib, cd, ex, sgn(Dv(d).hashCallData(v, lib, cd, ex))); vm.prank(ME); Dv(d).execute(p); emit log_named_address("  DVN forged", d); emit log_named_uint("    quorum", q); return true; }
    function chosen(Ul memory u) internal pure returns (address[] memory r) { r = new address[](u.r.length + u.ot); for (uint256 i; i < u.r.length; i++) r[i] = u.r[i]; for (uint256 i; i < u.ot; i++) r[u.r.length + i] = u.o[i]; }
    function take(address app, uint32 eid, uint256 want, bool short_) internal returns (uint256 got) {
        T t = T(Oa(app).token()); uint256 held = t.balanceOf(app); uint256 rate = 10 ** (uint256(t.decimals()) - Oa(app).sharedDecimals()); uint256 sd = (want == 0 ? held : want) / rate; emit log_named_uint("held, whole tokens", held / 10 ** t.decimals());
        bytes memory m = abi.encodePacked(bytes32(uint256(uint160(ME))), uint64(sd)); got = deliver(app, eid, m, short_, t); }
    function deliver(address app, uint32 eid, bytes memory m, bool short_, T t) internal returns (uint256) {
        bytes32 peer = Oa(app).peers(eid); require(peer != 0, "no peer"); uint64 n = EP2.inboundNonce(app, eid, peer) + 1; (address lib,) = EP2.getReceiveLibrary(app, eid); bytes32 g = keccak256(abi.encodePacked("pq", app, n)); bytes memory hd = abi.encodePacked(uint8(1), n, eid, peer, uint32(30101), bytes32(uint256(uint160(app)))); bytes32 ph = keccak256(abi.encodePacked(g, m));
        Ul memory u = Lb(lib).getUlnConfig(app, eid); address[] memory c = chosen(u); emit log_named_uint("required", u.r.length); emit log_named_uint("optional needed", u.ot); keys = 0; bool all_ = true;
        (bool ok,) = lib.call(abi.encodeCall(Lb.commitVerification, (hd, ph))); require(!ok, "committed with no proof"); for (uint256 i; i < c.length - (short_ ? 1 : 0); i++) if (!forgeDvn(c[i], lib, hd, ph)) { all_ = false; vm.prank(c[i]); Lb(lib).verify(hd, ph, type(uint64).max); }
        (ok,) = lib.call(abi.encodeCall(Lb.commitVerification, (hd, ph))); if (short_) { require(!ok, "one verifier short passed"); emit log("one verifier short: refused"); return 0; } require(ok, "commit"); emit log_named_uint("signer keys forged", keys); emit log_named_uint("every verifier forged from keys", all_ ? 1 : 0);
        uint256 b = t.balanceOf(ME); vm.prank(ME); bytes memory e; (ok, e) = address(EP2).call(abi.encodeCall(En.lzReceive, (Or(eid, peer, n), app, g, m, ""))); if (!ok) emit log_named_bytes("delivery refused", e); uint256 got = t.balanceOf(ME) - b; emit log_named_uint("forger got, whole tokens", got / 10 ** t.decimals()); return got; }
}

struct Wd { uint96 nonce; address user; address assetOut; uint128 shares; uint128 assets; uint40 t; uint24 mat; uint24 dl; }
interface Qu { function requestOnChainWithdraw(address, uint128, uint16, uint24) external returns (bytes32); function nonce() external view returns (uint96); function previewAssetsOut(address, uint128, uint16) external view returns (uint128); function withdrawAssets(address) external view returns (bool, uint24, uint24, uint16, uint16, uint96); }
interface So { function boringRedeemSolve(Wd[] calldata, address, bool) external; function boringRedeemSelfSolve(Wd calldata, address) external; }
interface Tl { function vault() external view returns (address); function getAmountCanBeReceived(uint32) external view returns (uint256, uint256); }
contract Tellers is Lz {
    function mint(address tl, uint32 eid, uint256 sh, bool short_) internal returns (uint256) { return deliver(tl, eid, abi.encode((sh << 160) | uint160(ME)), short_, T(Tl(tl).vault())); }
    function full(address tl, uint32 eid, address q, address s, address asset, address op) internal {
        address v = Tl(tl).vault(); (, uint256 room) = Tl(tl).getAmountCanBeReceived(eid); emit log_named_uint("limit left now, raw shares", room);
        uint256 got = mint(tl, eid, room, false); require(got == room, "mint"); emit log_named_uint("minted, raw shares", got);
        uint256 cash = T(asset).balanceOf(v); uint256 worth = Qu(q).previewAssetsOut(asset, uint128(got), 0); emit log_named_uint("worth in asset, raw", worth); emit log_named_uint("vault holds of asset, raw", cash);
        uint256 use = worth > cash ? got * cash / worth * 9999 / 10000 : got; (, uint24 mat, uint24 dl,,,) = Qu(q).withdrawAssets(asset); uint96 n = Qu(q).nonce();
        vm.startPrank(ME); T(v).approve(q, use); Qu(q).requestOnChainWithdraw(asset, uint128(use), 0, dl); vm.stopPrank();
        Wd memory w = Wd(n, ME, asset, uint128(use), Qu(q).previewAssetsOut(asset, uint128(use), 0), uint40(block.timestamp), mat, dl); Wd[] memory ws = new Wd[](1); ws[0] = w;
        vm.prank(op); (bool ok,) = s.call(abi.encodeCall(So.boringRedeemSolve, (ws, tl, false))); emit log_named_uint("operator pays before the hour", ok ? 1 : 0);
        vm.warp(block.timestamp + mat + 1);
        vm.prank(ME); (ok,) = s.call(abi.encodeCall(So.boringRedeemSelfSolve, (w, tl))); emit log_named_uint("forger redeems alone", ok ? 1 : 0);
        if (!ok) { vm.prank(op); So(s).boringRedeemSolve(ws, tl, false); emit log("the operator account settled it"); }
        emit log_named_uint("FORGER PAID, raw asset", T(asset).balanceOf(ME)); }
    function bad(address tl, uint32 eid) internal { mint(tl, eid, 1e6, true); vm.prank(address(EP2)); bytes32 p = bytes32(uint256(0xbad)); (bool ok,) = tl.call(abi.encodeWithSignature("lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)", Or(eid, p, 1), bytes32(0), abi.encode((uint256(1e6) << 160) | uint160(ME)), ME, "")); require(!ok, "unknown peer passed"); emit log("unknown peer: refused");
    }
    function over(address tl, uint32 eid) internal { (, uint256 room) = Tl(tl).getAmountCanBeReceived(eid); uint256 g = mint(tl, eid, room + 1, false); require(g == 0, "over limit passed"); emit log("over the limit: refused"); }
    address constant LE = 0x9AA79C84b79816ab920bBcE20f8f74557B514734; address constant SE = 0x35dD2463fA7a335b721400C5Ad8Ba40bD85c179b; address constant LB = 0x8Ea0B382D054dbEBeB1d0aE47ee4AC433C730353;
    function testLiquidEth() public { full(LE, 30111, 0x0D2dF071207E18Ca8638b4f04E98c53155eC2cE0, 0x23aff90ed3B3EfFCf78FB41Ab001C525A6c32A01, 0xCd5fE23C85820F7B72D0926FC9b05b43E359b7ee, 0xDb8345450b0E4d28514A1C18EE1110C417b5B0A2); }
    function testLiquidEthOver() public { over(LE, 30111); } function testStakedEthfiOver() public { over(SE, 30111); } function testLiquidBtcOver() public { over(LB, 30111); }
    function testLiquidUsd() public { full(0x4DE413a26fC24c3FC27Cc983be70aA9c5C299387, 30111, 0x38FC1BA73b7ED289955a07d9F11A85b6E388064A, 0x92b10e02825986bAc2375BdACaFA3e89E3f612aA, 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48, 0xDb8345450b0E4d28514A1C18EE1110C417b5B0A2); }
    function testEBtc() public { full(0x6Ee3aaCcf9f2321E49063C4F8da775DdBd407268, 30362, 0x686696A3e59eE16e8A8533d84B62cfA504827135, 0x7aa7CB90eF6677B4389B0eB707c4c7208897Bee8, 0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599, 0xD23086C4e450cAAF55704EbC03875A04B4716CA2); }
    address constant LU = 0x4DE413a26fC24c3FC27Cc983be70aA9c5C299387; address constant EB = 0x6Ee3aaCcf9f2321E49063C4F8da775DdBd407268;
    function testLiquidUsdBad() public { bad(LU, 30111); } function testLiquidUsdOver() public { over(LU, 30111); } function testEBtcBad() public { bad(EB, 30362); } function testEBtcOver() public { over(EB, 30362); }
    function allr(address tl, uint32[] memory e) internal { uint256 sum; for (uint256 i; i < e.length; i++) { (, uint256 room) = Tl(tl).getAmountCanBeReceived(e[i]); uint256 g = mint(tl, e[i], room, false); require(g == room, "route"); sum += g; } emit log_named_uint("ROUTES", e.length); emit log_named_uint("ALL ROUTES IN ONE BLOCK, raw shares", sum); }
    function r2() internal pure returns (uint32[] memory e) { e = new uint32[](2); e[0] = 30111; e[1] = 30214; }
    function testAllLiquidEth() public { allr(LE, r2()); } function testAllLiquidUsd() public { allr(LU, r2()); } function testAllLiquidBtc() public { allr(LB, r2()); }
    function testAllStakedEthfi() public { uint32[] memory e = new uint32[](4); e[0] = 30110; e[1] = 30111; e[2] = 30184; e[3] = 30214; allr(SE, e); }
    function testAllEBtc() public { uint32[] memory e = new uint32[](6); e[0] = 30110; e[1] = 30111; e[2] = 30184; e[3] = 30214; e[4] = 30331; e[5] = 30362; allr(EB, e); }
    function testLiquidEthBad() public { bad(LE, 30111); }
    function testStakedEthfi() public { full(SE, 30111, 0xF03352da1536F31172A7F7cB092D4717DeDDd3CB, 0xba538b15bbcA0cb5e3ad844241C7a0d2DFc4F13b, 0xFe0c30065B384F05761f15d0CC899D4F9F9Cc0eB, 0xD23086C4e450cAAF55704EbC03875A04B4716CA2); }
    function testStakedEthfiBad() public { bad(SE, 30111); }
    function testLiquidBtc() public { full(LB, 30111, 0x77A2fd42F8769d8063F2E75061FC200014E41Edf, 0xED41172438897BcB22c9dd72B9F9bbF9A8bF8929, 0x657e8C867D8B37dCC18fA4Caead9C45EB088C642, 0xD23086C4e450cAAF55704EbC03875A04B4716CA2); }
    function testLiquidBtcBad() public { bad(LB, 30111); }
}
