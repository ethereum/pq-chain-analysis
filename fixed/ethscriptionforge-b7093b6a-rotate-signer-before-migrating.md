---
id: ethscriptionforge-b7093b6a-rotate-signer-before-migrating
format: 2
title: Forge vault's two signing keys must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key moves to real code; the owner can replace both keys before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  name: EthscriptionForge
  code: verified
  code_url: https://etherscan.io/address/0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17#code
  proxy_of: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3ca327262119984d4e3687ea27e36c60741d2090'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Replace the attestor and rate signer with proposeAttestor and proposeRateSigner before moving either key's
  account to real code.
evidence_level: source
checks:
- id: att
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 485
  has: if (ECDSA.recover(digest, signature) != attestor) revert BadAttestor();
  says: claimDeposit recovers the attestation with ECDSA and reverts unless it is the stored attestor
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rate
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 583
  has: if (ECDSA.recover(digest, sig) != rateSigner) revert BadRateSigner();
  says: _acceptRate recovers the rate with ECDSA and reverts unless it is the stored rate signer
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rateclaim
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 462
  has: _acceptRate(rate, rateSig);
  says: claimDeposit checks the signed rate
  for:
  - evidence-3
  - what
- id: ratebuy
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 523
  has: _acceptRate(rate, rateSig);
  says: buySpecific checks the signed rate
  for:
  - what
- id: raterandom
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 543
  has: _acceptRate(rate, rateSig);
  says: commitRandom checks the signed rate
  for:
  - what
