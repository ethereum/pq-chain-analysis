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

// Forked at block 26,740,000 for #6611 (LayerZero v2 rows of ranks 798-858 of the queue), by CPerezz:helper-01a2b9b9, from skylenet's MintersBelow.t.sol
// Run: RPC=<archive node> forge test -vv --match-contract MintersBelow42 (via_ir = true, optimizer = true, evm_version = cancun)
// Left for readings of their own: USDC 0x240c56cc (its run reverts) and SATURN 0x8888f7de (its totalSupply is near 2^256, so a mint overflows). LSD, TPTP, TOFT 0x9ace7a72 and BYTE have no supply here, so their tests mint 1,000 tokens (go1).
contract MintersBelow42 is Lz {
    function go(address app, uint32 eid) internal { T t = T(Oa(app).token()); uint256 s = t.totalSupply(); emit log_named_uint("supply, whole tokens", s / 10 ** t.decimals()); take(app, eid, 1e6, true); uint256 g = take(app, eid, s, false); emit log_named_uint("RAW GOT", g); emit log_named_uint("supply grew, raw", t.totalSupply() - s); }
    function go1(address app, uint32 eid) internal { T t = T(Oa(app).token()); uint256 s = t.totalSupply(); emit log_named_uint("supply, raw", s); take(app, eid, 1e6, true); uint256 g = take(app, eid, 1000 * 10 ** t.decimals(), false); emit log_named_uint("RAW GOT", g); emit log_named_uint("supply grew, raw", t.totalSupply() - s); }
    function test_f85932ac() public { go(0xf85932AcE734E3CF04b5c2a6Cb7B10f44014eCb9, 30255); } // rstFRAX-OFT
    function test_4b3f0123() public { go(0x4B3f01234998bC352fa6Da07bDFCB65DEdB8eC34, 30184); } // SOPHIA
    function test_8f038951() public { go1(0x8F038951a86040ceF6e7a1Af6e4fd0E5B265ED3B, 30102); } // TPTP
    function test_b97e7987() public { go(0xB97e7987B38C360EA5613C26D999304DDfC8d417, 30390); } // -
    function test_b2e605d6() public { go(0xb2E605D64D3a5c7aCA48D98C9dA7965B98172837, 30168); } // USDX
    function test_6d590524() public { go(0x6d590524f38eEBEba7212D4055305CeEC94a4136, 30102); } // TESTOMNI
    function test_f08796eb() public { go(0xf08796ebaae828a0131ddCc90488064c77dcA749, 30102); } // HELIO
    function test_70bcc92c() public { go(0x70BCC92CCAF7Efd12b57ae4Ce1320507853639a7, 30102); } // MOSTEST
    function test_ed11b975() public { go(0xED11b975352072379416d307EC26Cb90917163B2, 30102); } // PHTEST
    function test_b07827a6() public { go(0xB07827A66700A545b2bc00768Ae84fBfC315b6ea, 30102); } // XPortal
    function test_cc371848() public { go(0xCC371848e94a718B084CD8046Bdff7B41f32bC5B, 30102); } // SATSFUN
    function test_449ec208() public { go(0x449ec20810FD1c36CCa9D54F4EB532128B44e228, 30110); } // MacGregor
    function test_090fcee3() public { go(0x090fcEe3ae4132D3fD4363042C34E8e63A0C2352, 30283); } // JTEST
    function test_7fd1b313() public { go(0x7fd1B313E4e9fBC914261dC0834D7B8f391B659A, 30110); } // 45CM
    function test_b081f7e8() public { go1(0xb081f7e880CCd4988Fe415b7d79FDF03972328B8, 30102); } // BYTE
    function test_97836aeb() public { go(0x97836AEB98DeDcD12a65c56BDe8e0f563f5514D3, 30110); } // vShare
    function test_349e08c9() public { go(0x349E08c9ef98ba3e1398c19A469bc6942f64A32f, 30102); } // uDEAD
    function test_57f31227() public { go(0x57f31227C200D63Ba4A5ff964FD1Bb39F1b84b9F, 30110); } // vShare
    function test_1d481145() public { go(0x1d4811452fB43CB502793224A336c5Fa784AaF79, 30102); } // TFT0
    function test_1b1da9e1() public { go(0x1b1DA9e12E6833Fd38e7285f1aDB7a29F985367C, 30110); } // USDO
    function test_1756db00() public { go(0x1756Db00c317DA178313ed3483Fe6291F526A049, 30217); } // MOCK
    function test_7e5ed3c8() public { go1(0x7E5ed3c8b3B58e963a2c1871AA950cad1b357d7b, 30102); } // LSD
    function test_8e38a978() public { go(0x8e38A978F7d14Ad01f8E78573c1e5017a80EA48D, 30102); } // SSBTC
    function test_26e41edb() public { go(0x26E41eDbA24027a9D5df1feDBd72BDce266eF413, 30102); } // MockOFT
    function test_9ace7a72() public { go1(0x9acE7A72d523e29c4e6d942a20dccbE62af0329e, 30110); } // TOFT
    function test_0f699c07() public { go(0x0F699c07A8aAdAbC3f9c8813088DDD7Ea119B1Cf, 30184); } // OGOD
    function test_0f692715() public { go(0x0F692715a03cF76bb34D6993856DFbF84Da1a532, 30184); } // ODANG
    function test_c064a358() public { go(0xc064A35898D69f2c84D0094c603985Ba1490A52B, 30102); } // XOM
    function test_a5fad32b() public { go(0xa5FAD32B0cD62a5D211C556399ff51d09891f54f, 30168); } // CDCSOL
    function test_57a013ac() public { go(0x57a013aC2A8790D3133f151F22a16fF2aC68627f, 30321); } // rsM-BTC-OFT
}
