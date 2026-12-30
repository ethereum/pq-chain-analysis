// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function warp(uint256) external; function startPrank(address) external; function stopPrank() external; function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function addr(uint256) external returns (address); }
interface T { function balanceOf(address) external view returns (uint256); function approve(address, uint256) external returns (bool); function totalSupply() external view returns (uint256); }
struct SigCfg { uint64 src; uint8 threshold; address[] signers; }
interface Cv { function getSignatureConfig(uint64) external view returns (address[] memory, uint8); function applySignatureConfigs(uint64[] calldata, SigCfg[] calldata) external; function owner() external view returns (address); }
interface Off { function execute(bytes calldata, address[] calldata, bytes[] calldata, uint32) external; function getExecutionState(bytes32) external view returns (uint8); }
struct Bk { uint128 tokens; uint32 last; bool on; uint128 cap; uint128 rate; }
interface Tel { function getCurrentCcipRateLimiterState(uint32) external view returns (Bk memory, Bk memory); function accountant() external view returns (address); }
interface Acc { function getRateInQuoteSafe(address) external view returns (uint256); }
struct Sp { uint8 method; uint8 v; bytes32 r; bytes32 s; bool withSig; uint256 deadline; bytes sig; }
struct Od { uint256 amount; address want; address depositor; address receiver; address refund; Sp p; }
interface Wq { function submitOrder(Od calldata) external returns (uint256); function processOrders(uint256) external; }
/// The PAXGy vault's CCIP teller. Test keys stand in for the committee verifier's signers, same number and same threshold.
contract PaxgyTeller {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log(string s);
    address constant ME = address(0xC0FFEE77); Off constant OFF = Off(0x408428bca0e24A25ac8baAc1b70f64AF257717c3); Cv constant CV = Cv(0x7BcE1A3297604CAFa601f05799b6Ed98e8c01B7F);
    address constant RESOLVER = 0x2CaAfd3B4Cf606220580c885Bd2B448FB93dC03b; address constant TELLER = 0x41AB5d8387e60E30AACCF11357C306f6d875A6f7; T constant VAULT = T(0x6c6494Fd9962eB98B94ffA48F6679058F820700e); T constant PAXG = T(0x45804880De22913dAFE09f4980848ECE6EcbAf78);
    Wq constant QUEUE = Wq(0x69e0BF658bE5600864A946b4e5B911736D248FB4); address constant LISTED = 0x8e87Caf1FC5a0d4aebe0E0c976b24a3A9e3672C4; address constant KEEPER = 0xaA0e7f8b3bf12e48b0ff4AB7D30B5f8dDf263372;
    uint64 constant BASE = 15971525489660198786; address constant BASE_RAMP = 0xF75bf16b03aaE98677926F0987F195A2153996B9; uint64 constant C4663 = 6180753054346818345; address constant C4663_RAMP = 0x2904219fC4E97A34462a4119dA4a6838d7b093B3;
    uint256[] ks; uint256 constant N = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBAAEDCE6AF48A03BBFD25E8CD0364141;
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26738500); for (uint256 i; i < 15; i++) ks.push(uint256(keccak256(abi.encode("pq ccv", i)))); for (uint256 i; i < 15; i++) for (uint256 j = i + 1; j < 15; j++) if (vm.addr(ks[j]) < vm.addr(ks[i])) (ks[i], ks[j]) = (ks[j], ks[i]); testKeys(BASE); testKeys(C4663); }
    function testKeys(uint64 src) internal { (address[] memory a, uint8 t) = CV.getSignatureConfig(src); require(a.length == 15 && t == 9, "config"); SigCfg[] memory c = new SigCfg[](1); address[] memory s = new address[](15); for (uint256 i; i < 15; i++) s[i] = vm.addr(ks[i]); c[0] = SigCfg(src, t, s); vm.prank(CV.owner()); CV.applySignatureConfigs(new uint64[](0), c); }
    function message(uint64 src, address ramp, address sender, uint256 shares, address to) internal pure returns (bytes memory) {
        bytes memory d = abi.encode(shares, to);
        return abi.encodePacked(abi.encodePacked(uint8(1), src, uint64(5009297550715157269), uint64(900000001), uint32(2000000), uint32(500000), bytes4(0), bytes32(0)), abi.encodePacked(uint8(32), abi.encode(ramp), uint8(20), address(OFF), uint8(32), abi.encode(sender)), abi.encodePacked(uint8(20), TELLER, uint16(0), uint16(0), uint16(d.length), d)); }
    function sigs(bytes32 id, uint256 n) internal returns (bytes memory r) { bytes32 h = keccak256(bytes.concat(bytes4(0xe9a05a20), id)); for (uint256 i; i < n; i++) { (uint8 v, bytes32 a, bytes32 s) = vm.sign(ks[i], h); if (v == 28) s = bytes32(N - uint256(s)); r = abi.encodePacked(r, a, s); } r = abi.encodePacked(bytes4(0xe9a05a20), uint16(r.length), r); }
    function deliver(uint64 src, address ramp, address sender, uint256 shares, address to, uint256 n) internal returns (uint256) {
        bytes memory m = message(src, ramp, sender, shares, to); address[] memory c = new address[](1); c[0] = RESOLVER; bytes[] memory v = new bytes[](1); v[0] = sigs(keccak256(m), n); uint256 b = VAULT.balanceOf(to); vm.prank(ME); OFF.execute(m, c, v, 0); emit log_named_uint("  off-ramp state, 2 done 3 failed", OFF.getExecutionState(keccak256(m))); return VAULT.balanceOf(to) - b; }
    function room(uint32 chain) internal view returns (uint256) { (, Bk memory i) = Tel(TELLER).getCurrentCcipRateLimiterState(chain); require(i.on); return i.tokens; }
    function testMintAndRedeem() public {
        uint256 r = room(8453); uint256 got = deliver(BASE, BASE_RAMP, TELLER, r, LISTED, 9); require(got == r, "mint"); emit log_named_uint("shares minted, raw", got); emit log_named_uint("shares that existed before, raw", VAULT.totalSupply() - got);
        uint256 cash = PAXG.balanceOf(address(VAULT)); uint256 rate = Acc(Tel(TELLER).accountant()).getRateInQuoteSafe(address(PAXG)); emit log_named_uint("worth, raw PAXG", got * rate / 1e18); emit log_named_uint("vault holds, raw PAXG", cash);
        uint256 use = cash * 1e18 / rate; if (use > got) use = got; vm.startPrank(LISTED); VAULT.approve(address(QUEUE), use); QUEUE.submitOrder(Od(use, address(PAXG), LISTED, ME, LISTED, Sp(0, 0, 0, 0, false, 0, ""))); vm.stopPrank(); emit log("an allowed account's key placed the order");
        vm.prank(ME); (bool ok,) = address(QUEUE).call(abi.encodeCall(Wq.processOrders, (1))); require(!ok); emit log("processing by any account: refused");
        vm.prank(KEEPER); QUEUE.processOrders(1); emit log_named_uint("FORGER PAID, raw PAXG", PAXG.balanceOf(ME)); require(PAXG.balanceOf(ME) > 0); }
    function testBothRoutes() public { uint256 a = deliver(BASE, BASE_RAMP, TELLER, room(8453), ME, 9); uint256 b = deliver(C4663, C4663_RAMP, TELLER, room(4663), ME, 9); require(a > 0 && b > 0); emit log_named_uint("both routes in one block, raw shares", a + b); }
    function testOneSignatureShort() public { require(deliver(BASE, BASE_RAMP, TELLER, 1e18, ME, 8) == 0); emit log("eight signatures: refused"); }
    function testOtherSender() public { require(deliver(BASE, BASE_RAMP, ME, 1e18, ME, 9) == 0); emit log("another sender: refused"); }
    function testOverLimit() public { require(deliver(BASE, BASE_RAMP, TELLER, room(8453) + 1, ME, 9) == 0); emit log("over the limit: refused"); }
    function testAnyoneOrders() public { uint256 g = deliver(BASE, BASE_RAMP, TELLER, 1e18, ME, 9); vm.startPrank(ME); VAULT.approve(address(QUEUE), g); (bool ok,) = address(QUEUE).call(abi.encodeCall(Wq.submitOrder, (Od(g, address(PAXG), ME, ME, ME, Sp(0, 0, 0, 0, false, 0, ""))))); require(!ok); emit log("an order from an account not on the list: refused"); }
}
