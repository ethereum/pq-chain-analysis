---
id: zksync-ed6348dd-signed-shortcut-lost
format: 2
title: zkSync Lite users whose accounts take real code lose signed key changes
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed way to set its L2 key, only by moving to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  name: ZkSync
  code: verified
  code_url: https://etherscan.io/address/0xed6348dd0684232f6e34337646cdbaa9a64d1fa1#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that a signed ChangePubKey stops once their account takes real code; setAuthPubkeyHash keeps
  working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: witness-check
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 713
  has: if (onchainOpData.ethWitness.length != 0) {
  says: a witness means the signature is checked
  for:
  - what
- id: recover-verify
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 769
  has: function verifyChangePubkeyECRECOVER(
  says: the ECDSA check of a ChangePubKey
  for:
  - evidence-1
  - what
- id: recover
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/Utils.sol
  line: 81
  has: return ecrecover(_messageHash, signV, signR, signS);
  says: plain ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 787
  has: return recoveredAddress == _changePk.owner && recoveredAddress != address(0);
  says: the signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: auth-check
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 717
  has: bool valid = authFacts[op.owner][op.nonce] == keccak256(abi.encodePacked(op.pubKeyHash));
  says: without a witness the onchain authorization is read
  for:
  - evidence-2
  - what
- id: auth-fn
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 624
  has: function setAuthPubkeyHash(bytes calldata _pubkeyHash, uint32 _nonce) external {
  says: the direct authorization
  for:
  - action
  - evidence-2
  - what
- id: auth-delegate
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 626
  has: delegateAdditional();
  says: it is delegated to AdditionalZkSync
  for:
  - evidence-2
- id: auth-set
  source: '0xed6348dd0684232f6e34337646cdbaa9a64d1fa1'
  file: cache/solpp-generated-contracts/AdditionalZkSync.sol
  line: 164
  has: authFacts[msg.sender][_nonce] = keccak256(_pubkeyHash);
  says: the caller's own authorization is stored
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ed6348dd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: zkSync Lite: a ChangePubKey with an Ethereum witness (ZkSync.sol 713) recovers the signer with
    plain ecrecover (Utils.sol 81) and requires it to equal op.owner (ZkSync.sol 787); without a witness it passes
    on authFacts[op.owner][op.nonce] (717), which the user sets by its own call to setAuthPubkeyHash (624, delegated
    at 626, stored under msg.sender at AdditionalZkSync.sol 164). No ERC-1271 selector in the runtime code. A user
    with real code loses only the signed path, as on the filed zkSync 0x6de5bdc5 card. INFORMATIONAL PQ-19. Draft
    written by the reader; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ChangePubKey with a witness recovers the signer by ecrecover (Utils.sol 81) and requires op.owner (ZkSync.sol 787); without a witness authFacts is read (717), which setAuthPubkeyHash writes for msg.sender (AdditionalZkSync.sol 164)"
  claims: "63e086e04a6b56642de06a97f5913a154e41220a36d7efd39a9b37946f0d8fb9"
related: []
---

## What happens

zkSync Lite lets a user authorize a new L2 public key by an ECDSA signature in a committed block, or by calling setAuthPubkeyHash itself. A user whose account takes real code loses the signed path only; the direct call still works, and an EIP-7702 delegation keeps the signature.

## Evidence

- [verifyChangePubkeyECRECOVER](https://etherscan.io/address/0xed6348dd0684232f6e34337646cdbaa9a64d1fa1#code) recovers the signer with ecrecover and requires it to equal the ChangePubKey owner; there is no ERC-1271 path.
- [setAuthPubkeyHash](https://etherscan.io/address/0xed6348dd0684232f6e34337646cdbaa9a64d1fa1#code) records the caller's own authorization for a new key, which a ChangePubKey without a witness reads from authFacts.

## Reviewer notes

### Mechanism

A ChangePubKey operation in a committed block is checked in ZkSync.sol: with an Ethereum witness (713) it calls verifyChangePubkey, whose ECRECOVER type recovers the signer through Utils.recoverAddressFromEthSignature, a plain ecrecover (Utils.sol 81), and requires it to equal op.owner (ZkSync.sol 787; the old message format does the same at 816). Without a witness, the operation passes if authFacts[op.owner][op.nonce] equals the hash of the new key (717). setAuthPubkeyHash (ZkSync.sol 624) delegates to AdditionalZkSync (626), which stores the caller's authorization under msg.sender (AdditionalZkSync.sol 164). Neither ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery fails for a user whose account has real code, so its signed ChangePubKey stops; it can still authorize the key by calling setAuthPubkeyHash itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: neither selector is in the runtime code.
- Ruled out: no direct path: setAuthPubkeyHash lets the user authorize the key by its own call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
