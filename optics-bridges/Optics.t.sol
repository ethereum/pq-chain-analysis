// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function warp(uint256) external; function store(address, bytes32, bytes32) external; function load(address, bytes32) external view returns (bytes32); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); function addr(uint256) external returns (address); }
interface T { function balanceOf(address) external view returns (uint256); }
interface Rep { function updater() external view returns (address); function committedRoot() external view returns (bytes32); function remoteDomain() external view returns (uint32); function optimisticSeconds() external view returns (uint256); function homeDomainHash() external view returns (bytes32); function update(bytes32, bytes32, bytes calldata) external; function proveAndProcess(bytes calldata, bytes32[32] calldata, uint256) external; }
interface Router { function remotes(uint32) external view returns (bytes32); }
/// Optics' two token bridges: one updater key signs the messages from Celo that release the tokens.
/// The updater's address is swapped for a test key's, so a valid test signature stands for a forged one.
contract Optics {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log(string s);
    address constant ME = address(0xC0FFEE77); uint32 constant ETH = 6648936; uint256 constant K = uint256(keccak256("pq optics"));
    address constant B2 = 0x4fc16De11deAc71E8b2Db539d82d93BE4b486892; Rep constant R2 = Rep(0x27658c5556A9a57f96E69Bbf6d3B8016f001a785);
    address constant B1 = 0x6a39909e805A3eaDd2b61fFf61147796ca6aBB47; Rep constant R1 = Rep(0x07b5B57b08202294E657D51Eb453A189290f6385);
    address[4] TK = [0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2, 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48, 0xdAC17F958D2ee523a2206206994597C13D831ec7, 0x6B175474E89094C44Da98b954EedeAC495271d0F]; string[4] N = ["WETH, wei", "USDC, millionths", "USDT, millionths", "DAI, wei"];
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26738500); }
    function swap(Rep r) internal { address u = r.updater(); for (uint256 i; i < 200; i++) { bytes32 v = vm.load(address(r), bytes32(i)); for (uint256 s; s <= 96; s += 8) if (address(uint160(uint256(v) >> s)) == u) { vm.store(address(r), bytes32(i), bytes32((uint256(v) & ~(uint256(type(uint160).max) << s)) | (uint256(uint160(vm.addr(K))) << s))); require(r.updater() == vm.addr(K), "swap"); return; } } revert("no slot"); }
    function message(address b, Rep r, address t, uint32 n) internal view returns (bytes memory) { uint32 d = r.remoteDomain(); return abi.encodePacked(d, Router(b).remotes(d), n, ETH, bytes32(uint256(uint160(b))), ETH, bytes32(uint256(uint160(t))), uint8(3), bytes32(uint256(uint160(ME))), T(t).balanceOf(b)); }
    function node(bytes32 a, bytes32 c) internal pure returns (bytes32) { return keccak256(abi.encodePacked(a, c)); }
    function sign(Rep r, bytes32 root, uint256 k) internal returns (bool ok) { bytes32 o = r.committedRoot(); bytes32 h = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encodePacked(r.homeDomainHash(), o, root)))); (uint8 v, bytes32 x, bytes32 y) = vm.sign(k, h); vm.prank(ME); try r.update(o, root, abi.encodePacked(x, y, v)) { ok = true; } catch {} }
    function take(address b, Rep r, uint256 early, uint256 k) internal returns (uint256 got) {
        bytes[4] memory m; bytes32[4] memory l; for (uint32 i; i < 4; i++) { m[i] = message(b, r, TK[i], 4000000000 + i); l[i] = keccak256(m[i]); }
        bytes32 root = node(node(l[0], l[1]), node(l[2], l[3])); for (uint256 i = 2; i < 32; i++) root = node(root, 0);
        if (!sign(r, root, k)) { emit log("signature refused"); return 0; } vm.warp(block.timestamp + r.optimisticSeconds() - early);
        for (uint256 i; i < 4; i++) { bytes32[32] memory p; p[0] = l[i ^ 1]; p[1] = i < 2 ? node(l[2], l[3]) : node(l[0], l[1]); uint256 had = T(TK[i]).balanceOf(b); vm.prank(ME); try r.proveAndProcess(m[i], p, i) {} catch { emit log("message refused"); return got; }
            uint256 mine = T(TK[i]).balanceOf(ME); emit log_named_uint(N[i], mine); require(mine == had && T(TK[i]).balanceOf(b) == 0, "not all"); got++; } }
    function test_second_bridge() public { swap(R2); emit log_named_uint("wait, seconds", R2.optimisticSeconds()); require(take(B2, R2, 0, K) == 4); }
    function test_first_bridge() public { swap(R1); emit log_named_uint("wait, seconds", R1.optimisticSeconds()); require(take(B1, R1, 0, K) == 4); }
    function test_too_early() public { swap(R2); require(take(B2, R2, 1, K) == 0); swap(R1); require(take(B1, R1, 1, K) == 0); }
    function test_wrong_key() public { require(take(B2, R2, 0, K) == 0); require(take(B1, R1, 0, K) == 0); }
}
