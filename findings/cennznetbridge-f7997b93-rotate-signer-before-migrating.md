---
id: cennznetbridge-f7997b93-rotate-signer-before-migrating
format: 2
title: Messages for the owner-only validator set stop if its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can force a new set by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  name: CENNZnetBridge
  code: verified
  code_url: https://etherscan.io/address/0xf7997b93437d5d2ac226f362ebf0573ce7a53930#code
  copies: 1
  admin: '0x95ce499d51ca8f50a928571c9b8e8558a490d5ad'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Force a validator set without the owner's own key, with forceActiveValidatorSet, before the owner's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  line: 83
  has: require(_validators[i] == ecrecover(digest, proof.v[i], proof.r[i], proof.s[i]), "signature invalid");
  says: each signature given must recover exactly the listed key, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: thr-line
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  line: 75
  has: uint acceptanceTreshold = (_validators.length * thresholdPercent / 100);
  says: the number of signatures needed is the threshold share of the listed keys
  for:
  - evidence-1
  - what
- id: thr-final
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  line: 92
  has: require(witnessCount >= acceptanceTreshold, "not enough signatures");
  says: a message with fewer valid signatures than the threshold is refused
  for:
  - what
- id: threshold
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: thresholdPercent()(uint256)
  is: '100'
  says: 'the threshold is 100 percent: every listed key must sign'
  for:
  - evidence-1
  - what
- id: active
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: active()(bool)
  is: 'true'
  says: the bridge is active at the block
  for:
  - what
- id: active-id
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: activeValidatorSetId()(uint32)
  is: '1329'
  says: the active set id is 1329
  for:
  - what
- id: digest-1329
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: validatorSetDigests(uint256)(bytes32)
  args:
  - '1329'
  is: '0x35b3a19225242a80196b475e56f42fcf7dd483e1c9d361131cb3712d4a6c1981'
  says: 'set 1329''s digest is keccak256(abi.encode([0x95ce499d51ca8f50a928571c9b8e8558a490d5ad])): the owner''s
    key alone'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: digest-1308
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: validatorSetDigests(uint256)(bytes32)
  args:
  - '1308'
  is: '0xa20f22aee22b12121c53ccf6329bae7a551aba9e97d7e5ff16808eec22158964'
  says: set 1308, the oldest within the proof window, holds the six-key digest the last update wrote
  for:
  - what
- id: ttl
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: proofTTL()(uint256)
  is: '21'
  says: proofs for sets back to 1308 are accepted
  for:
  - what
- id: last-setval
  tx: '0xf24515048f12639048825a7383761b678269b4fd2eaae88307242fafaab34209'
  to: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  ok: true
  says: the last validator update, at block 22,685,749, succeeded
  for:
  - evidence-3
- id: setval-log
  logs: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  topic: '0x3dab4e75c61b76a4152c289f3c93392ddab6386b2423ffab2cee4da9fbb05c71'
  from: 22685749
  to: 22685749
  count: 1
  has: a20f22aee22b12121c53ccf6329bae7a551aba9e97d7e5ff16808eec22158964
  says: that update emitted SetValidators with the six-key digest for set 1329, which differs from set 1329's digest
    now
  for:
  - evidence-3
  - what
- id: setval
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  lines:
  - 101
  - 115
  has: this.verifyMessage(message, proof);
  says: setValidators installs a new set only after the current set signs it through verifyMessage
  for:
  - notes
