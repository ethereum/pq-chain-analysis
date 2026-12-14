---
id: l1adotnativetokenpredicate-24ac12f0-rotate-signer-before-migrating
format: 2
title: Bridge validator key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator's account takes real code; the registry's admin key can then replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24ac12f0593c67abde37ea05c42039cdcaf66da3'
  name: L1AdotNativeTokenPredicate
  code: verified
  code_url: https://etherscan.io/address/0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd#code
  proxy_of: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  copies: 2
  family: 657de63be989e546ee238771e04d9916
  upgradeable: 'yes'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator in the bridge registry with modifyValidators before moving that validator's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 161
  has: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each validator signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 162
  has: require(signer == _currentValidators[i], "Validator signature does not match.");
  says: the recovered address must equal the validator named for it, or the withdrawal reverts
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 163
  has: require(IBridgeRegistry(bridgeRegistry).validValidator(signer), "Invalid validator");
  says: the recovered address must be a valid validator of the bridge registry
  for:
  - evidence-1
  - what
- id: power
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 179
  has: require(cumulativePower >= _powerThreshold
  says: the signing validators' power must reach the registry's threshold
  for:
  - what
- id: pay
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 90
  has: '(bool success, ) = to.call{ value: amount }("");'
  says: after the signatures pass, syncWithdraw sends the ETH to the recipient
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 54
  has: function deposit(address _l1Token) external payable {
  says: users deposit ETH into the bridge
  for:
  - whose
- id: no-receive
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 45
  has: revert("Not supported");
  says: plain ETH transfers are refused, so the ETH held comes from deposits
  for:
  - whose
- id: recovery-fn
  source: '0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd'
  file: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol
  line: 48
  has: function recovery(address _to) external requireMultisig {
  says: the admin key can send the bridge's ETH out without validator signatures
  for:
  - notes
- id: registry
  call: '0x24ac12f0593c67abde37ea05c42039cdcaf66da3'
  fn: bridgeRegistry()(address)
  is: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  says: the bridge registry this bridge asks
  for:
  - what
- id: not-paused
  call: '0x24ac12f0593c67abde37ea05c42039cdcaf66da3'
  fn: isPaused()(bool)
  is: false
  says: withdrawals are not paused
  for:
  - what
- id: threshold
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: consensusPowerThreshold()(uint256)
  is: 80
  says: the power threshold is 80
  for:
  - what
- id: v-valid
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: validValidator(address)(bool)
  args:
  - '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: true
  says: 0xb1c2… is a valid validator
  for:
  - what
- id: v-power
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getPower(address)(uint256)
  args:
  - '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: 80
  says: that validator alone has power 80, the whole threshold
  for:
  - what
- id: v-code
  code: '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: empty
  says: the validator's account has no code today
  for:
  - notes
- id: multisig
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getMultisig()(address)
  is: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  says: the registry's admin key
  for:
  - action
  - justification
  - what
- id: ms-live
  nonce: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  min: 21
  says: the admin key's account has sent transactions and is live
  for:
  - justification
- id: rotate
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  data: '0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050'
  from: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: 0x
  says: modifyValidators succeeds when the admin key calls it
  for:
  - action
  - justification
  - what
- id: rotate-guard
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  data: '0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050'
  from: '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  reverts_with: Multisig required
  says: anyone else, the validator included, cannot change the validators
  for:
  - action
- id: tx
  tx: '0xd60285592b0e5ab2095a45c56d20995afccb0794b7e8fb56c0074a51f0f7b64a'
  to: '0x24ac12f0593c67abde37ea05c42039cdcaf66da3'
  ok: true
  says: a successful syncWithdraw to this bridge
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24ac12f0593c67abde37ea05c42039cdcaf66da3'
  is: 4100000000000000
  says: the bridge holds 0.0041 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24ac12f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: the account returned by getMultisig() (0xce68...) has no code; it is
    one EOA key, not a multisig. The card should say ''the registry''s admin key'' (or ''the account the registry
    names as multisig, a single key''). (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: L1 ADOT native-token bridge predicate: ETH payouts need validators'' ECDSA signatures reaching
    the power threshold, and one validator alone meets it; the registry''s admin key can replace validators with
    modifyValidators. INFORMATIONAL PQ-17 notice, not LOW. Refuter objected that the card called that key a multisig
    though it has no code: reader had it renamed the admin key.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the guards were read at the block (isPaused false, validator 0xb1c2 valid at power 80 equal to the threshold 80), the card states the signed path is live, and the admin can still reach the ETH"
  claims: "c94a9989c09abdd1ab2f8db8fd4e072d3c2f25f599aee946d910832286ead3b7"
related: []
---

## What happens

This bridge pays out ETH withdrawals when registry validators with enough power sign with ECDSA; today one validator's signature alone meets the threshold. If that validator's account takes real code, withdrawals stop until the registry's admin key replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd#code) recovers each signature with ECDSA and requires it to come from a valid validator of the registry.
- [A withdrawal](https://etherscan.io/tx/0xd60285592b0e5ab2095a45c56d20995afccb0794b7e8fb56c0074a51f0f7b64a) that this bridge paid out on the validators' signatures.

## Reviewer notes

### Mechanism

The proxy runs L1AdotNativeTokenPredicate. syncWithdraw (lines 63-94) decodes the order, then _checkValidatorSignatures (lines 149-181) recovers each signature with ECDSA over the eth-signed hash of chainid and data, requires it to equal the validator given at that place and to be a validValidator of the bridge registry, and sums getPower until the registry's consensusPowerThreshold is met; then it sends the ETH to the recipient. At the block the registry's threshold is 80 and its validator 0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5 has power 80, so its signature alone suffices. The registry's modifyValidators and removeValidators succeed when called from its admin key 0xce68a565c0f46c99ba5596cf369ddea741b677a5 (returned by getMultisig, a single key with no code that has sent 21 transactions) and revert with 'Multisig required' for others. The same admin key can take the bridge's ETH out with recovery (line 48) and upgrade the proxy (_authorizeUpgrade, line 135), so ETH is not locked if the validator migrates unprepared.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: _checkValidatorSignatures has none (lines 149-181).
- Ruled out: a paused or retired bridge: isPaused is false and the registry still lists the validator with power equal to the threshold at the block; no call to the bridge in the 90 days to the block is known (dossier), and recoveries of the same validator are seen up to block 22,324,379.
- Ruled out: a fixed gas amount for the recovery: the code uses OpenZeppelin ECDSA.recover, which forwards all gas; the dossier lists no replays.
- Ruled out: copies: the copies table lists no other proxy running implementation 0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd; the family's other address is that implementation, which is itself initialized with the same registry and holds no ETH. It is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
