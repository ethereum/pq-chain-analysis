// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function load(address, bytes32) external view returns (bytes32); function store(address, bytes32, bytes32) external; }
interface IUSDT { function balanceOf(address) external view returns (uint256); }
/// Stand-in for an implementation whose payout asks for a post-quantum signature: a payout without one is refused.
contract PqEscrow { error NeedsPqSignature(); fallback() external { revert NeedsPqSignature(); } function contractKind() external pure returns (bytes32) { return 0xf86babeafc0ab4ca1be978c42b0f73f88b80b9a1f3ff71fc9607c8fd14b2fd33; } function proxiableUUID() external pure returns (bytes32) { return 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc; } }
/// contract-b44f70af: the forged payout pays, the owner's one upgrade stops it, nobody else can upgrade.
contract B44 {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes32(string k, bytes32 v);
    address constant E = 0xb44F70Af895963d9A880Bbd49eB18488B99bf6E4; address constant CFG = 0xC2EFcd8F97344cFc82b2D1C6c35364C13E25dd6E; address constant OWNER = 0x12A0d544F02E03fd378c95c3EB353463E6Bc888B; address constant USDT = 0xdAC17F958D2ee523a2206206994597C13D831ec7; address constant USER = 0x1111111111111111111111111111111111111111;
    bytes32 constant IMPL = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
    bytes constant ORDER = hex"ec6661f000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000041d95563a22a32f934ef6498917e0c33116084e0f987aae668781f38a8c289e8bc52c544449c3abffe75eba46f459eb215adf95269ba10ea22b82fbb96758e70131c00000000000000000000000000000000000000000000000000000000000000";
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26720000);
        vm.store(0xb44F70Af895963d9A880Bbd49eB18488B99bf6E4, 0x2bcc7539b11605476c27b590faa908dea7275a2c127331bf9432e79602dc2ffe, 0x0000000000000000000000000000000000000000000000000000000000000006);
        vm.store(0xdAC17F958D2ee523a2206206994597C13D831ec7, 0xffbccbec252a84a16f6b7d548a443922f4bac071de2f52dad2963712cd7b4f95, 0x0000000000000000000000000000000000000000000000000000000000000006);
        vm.store(0xC2EFcd8F97344cFc82b2D1C6c35364C13E25dd6E, 0x0000000000000000000000000000000000000000000000000000000000000002, 0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8);
    }
    function pay() internal returns (bool ok) { vm.prank(USER); (ok,) = E.call(ORDER); }
    function test_forged_order_pays() public { uint256 a = IUSDT(USDT).balanceOf(USER); require(pay()); emit log_named_uint("USDT units the forged order paid", IUSDT(USDT).balanceOf(USER) - a); require(IUSDT(USDT).balanceOf(E) == 0); require(!pay(), "the same order pays once"); }
    function test_owner_upgrade_stops_it() public { address n = address(new PqEscrow()); bytes memory d = abi.encodeWithSignature("upgradeToAndCall(address,bytes)", n, "");
        (bool bad,) = E.call(d); require(!bad, "anyone upgrades"); vm.prank(OWNER); (bool ok,) = E.call(d); require(ok); emit log_named_bytes32("implementation after the owner's one call", vm.load(E, IMPL)); require(address(uint160(uint256(vm.load(E, IMPL)))) == n);
        require(!pay(), "still pays"); emit log_named_uint("escrow USDT kept", IUSDT(USDT).balanceOf(E)); require(IUSDT(USDT).balanceOf(E) == 6); }
    function test_new_ecdsa_signer_only_moves_the_key() public { vm.store(CFG, bytes32(uint256(2)), bytes32(uint256(0x1234))); require(!pay()); vm.prank(OWNER); (bool ok,) = CFG.call(abi.encodeWithSignature("setSigner(address)", 0x70997970C51812dc3A010C7d01b50e0d17dc79C8)); require(ok); require(pay(), "the forger of the new key is paid"); }
}
