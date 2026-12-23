// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
// Read-only batch reader, run as an eth_call with its code placed by a state override.
contract Lens {
    // For each account: code size, first 23 bytes of code (0xef0100 || delegate for an EIP-7702 account), ETH balance.
    function accounts(address[] calldata a) external view returns (uint256[] memory size, bytes32[] memory head, uint256[] memory bal) {
        size = new uint256[](a.length); head = new bytes32[](a.length); bal = new uint256[](a.length);
        for (uint256 i; i < a.length; i++) {
            address x = a[i]; uint256 s; bytes32 h;
            assembly { s := extcodesize(x) let p := mload(0x40) mstore(p, 0) extcodecopy(x, p, 0, 32) h := mload(p) }
            size[i] = s; head[i] = h; bal[i] = x.balance;
        }
    }
    // The same view call on one target with many calldatas; a failed call returns ok=false.
    function calls(address target, bytes[] calldata data) external view returns (bool[] memory ok, bytes[] memory ret) {
        ok = new bool[](data.length); ret = new bytes[](data.length);
        for (uint256 i; i < data.length; i++) { (ok[i], ret[i]) = target.staticcall(data[i]); }
    }
}
