// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function store(address, bytes32, bytes32) external; function load(address, bytes32) external view returns (bytes32); function addr(uint256) external returns (address); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); }
interface ICore { struct GuardianSet { address[] keys; uint32 expirationTime; } function getGuardianSet(uint32) external view returns (GuardianSet memory); function getCurrentGuardianSetIndex() external view returns (uint32); function submitContractUpgrade(bytes memory) external; function governanceContract() external view returns (bytes32); }
struct Sig { bytes32 r; bytes32 s; uint8 v; uint8 g; }
struct VMs { uint8 version; uint32 timestamp; uint32 nonce; uint16 chain; bytes32 emitter; uint64 seq; uint8 level; bytes payload; uint32 setIndex; Sig[] sigs; bytes32 hash; }
/// Stand-in for an upgraded core bridge: it no longer accepts ECDSA signatures.
contract NewCore { function initialize() external {} function parseAndVerifyVM(bytes calldata) external pure returns (VMs memory m, bool ok, string memory why) { return (m, false, "NEW CORE: ECDSA refused"); } }
/// Wormhole's guardians upgrade the core bridge by a message 13 of 19 of them sign; does the upgrade reach the contracts that rely on it?
contract CoreUpgrade {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_string(string k, string v); event log(string s);
    ICore constant CORE = ICore(0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B); uint256 reached; uint256 same;
    function vaa(uint256 n, uint16 chain, bytes32 emitter, bytes memory payload) internal returns (bytes memory) {
        bytes memory body = abi.encodePacked(uint32(1), uint32(7), chain, emitter, uint64(987654321), uint8(1), payload); bytes32 h = keccak256(abi.encodePacked(keccak256(body))); bytes memory sigs;
        for (uint256 i; i < n; i++) { (uint8 v, bytes32 r, bytes32 s) = vm.sign(1000 + i, h); sigs = abi.encodePacked(sigs, uint8(i), r, s, v - 27); }
        return abi.encodePacked(uint8(1), uint32(8), uint8(n), sigs, body);
    }
    function has(bytes memory a, bytes memory b) internal pure returns (bool) { if (a.length < b.length) return false; for (uint256 i; i <= a.length - b.length; i++) { uint256 j; while (j < b.length && a[i + j] == b[j]) j++; if (j == b.length) return true; } return false; }
    function reach(string memory name, address who, string memory getter) internal {
        string[8] memory fn = ["unlockSingle(bytes)", "receiveMessage(bytes)", "redeem(bytes)", "claim(bytes)", "unlockBatch(bytes)", "refundOrder(bytes)", "completeTransfer(bytes)", "redeemUnlock(bytes)"];
        (bool g, bytes memory r) = who.staticcall(abi.encodeWithSignature(getter)); bool s = g && r.length == 32 && abi.decode(r, (address)) == address(CORE); if (s) same++;
        string memory hit = "no message function tried here; it calls the same address"; bytes memory m = vaa(13, 1, bytes32(uint256(5)), abi.encodePacked(new bytes(300)));
        for (uint256 i; i < 8; i++) { (bool ok, bytes memory e) = who.call(abi.encodeWithSignature(fn[i], m)); if (!ok && has(e, "NEW CORE")) { hit = string.concat(fn[i], " refuses the ECDSA-signed message"); reached++; break; } }
        emit log_named_string(string.concat(name, s ? " (calls the core bridge)" : " (OTHER VERIFIER)"), hit);
    }
    function test_core_upgrade_reaches_its_users() public {
        vm.createSelectFork(vm.envString("RPC"), 26700000); require(CORE.getCurrentGuardianSetIndex() == 8); bytes32 base = keccak256(abi.encode(uint256(8), uint256(2)));
        for (uint256 i; i < 19; i++) vm.store(address(CORE), bytes32(uint256(keccak256(abi.encode(base))) + i), bytes32(uint256(uint160(vm.addr(1000 + i))))); ICore.GuardianSet memory gs = CORE.getGuardianSet(8); require(gs.keys.length == 19 && gs.keys[18] == vm.addr(1018));
        address n = address(new NewCore()); bytes memory up = abi.encodePacked(bytes32(uint256(0x436f7265)), uint8(1), uint16(2), bytes32(uint256(uint160(n))));
        (bool a,) = address(CORE).call(abi.encodeWithSelector(ICore.submitContractUpgrade.selector, vaa(12, 1, CORE.governanceContract(), up))); emit log_named_uint("upgrade signed by 12 guardians accepted", a ? 1 : 0); require(!a);
        (bool f,) = address(0x57a6F5cd80dE31c83c7E927Db299Ed24ae2D4714).call(abi.encodeWithSignature("unlockSingle(bytes)", vaa(13, 1, bytes32(uint256(5)), new bytes(300)))); (, bytes memory before) = address(CORE).staticcall(abi.encodeWithSignature("parseAndVerifyVM(bytes)", vaa(13, 1, bytes32(uint256(5)), new bytes(300)))); (, bool valid,) = abi.decode(before, (VMs, bool, string)); emit log_named_uint("before: a message signed by 13 guardians is valid", valid ? 1 : 0); require(valid && !f);
        (a,) = address(CORE).call(abi.encodeWithSelector(ICore.submitContractUpgrade.selector, vaa(13, 1, CORE.governanceContract(), up))); emit log_named_uint("upgrade signed by 13 guardians accepted", a ? 1 : 0); require(a);
        require(address(uint160(uint256(vm.load(address(CORE), 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc)))) == n);
        reach("caterc20-b4357054", 0xb4357054c3dA8D46eD642383F03139aC7f090343, "wormhole()");
        reach("contract-1c0c8cda", 0x1c0c8cDA49eAF0304791A7258D95089b4543E6fC, "wormhole()");
        reach("contract-43e5c369", 0x43e5C369163395B9Da8Ba855F8fbc2eDD25CEcC2, "wormhole()");
        reach("contract-52e26495", 0x52e26495c71D1bA2802C7bc5912AB650630028AC, "wormhole()");
        reach("contract-853046a4", 0x853046A47EF8aBc462887815dB30836C295DBF18, "wormhole()");
        reach("contract-8b782997", 0x8B782997B28e00eD8379Ae8b27D4E4ddFC43967e, "wormhole()");
        reach("contract-a4ef5efb", 0xa4EF5EFB2F42edC4f7F5F3Ab5557455DB55E2464, "wormhole()");
        reach("contract-acce9a55", 0xaccE9A55f79Cda14027e37aB4aA8686C32C05938, "wormholeCore()");
        reach("contract-bc51bbb3", 0xbC51BbB31d822FA793eC795d922a464E4E2483DC, "wormholeCore()");
        reach("contract-d89e8408", 0xd89e840877019D6476FC9032c93B71e583EfDF88, "wormhole()");
        reach("contract-dbafea29", 0xdbafeA29d1d6e033B786c4edB229088119c32931, "wormholeCore()");
        reach("contract-ee15eef1", 0xeE15eEF1019879183300e90d29eB73e4de041cB3, "wormhole()");
        reach("contract-f38c7154", 0xF38c71547Af666F92595219631B6329d0Fd663a4, "wormhole()");
        reach("contract-fcdaa9fd", 0xFCdAa9Fdda483747baf0D0c08796D7A51F2787D5, "wormhole()");
        reach("lockbox-963ad432", 0x963ad4326420eF293EBDE641454bcd1938fc7510, "wormhole()");
        reach("mayancircle-26cafc45", 0x26cAfc452A1Cf2f0eb56b028F9EDc88201fdAED3, "wormhole()");
        reach("mayancircle-6731eb1c", 0x6731eb1cFBb75c59E639587C19539FEdCBF3F65c, "wormhole()");
        reach("mayancircle-875d6d37", 0x875d6d37EC55c8cF220B9E5080717549d8Aa8EcA, "wormhole()");
        reach("mayancircle-87f74e14", 0x87f74e140e835e2807467DDa72A4Ac5a2C74F67a, "wormhole()");
        reach("mayancircle-f18f9234", 0xF18f923480dC144326e6C65d4F3D47Aa459bb41C, "wormhole()");
        reach("mpsfactory-28d8f451", 0x28D8f4513D5d74d7c43ca7Fe111caC906dcd2e88, "wormhole()");
        reach("mpsfactory-eae6cfa1", 0xEAe6Cfa1bF950a50b10CA7d20B882a21CFa21777, "wormhole()");
        reach("mpsfactory-fa829c5e", 0xfa829c5E1efc9d788280a8213cb0713be5474F7d, "wormhole()");
        reach("nttmanager-0b6ba3bc", 0xaEAd87B2A10C11ED8eF1267365034b671d7397cB, "wormhole()");
        reach("nttmanager-495fe6c2", 0x1731CBe58F2132cBbE80E89f06e94241f08693FF, "wormhole()");
        reach("nttmanager-e75d09c2", 0x98d9be78b34e11A3A1535410066e2576bcd15526, "wormhole()");
        reach("swiftsource-4bf9de6c", 0x4bF9de6ca9597ed3aE581fAc2F9B02a2e6702622, "wormhole()");
        reach("swiftsource-57a6f5cd", 0x57a6F5cd80dE31c83c7E927Db299Ed24ae2D4714, "wormhole()");
        reach("swiftsource-5bd484dd", 0x5bd484dde8dB2f79782EdBc76F0C3c405D1Ff350, "wormhole()");
        reach("swiftsource-95a479e2", 0x95A479E230f91968E97b12013868bf7b165dea62, "wormhole()");
        reach("swiftsource-c05fb021", 0xc05fb021704D4709c8C058da691fdf4070574685, "wormhole()");
        reach("swiftsource-df1ded35", 0xdF1DED3553EB4CB46771c4d4a4bBF95E46018f9F, "wormhole()");
        emit log_named_uint("contracts that call the core bridge", same); emit log_named_uint("of those, message functions run and refused", reached); require(same == 32);
    }
}
