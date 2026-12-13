# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Bridge claims sent with tight gas limits fail once signature checks cost more

Contract: HypersnapBridge 0x49b5a631f54927c0007232844f06fe18cbf69786
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 16,799 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code)

Why this severity: A real claim fails under EIP-8151 at its sender's gas limit; a new gas estimate fixes it.

What happens: The bridge mints SNAP to a claimant who shows a Merkle proof; the first claim at a new root also checks the owner's ECDSA signature. A real claim sent with little gas to spare reverts under EIP-8151, where that check costs more.

What the team can do: Re-estimate claim gas limits under EIP-8151 wherever your app or relayer sets them; a claim that advances the root costs more.

Evidence:
- [claim](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) recovers the owner's signature when it advances the root, with no fixed gas amount.
- [A real claim](https://etherscan.io/tx/0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239) succeeded on chain and reverts when replayed under EIP-8151.

# Sentences of What happens

- what-1: The bridge mints SNAP to a claimant who shows a Merkle proof; the first claim at a new root also checks the owner's ECDSA signature.  (checks: recover, mint)
- what-2: A real claim sent with little gas to spare reverts under EIP-8151, where that check costs more.  (checks: tx, replay-today, replay-8151)

# Other parts and their checks

- evidence-1: checks recover, ecrecover
- evidence-2: checks tx, replay-today, replay-8151
- justification: checks tx, replay-today, replay-8151, ecrecover
- action: checks recover, replay-8151
- whose (users): checks mint
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] recover: a claim that advances the root recovers the signer and requires the stored owner
    {"source": "0xe9a747d64790d3ed0b647455b2f7503636f5e98a", "file": "src/HypersnapBridge.sol", "lines": [188, 194], "has": "if (digest.recover(ownerSig) != ownerAddress) revert BadOwnerSignature();"}
    found: src/HypersnapBridge.sol lines 188-194: if (blockNumber > latestBlock) { bytes32 digest = keccak256(abi.encodePacked( DOMAIN_MERKLE_ROOT_UPDATE, bytes8(blockNum
- [ok] mint: after the Merkle proof, the claim mints the tokens to the recipient
    {"source": "0xe9a747d64790d3ed0b647455b2f7503636f5e98a", "file": "src/HypersnapBridge.sol", "lines": [213, 218], "has": "_mint(recipient, amount);"}
    found: src/HypersnapBridge.sol lines 213-218: if (!MerkleProof.verifyCalldata(merkleProof, latestRoot, leaf)) { revert BadMerkleProof(); } claimed[lockId] = true; _mi
- [ok] ecrecover: the recovery uses the ecrecover builtin with no fixed gas amount
    {"source": "0xe9a747d64790d3ed0b647455b2f7503636f5e98a", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] tx: the claim was sent directly to this address and succeeded
    {"tx": "0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239", "to": "0x49b5a631f54927c0007232844f06fe18cbf69786", "ok": true}
    found: block 26,359,610, to 0x49b5a631f54927c0007232844f06fe18cbf69786, succeeded
- [ok] replay-today: the replay at today's prices reproduces the success
    {"replay": "0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: the same claim with its own gas limit reverts under EIP-8151
    {"replay": "0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] owner: the owner key is set at the block
    {"call": "0x49b5a631f54927c0007232844f06fe18cbf69786", "fn": "ownerAddress()(address)", "is": "0x32d1550efcf63edd8f570b8418ac7c21fc6785e8"}
    found: 0x32d1550efcf63edd8f570b8418ac7c21fc6785e8
- [ok] unpaused: the bridge is not paused at the block
    {"call": "0x49b5a631f54927c0007232844f06fe18cbf69786", "fn": "pauseExpiry()(uint64)", "is": "0"}
    found: 0
