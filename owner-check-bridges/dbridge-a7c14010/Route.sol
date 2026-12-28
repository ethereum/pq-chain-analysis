// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20;
struct WithdrawData { bytes32 bridgeId; uint256 bridgeIndex; address sender; uint256 chainId; uint256 sourceChainId; address sourceBridgeAddress; address tokenAddress; uint256 amount; bytes[] signatures; }
interface IDBridge {
    function bridge(WithdrawData calldata d) external;
    function withdraw(bytes32 bridgeId) external payable;
    function grantRole(bytes32 role, address account) external;
    function revokeRole(bytes32 role, address account) external;
    function renounceRole(bytes32 role, address caller) external;
    function hasRole(bytes32 role, address account) external view returns (bool);
}
// D: the code the fresh signer K delegates to for one transaction (EIP-7702). Every call K makes then has msg.sender == K.
contract OneShot {
    bytes32 constant RELAYER_ROLE = keccak256("RELAYER_ROLE");
    function go(IDBridge b, WithdrawData calldata d) external payable {
        b.bridge(d);                              // K holds the relayer role for this transaction and signed three times
        b.withdraw{value: msg.value}(d.bridgeId); // pays the platform fee and the VOW to the named receiver
        b.renounceRole(RELAYER_ROLE, address(this)); // K leaves the role: renounceRole needs msg.sender == K
    }
}
// C: the bridge's new admin. Its check stands in for a post-quantum verifier: a commitment it opens with a preimage.
contract NewAdmin {
    bytes32 constant RELAYER_ROLE = keccak256("RELAYER_ROLE");
    IDBridge immutable b; bytes32 public commitment;
    constructor(IDBridge _b, bytes32 c) { b = _b; commitment = c; }
    function pay(bytes calldata proof, address k, bytes calldata goData, bytes32 next) external payable {
        require(keccak256(proof) == commitment, "stand-in PQ check failed"); commitment = next;
        b.grantRole(RELAYER_ROLE, k);                               // gated on DEFAULT_ADMIN_ROLE, which C holds
        (bool ok, bytes memory r) = k.call{value: msg.value}(goData);
        require(ok, string(r));
        require(!b.hasRole(RELAYER_ROLE, k), "fresh key still a relayer");
    }
}