- id: force
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  lines:
  - 128
  - 133
  has: function forceActiveValidatorSet(address[] calldata _validators, uint32 validatorSetId) external onlyOwner
    {
  says: the owner can force a new active validator set by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  fn: owner()(address)
  is: '0x95cE499D51cA8F50A928571c9b8e8558A490D5AD'
  says: the owner, who can force a new set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x95ce499d51ca8f50a928571c9b8e8558a490d5ad'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x95ce499d51ca8f50a928571c9b8e8558a490d5ad'
  min: 1
  says: the owner key has sent transactions
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: v1-code
  code: '0x7c1cc763b5845d3312fb9b37186fc3c87e4a0245'
  is: empty
  says: the first key of the six-key set has no code
  for:
  - notes
- id: fee
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  line: 65
  has: require(msg.value >= verificationFee || msg.sender == address(this), "must supply verification fee");
  says: the ETH it holds comes from verification fees
  for:
  - whose
- id: reward
  source: '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  file: contracts/CENNZnetBridge.sol
  lines:
  - 117
  - 119
  has: return accumulated fees to the sender as a reward
  says: the accumulated fees pay whoever updates the validator set
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7997b93437d5d2ac226f362ebf0573ce7a53930'
  is: '1000000000000000'
  says: the bridge holds 0.001 ETH of fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7997b93-b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the bridge does not stop accepting messages if the owner migrates; proofs of sets 1308-1328
    signed by the six earlier keys still pass (proofTTL 21, active id 1329). It should say it stops accepting messages
    of its current set, the owner''s key alone. (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, written by a second author after a redo, with the
    reader''s correction. The CENNZnet bridge 0xf7997b93''s active validator set (1329) is only the owner''s key
    0x95ce..d5ad and needs 100 percent of signatures, so messages for that set stop if the owner''s account takes
    real code; the owner can replace the set first with forceActiveValidatorSet. Sets 1308-1328 still hold six earlier
    keys and verify within proofTTL 21. The first card assumed a set of CENNZnet validators and was sent back on
    its refuter''s objection. The second refuter objected only to the title, since proofs of the older sets still
    verify; the reader retitled it to say only messages for the owner-only set stop. The set-to-owner hash link
    has no re-runnable check, so the card stays a candidate.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads and source hold: set 1329's digest is keccak of [owner] alone, the tx input's six keys hash to 0xa20f22ae, threshold 100, ecrecover at line 83, forceActiveValidatorSet onlyOwner"
  claims: "159937ab9577a763c4f878c2c7c2f580a436299ad35108deddc85cc9338df412"
related: []
---

## What happens

The bridge is active and accepts a message only when every key of a listed set signs it with ECDSA. The active set is the owner's key alone; six earlier keys still count for recent sets. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xf7997b93437d5d2ac226f362ebf0573ce7a53930#code) compares each signature's ECDSA signer with the listed key; the threshold reads 100 percent.
- The [owner](https://etherscan.io/address/0x95ce499d51ca8f50a928571c9b8e8558a490d5ad), an account without code that has sent transactions, can force a new active set without a signature.
- The [last validator update](https://etherscan.io/tx/0xf24515048f12639048825a7383761b678269b4fd2eaae88307242fafaab34209) installed six keys; the set it wrote now holds the owner's key alone.

## Reviewer notes

### Mechanism

verifyMessage (lines 61-94) requires active, an unused event id, the fee, and a set id within proofTTL (21) of activeValidatorSetId (1329). The listed keys must hash to the stored digest of that set. Each non-empty signature must recover, by ecrecover, exactly the listed key, else the call reverts; the count must reach length * thresholdPercent / 100, and thresholdPercent is 100. validatorSetDigests(1329) is 0x35b3a192..., which equals keccak256(abi.encode([0x95ce...d5ad])), the owner alone (computed off chain from the owner's address). The SetValidators event of tx 0xf245...4209 (block 22,685,749) wrote digest 0xa20f22ae... for set 1329 over six keys (0x7c1c..., 0x267c..., 0xa05f..., 0xf4bc..., 0xe971..., 0x1fb8...), so the owner overwrote it later with forceActiveValidatorSet (line 128-133, onlyOwner, which allows validatorSetId >= active id). Sets 1308 to 1328 still hold digest 0xa20f22ae..., so a proof signed by all six of those keys still verifies. Under EIP-8151 a key whose account has real code recovers nothing: its signature reverts, and leaving it out falls short of 100 percent. setValidators (lines 101-123) checks the new set through this.verifyMessage, so it needs the same signers. forceActiveValidatorSet and setThreshold (line 159) are onlyOwner, checked on msg.sender, so the owner can replace the set or lower the threshold by a direct call even after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with code: verifyMessage has none (lines 79-92), and the runtime code has no 0x1626ba7e selector.
- Ruled out: a closed path: active() is true at the block and the owner, an account without code with nonce 12, can still change the set and the threshold.
- Ruled out: a rated signature-rechecked finding: the sole signer of the active set is the owner, who can already replace sets (forceActiveValidatorSet, forceHistoricValidatorSet) or the threshold without migrating, so migrating takes back nothing a holder of a proof could not already lose.
- Ruled out: a fixed gas amount: the source calls ecrecover directly and forwards all gas; no replay is listed for this code.
- Ruled out: the six keys of sets 1308-1328 breaking anything by themselves: the first of them, 0x7c1c...0245, has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