- id: rota
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 959
  - 964
  has: function proposeAttestor(address newAttestor) external onlyOwner {
  says: the owner queues a new attestor, due after TIMELOCK
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execa
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 984
  - 992
  has: attestor = pendingAttestor;
  says: executeAttestorChange (onlyOwner) installs the queued attestor once the timelock has passed
  for:
  - action
  - evidence-2
  - justification
- id: rotr
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 967
  - 972
  has: function proposeRateSigner(address newSigner) external onlyOwner {
  says: the owner queues a new rate signer, due after TIMELOCK
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execr
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 974
  - 982
  has: rateSigner = pendingRateSigner;
  says: executeRateSignerChange (onlyOwner) installs the queued rate signer once the timelock has passed
  for:
  - action
  - evidence-2
  - justification
- id: timelock
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 215
  has: uint256 public constant TIMELOCK = 2 days;
  says: the key rotations wait two days
  for:
  - evidence-2
  - what
- id: reclaim
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  line: 505
  has: function reclaim(bytes32 ethscriptionId) external nonReentrant {
  says: a depositor reclaims an unpaid item without any signature
  for:
  - notes
- id: owner
  call: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  fn: owner()(address)
  is: '0x3ca327262119984d4e3687ea27e36c60741d2090'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x3ca327262119984d4e3687ea27e36c60741d2090'
  is: 25
  says: the owner key has sent 25 transactions, so it is live
  for:
  - action
  - what
- id: ownercode
  code: '0x3ca327262119984d4e3687ea27e36c60741d2090'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: attestor
  call: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  fn: attestor()(address)
  is: '0x4890a6d45f7bc639de49c4197f25b6f24b924105'
  says: the attestor at the block
  for:
  - notes
- id: ratesigner
  call: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  fn: rateSigner()(address)
  is: '0x8a2db346a58ace008262819879ee4fc049136ba7'
  says: the rate signer at the block
  for:
  - notes
- id: attcode
  code: '0x4890a6d45f7bc639de49c4197f25b6f24b924105'
  is: empty
  says: the attestor's account has no code at the block
  for:
  - notes
- id: ratecode
  code: '0x8a2db346a58ace008262819879ee4fc049136ba7'
  is: empty
  says: the rate signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: bcbheld
  call: '0xc161f7bd7b3bcc09176489c398c60e094fa44e71'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  is: '1000034780000000000000000'
  says: the vault holds 1,000,034.78 BCB
  for:
  - notes
- id: tx
  tx: '0xa9edee00a754a06b11d61df09f9c7b783db6abdf8ce33eb8811af45663f78f0e'
  to: '0xb7093b6a819a06f96a516b0e087ff76fbdfcdf3c'
  ok: true
  says: a claimDeposit call (selector 0x5bb97741) to the vault succeeded
  for:
  - evidence-3
- id: buyrate
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 515
  - 528
  has: _acceptRate(rate, rateSig);
  says: buySpecific checks only the signed rate, no attestation
  for:
  - what
- id: commitrate
  source: '0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17'
  file: src/EthscriptionForge.sol
  lines:
  - 535
  - 560
  has: _acceptRate(rate, rateSig);
  says: commitRandom checks only the signed rate, no attestation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7093b6a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: if only the attestor''s account takes code, only deposit claims stop; purchases need
    just the rate signer. Say: ''If the attestor''s account takes real code, deposit claims stop; if the rate signer''s
    does, claims and purchases stop.'' (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EthscriptionForge proxy (verified): deposit claims need the attestor''s ECDSA signature and claims
    and trades a rate-signer price; the owner (no code, nonce 25) can replace both with proposeAttestor and proposeRateSigner
    after a two-day timelock (lines 959-992): moved to rotate-signer-before-migrating. Refuter objected that the
    attestor gates only deposit claims (buySpecific and commitRandom check only the rate signer): corrected by the
    reader, with checks added. Holds 1,000,034.78 BCB (unpriced); whose not established. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EthscriptionForge proxy (verified): deposit claims need the attestor's ECDSA signature and claims and trades a rate-signer price; the owner (no code, nonce 25) can replace both with proposeAttestor..."
  claims: "67e0ea2a0704abd211f4d4e08dcef98a77f5c2d2bc2af537d9b7e7707cb6c7c5"
related: []
---

## What happens

This vault swaps BCB for ethscriptions. Deposit claims need the attestor's ECDSA signature; claims and trades need a rate-signer price. If the attestor's account takes real code, deposit claims stop; if the rate signer's does, claims and purchases stop. The owner can swap both keys in two days.

## Evidence

- [claimDeposit and _acceptRate](https://etherscan.io/address/0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17#code) recover the attestor and the rate signer with ECDSA and revert on any other address.
- [proposeAttestor and proposeRateSigner](https://etherscan.io/address/0xb35e75cbc2096a48ed0d4d09a01d57bab628eb17#code) let the owner install new keys after a two-day timelock.
- [A deposit claim](https://etherscan.io/tx/0xa9edee00a754a06b11d61df09f9c7b783db6abdf8ce33eb8811af45663f78f0e) checked both signatures and succeeded.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for EthscriptionForge. claimDeposit (line 462 calls _acceptRate; line 485) recovers the EIP-712 Deposit digest with ECDSA and reverts unless it equals the stored attestor. _acceptRate (line 583) recovers the Rate digest and reverts unless it equals the stored rateSigner; buySpecific (523), commitRandom (543) and pushRate call it. Under EIP-8151 a key whose account has real code recovers nothing, so these calls revert. proposeAttestor and proposeRateSigner (959-972, onlyOwner) queue a new key; executeAttestorChange and executeRateSignerChange (974-992, onlyOwner) install it after TIMELOCK (2 days, line 215). At the block the owner is the EOA 0x3ca327262119984d4e3687ea27e36c60741d2090 with nonce 25, no rotation is pending, the contract is not paused, and both keys are accounts without code. reclaim (505) needs no signature, so a depositor that was not paid can still take an item back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only, the row's old root issue: the owner replaces both keys through proposeAttestor/executeAttestorChange and proposeRateSigner/executeRateSignerChange (lines 959-992), and the owner is a live EOA (nonce 25).
- Ruled out: an ERC-1271 or code-size path for signers with code: both checks call ECDSA.recover only (lines 485, 583).
- Ruled out: a closed path: paused() is false at the block, and the vault holds 1,000,034.78 BCB (an unpriced token, so value reads 0).
- Ruled out: a gas fault: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
