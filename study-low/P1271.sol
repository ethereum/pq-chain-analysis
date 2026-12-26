// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;
// Stands for a post-quantum signer: ERC-1271 on a hash-based (Lamport) signature.
contract P1271 {
    bytes32 public immutable pub; constructor(bytes32 p) { pub = p; }
    function isValidSignature(bytes32 m, bytes calldata meta) external view returns (bytes4) {
        if (meta.length != 16384) return 0xffffffff;
        bytes32[] memory h = new bytes32[](512);
        for (uint256 i; i < 256; i++) { uint256 b = (uint256(m) >> i) & 1; h[2 * i + b] = keccak256(meta[32 * i:32 * i + 32]); h[2 * i + 1 - b] = bytes32(meta[8192 + 32 * i:8224 + 32 * i]); }
        return keccak256(abi.encodePacked(h)) == pub ? bytes4(0x1626ba7e) : bytes4(0xffffffff);
    }
}
