// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
// For #7449, at block 26,740,000, by parithosh:01a25a43-beea: what the one plain key 0x06b09f60 can do through Dinari's diamond.
// Run: RPC=<archive node> forge test -vv --match-contract Dinari
interface VmD { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function startPrank(address) external; function stopPrank() external; }
interface ErD { function balanceOf(address) external view returns (uint256); function totalSupply() external view returns (uint256); function mint(address, uint256) external; function symbol() external view returns (string memory); }
interface DiD { function setUserRole(address, uint8, bool) external; function hasRole(address, uint8) external view returns (bool); function withdrawFunds(address, address, uint256) external; }
contract Dinari {
    VmD constant vm = VmD(address(uint160(uint256(keccak256("hevm cheat code"))))); event log(string); event log_named_uint(string, uint256); event log_named_string(string, string);
    DiD constant D = DiD(0xf60f689ec22fC2D485b3C734eFE58538cCc28766); address constant K = 0x06B09f6008780771980BFE7D4BB821f5F1Aa60a3; address constant ME = address(0xC0FFEE77); ErD constant USDC = ErD(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26740000); }
    function test_one_key_mints() public {
        require(K.code.length == 0, "not a plain key"); address[2] memory t = [0x62Ec03C917FaCE0E6841AFdAfC166bF571E55E4F, 0x68E670D2f9B792f034a1826cF4A8F180C9952Cb6];
        (bool ok,) = address(D).call(abi.encodeCall(D.setUserRole, (ME, 2, true))); require(!ok, "a stranger gave himself the role"); emit log("a stranger may not give the role");
        vm.prank(ME); (ok,) = t[0].call(abi.encodeCall(ErD.mint, (ME, 1e18))); require(!ok, "minted without the role"); emit log("without the role, no mint");
        vm.prank(K); D.setUserRole(ME, 2, true);
        for (uint256 i; i < 2; i++) { ErD e = ErD(t[i]); uint256 s = e.totalSupply(); vm.prank(ME); e.mint(ME, s); require(e.balanceOf(ME) == s && e.totalSupply() == 2 * s, "mint"); emit log_named_string("minted the supply again", e.symbol()); emit log_named_uint("  raw", s); }
    }
    function test_one_key_takes_usdc() public {
        uint256 b = USDC.balanceOf(address(D)); emit log_named_uint("USDC held, raw", b); vm.prank(ME); (bool ok,) = address(D).call(abi.encodeCall(D.withdrawFunds, (address(USDC), ME, b))); require(!ok, "a stranger took it");
        vm.prank(K); D.setUserRole(K, 1, true); vm.prank(K); (ok,) = address(D).call(abi.encodeCall(D.withdrawFunds, (address(USDC), ME, b))); emit log_named_uint("the key withdraws (1 yes)", ok ? 1 : 0); emit log_named_uint("got, raw", USDC.balanceOf(ME));
    }
}
