// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface ITL { function unlock(address, uint256, bytes32, bytes[] calldata) external; function addSigner(address) external; function owner() external view returns (address); function signers(uint256) external view returns (address); function ERC20Interface() external view returns (address); }
// DIGEST: the hash the lock hands to ecrecover for unlock(USER, 5e6, "ref"), read from a trace of the call
interface VmS { function store(address, bytes32, bytes32) external; }
contract LocksTest is Base {
    address constant USDT = 0xdAC17F958D2ee523a2206206994597C13D831ec7; address constant COIN = 0xe0b0C16038845BEd3fCf70304D3e167Df81ce225;
    function run(address b, bytes32 d) internal {
        vm.createSelectFork(vm.envString("RPC"), 26724900); address o = ITL(b).owner();
        eq(ITL(b).signers(0), o, "the one signer in use is the owner's own account");
        vm.prank(o); ITL(b).addSigner(vm.addr(OLD)); bytes[] memory s = new bytes[](1); s[0] = sig(OLD, d); bytes[] memory w = new bytes[](1); w[0] = sig(FRESH, d);
        bytes memory good = abi.encodeCall(ITL.unlock, (USER, 5e6, bytes32("ref"), s));
        refused(THIEF, b, good, "a signer's signature sent by an account other than the owner");
        refused(o, b, abi.encodeCall(ITL.unlock, (USER, 5e6, bytes32("ref"), w)), "another key's signature sent by the owner");
        // the owner's own call: the signature passes, and then the lock asks its token to mint, which fails on both
        if (b != 0xC533cb956c7122594fc51A9A1D91d8814c8d0BFa) { vm.prank(IOwnable(COIN).owner()); IOwnable(COIN).transferOwnership(b); } // even with the right to mint
        else VmS(address(vm)).store(USDT, keccak256(abi.encode(b, uint256(2))), bytes32(uint256(5e6))); // even with USDT put there
        refused(o, b, good, "the signer's signature sent by the owner, after it passed the check");
    }
    function test_c533cb95() public { run(0xC533cb956c7122594fc51A9A1D91d8814c8d0BFa, 0x05663fc66529c577d948b888e3a6f6cfae40cb4a34ccddf0f79faa1b4ce8f812); }
    function test_fb210ac2() public { run(0xfB210aC2267dd2f515094282eE2E19BA9aD1Acea, 0x05663fc66529c577d948b888e3a6f6cfae40cb4a34ccddf0f79faa1b4ce8f812); }
}
