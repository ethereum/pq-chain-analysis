// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
struct W { address addr; uint256 x; uint256 y; uint256 k; }
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function startPrank(address) external; function stopPrank() external; function deal(address, uint256) external; function warp(uint256) external; function roll(uint256) external; function store(address, bytes32, bytes32) external; function load(address, bytes32) external view returns (bytes32); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function createWallet(uint256) external returns (W memory); function addr(uint256) external returns (address); function mockCall(address, bytes calldata, bytes calldata) external; function clearMockedCalls() external; }
interface T { function balanceOf(address) external view returns (uint256); function transfer(address, uint256) external returns (bool); function approve(address, uint256) external returns (bool); function totalSupply() external view returns (uint256); function decimals() external view returns (uint8); }
abstract contract Base {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_address(string k, address v); event log_named_bytes(string k, bytes v); event log(string s);
    address constant ME = address(0xC0FFEE77);
    function setUp() public virtual { vm.createSelectFork(vm.envString("RPC"), 26740000); }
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
    // the required verifiers, then the optional ones that need the fewest keys
    function chosen(Ul memory u) internal view returns (address[] memory r) { r = new address[](u.r.length + u.ot); for (uint256 i; i < u.r.length; i++) r[i] = u.r[i]; bool[] memory used = new bool[](u.o.length);
        for (uint256 i; i < u.ot; i++) { uint256 best = type(uint256).max; uint256 at; for (uint256 j; j < u.o.length; j++) { if (used[j]) continue; uint256 q = type(uint256).max - 1; try Dv(u.o[j]).quorum() returns (uint64 x) { q = x; } catch {} if (q < best) { best = q; at = j; } } used[at] = true; r[u.r.length + i] = u.o[at]; } }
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

// Each card's cheapest open route, at the card's own block, for the twelve cards of minter-routes/README.md that parithosh:01a257b2-46d3 corrects
// Run: RPC=<archive node> forge test -vv --match-contract Cheapest
contract Cheapest is Lz {
    function setUp() public override {}
    function go(address app, uint32 eid, uint256 blk) internal { vm.createSelectFork(vm.envString("RPC"), blk); T v = T(Oa(app).token()); uint256 s = v.totalSupply(); uint64 sd = uint64(s / 10 ** (uint256(v.decimals()) - Oa(app).sharedDecimals())); emit log_named_uint("supply before, whole", s / 10 ** v.decimals());
        bytes memory m = abi.encodePacked(bytes32(uint256(uint160(ME))), sd); deliver(app, eid, m, true, v); uint256 g = deliver(app, eid, m, false, v);
        if (g == 0) { m = abi.encodePacked(bytes32(uint256(uint160(ME))), uint64(1e6)); g = deliver(app, eid, m, false, v); } emit log_named_uint("got, raw", g); emit log_named_uint("supply grew, raw", v.totalSupply() - s); require(g > 0, "nothing minted"); }
    function test_a469b7ee_manta_30217() public { go(0xA469B7Ee9ee773642b3e93E842e5D9b5BaA10067, 30217, 26738500); }
    function test_de1a8a3f_solana_30168() public { go(0xDe1A8A3f0D2BBa8a4D0454C1eb5acE2239B221BE, 30168, 26700000); }
    function test_1958853a_arbitrum_30110() public { go(0x1958853A8BE062dc4f401750Eb233f5850F0D0d2, 30110, 26738500); }
    function test_06ea695b_arbitrum_30110() public { go(0x06ea695B91700071B161A434fED42D1DcbAD9f00, 30110, 26738500); }
    function test_a6275720_stellar_30600() public { go(0xa6275720b3fB1Efe3E6EF2b5BF2293148852307D, 30600, 26700000); }
    function test_da7ad9de_base_30184() public { go(0xdA7AD9dea9397cffdDAE2F8a052B82f1484252B3, 30184, 26738500); }
    function test_01cacca4_solana_30168() public { go(0x01CacCa455d04F0D52231589F0deb543de9213E3, 30168, 26700000); }
    function test_5dd1a7a3_base_30184() public { go(0x5DD1A7A369e8273371d2DBf9d83356057088082c, 30184, 26738500); }
    function test_00007ac3_bsc_30102() public { go(0x00007Ac313f4f4C1AD809E8A4Ca42bc613AA0000, 30102, 26738500); }
    function test_3c2f61f2_arbitrum_30110() public { go(0x3c2F61f2E27C865981D2e7aAf6b2CDf823030039, 30110, 26738500); }
    function test_d1ccc777_base_30184() public { go(0xD1Ccc777949Bd8c25A0C73BA0D20303C36EE6A91, 30184, 26700000); }
    function test_0fc2a55d_solana_30168() public { go(0x0fc2a55d5BD13033f1ee0cdd11f60F7eFe66f467, 30168, 26738500); }
}
