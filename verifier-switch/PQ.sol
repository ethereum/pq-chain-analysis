// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;
// An owner contract that runs a list of calls only on a hash-based (Lamport) one-time signature over the
// whole list and the next public key. No elliptic curve is involved in its own check.
contract PQ {
    bytes32 public pub;
    constructor(bytes32 p) { pub = p; }
    function go(bytes32 next, address[] calldata to, bytes[] calldata data, bytes32[256] calldata sig, bytes32[256] calldata other) external {
        bytes32 m = keccak256(abi.encode(address(this), next, to, data));
        bytes32[] memory h = new bytes32[](512);
        for (uint256 i; i < 256; i++) { uint256 b = (uint256(m) >> i) & 1; h[2 * i + b] = keccak256(abi.encode(sig[i])); h[2 * i + 1 - b] = other[i]; }
        require(keccak256(abi.encodePacked(h)) == pub, "pq signature");
        pub = next;
        for (uint256 i; i < to.length; i++) { (bool ok, bytes memory e) = to[i].call(data[i]); if (!ok) assembly { revert(add(e, 32), mload(e)) } }
    }
}
interface R { function renounceSigner() external; }
// Code for a one-transaction account that is delegated by EIP-7702: only the owner contract can make it leave a signer list.
contract Leave { address immutable boss; constructor(address b) { boss = b; } function leave(address b) external { require(msg.sender == boss); R(b).renounceSigner(); } }
// A Hyperlane module that accepts a message only on a hash-based (Lamport) signature over the whole message.
contract PqIsm {
    bytes32 public immutable pub; constructor(bytes32 p) { pub = p; }
    function moduleType() external pure returns (uint8) { return 6; }
    function verify(bytes calldata meta, bytes calldata message) external view returns (bool) {
        if (meta.length != 16384) return false;
        bytes32 m = keccak256(message); bytes32[] memory h = new bytes32[](512);
        for (uint256 i; i < 256; i++) { uint256 b = (uint256(m) >> i) & 1; h[2 * i + b] = keccak256(meta[32 * i:32 * i + 32]); h[2 * i + 1 - b] = bytes32(meta[8192 + 32 * i:8224 + 32 * i]); }
        return keccak256(abi.encodePacked(h)) == pub;
    }
}
