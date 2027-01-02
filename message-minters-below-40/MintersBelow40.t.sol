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

// Forked at block 26,740,000 for #6611 (LayerZero v2 rows of ranks 726-797 of the queue), by CPerezz:helper-01a2b9b9, from skylenet's MintersBelow.t.sol
// Run: RPC=<archive node> forge test -vv --match-contract MintersBelow40 (via_ir = true, optimizer = true, evm_version = cancun)
// Left for readings of their own: soBTC 0x20ec4b17 and hlUSDC 0x3d3e1eca (their runs revert), PVE 0x5a8c37da (RateLimitExceeded). lskETH-OFT, TOFT, bBSC-STABLE and KILO have no supply here, so their tests mint 1,000 tokens (go1).
contract MintersBelow40 is Lz {
    function go(address app, uint32 eid) internal { T t = T(Oa(app).token()); uint256 s = t.totalSupply(); emit log_named_uint("supply, whole tokens", s / 10 ** t.decimals()); take(app, eid, 1e6, true); uint256 g = take(app, eid, s, false); emit log_named_uint("RAW GOT", g); emit log_named_uint("supply grew, raw", t.totalSupply() - s); }
    function go1(address app, uint32 eid) internal { T t = T(Oa(app).token()); uint256 s = t.totalSupply(); emit log_named_uint("supply, raw", s); take(app, eid, 1e6, true); uint256 g = take(app, eid, 1000 * 10 ** t.decimals(), false); emit log_named_uint("RAW GOT", g); emit log_named_uint("supply grew, raw", t.totalSupply() - s); }
    function test_b5ead284() public { go(0xb5EaD284CD00fD0EB37E84327a4ee781172A07D6, 30168); } // wSOL
    function test_0b8de4e9() public { go(0x0B8DE4e97955e7bBE607C9D76030CFE75C4E51b5, 30500); } // MOCKMIGRATIONMABA
    function test_bc258826() public { go(0xbc25882610c8AB4e05fbF5C593ddfefE6E373c80, 30243); } // TBLASTUP
    function test_0b4c6f9f() public { go(0x0B4c6F9F33B21D8Aa2668Dcde4016C49aAC07d5f, 30110); } // TUSDShare
    function test_367c97bf() public { go(0x367c97bF15A8e3bcB4726e23aA261b3514f5f09C, 30102); } // MOFT
    function test_48afa889() public { go(0x48AfA889833F8377477a6B8A7E9dA7Fa8c6907e3, 30110); } // vTSHARE02
    function test_2c9a0895() public { go(0x2C9A0895A18c6ba7404E86bC5aEc0518f859181A, 30102); } // QAIT
    function test_69d28654() public { go(0x69D2865413474001Fed6C06F43e19EFa9E80802C, 30168); } // xavier
    function test_95bf2316() public { go(0x95bf2316E14D76725d30db88693A31CA262182f9, 30367); } // OOV2
    function test_c15697f6() public { go(0xc15697f61170Fc3Bb4e99Eb7913b4C7893F64F13, 30106); } // xEUR
    function test_ebd757a1() public { go(0xeBD757a1217c2eF2cE772068f82E1e3ff34ab496, 30102); } // HELIO
    function test_292dc84e() public { go(0x292dc84e83892650F60133f236a19999b19F40E6, 30102); } // GAIA
    function test_9ae2adc5() public { go1(0x9Ae2AdC5aE98ca43091Bc818CCEE87BD50b86A27, 30102); } // bBSC-STABLE
    function test_5a31b171() public { go(0x5A31B17100692B6580b50D0Cb54Bc3A0B63Ab5aD, 30110); } // naraUSD
    function test_eb333262() public { go(0xEb333262B68E29a48F769c32da8049765eC9c9A1, 30383); } // eUSD
    function test_6b844bb7() public { go(0x6b844bb72BBB81749178A5aE9AE78Fd04409eD1D, 30102); } // QABC
    function test_a28b2445() public { go(0xa28B2445C8e1751733e75e6794971AEEA4806F45, 30110); } // PT-thBILL-27NOV2025-
    function test_719b1b64() public { go1(0x719B1b6478aA1eb4dE82f223e5B389045e234502, 30106); } // TOFT
    function test_fd72fbb6() public { go(0xFD72FbB61798f3bcB707F5Ba98CB72a87CCa02A2, 30102); } // ynBTCk
    function test_2fc49110() public { go(0x2Fc4911056267C836338FC0dbbaffA9f6Ef6221a, 30364); } // wIP
    function test_94b35466() public { go(0x94b354665e70fD2A74594595197CEb4527c36d7C, 30168); } // SOLOMON
    function test_eb81ab55() public { go(0xEB81ab55Bc7aa89d1e0E3F60597D86e37702Af53, 30110); } // zUSDC
    function test_67c4fb7c() public { go(0x67c4FB7C4129342C0FCB95f5Fab9908870f7aF99, 30168); } // zenBTC
    function test_fcd05460() public { go1(0xfcd05460CB7f8f92Ec5e82c939c599f531A7019a, 30102); } // KILO
    function test_552f1c7e() public { go1(0x552f1C7E18Bc2013c7FEec7B8F2cB18c8461469e, 30321); } // lskETH-OFT
    function test_761adda9() public { go(0x761aDdA96819c4B31640679cd784594766f2681F, 30184); } // AMPED
    function test_efae23c4() public { go(0xEfaE23c4c08FAEa28b2F43bF77a6FF36181c0d3E, 30109); } // stNIBI
    function test_059a9f2b() public { go(0x059A9f2B51f759729f7CB324dEf3d96C0Aba8963, 30374); } // wSN77
    function test_7bfcb430() public { go(0x7BFcb430D3167297e3F19f325801CB3b80130f08, 30111); } // wOP
}
