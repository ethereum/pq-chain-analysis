---
id: l1erc20predicate-63105ee9-rotate-signer-before-migrating
format: 2
title: Bridge validators must leave the set before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the bridge multisig can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9'
  name: L1ERC20Predicate
  code: verified
  code_url: https://etherscan.io/address/0xa8372d6ff00d48a25baa1af16d6a86c936708f4e#code
  proxy_of: '0xa8372d6ff00d48a25baa1af16d6a86c936708f4e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 39383
  whose: users
  basis: held
activity: {}
impact: liveness
action: Remove or replace a validator's key in the bridge registry, through the bridge multisig, before it moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa8372d6ff00d48a25baa1af16d6a86c936708f4e'
  file: contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol
  lines:
  - 180
  - 182
  has: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA, must equal the listed validator and be valid in the registry
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0xa8372d6ff00d48a25baa1af16d6a86c936708f4e'
  file: contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol
  lines:
  - 189
  - 198
  has: require(cumulativePower >= _powerThreshold
  says: the signers' summed power must reach the threshold
  for:
  - evidence-1
  - what
- id: deposit
  source: '0xa8372d6ff00d48a25baa1af16d6a86c936708f4e'
  file: contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol
  line: 161
  has: IERC20(_l1Token).safeTransferFrom(_from, address(this), _amount);
  says: deposits are users' tokens held by the bridge
  for:
  - what
  - whose
- id: registry
  call: '0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9'
  fn: bridgeRegistry()(address)
  is: '0x624631881655a310adcf0d1336658cc977609b72'
  says: the bridge reads validators from this registry
  for:
  - what
- id: threshold
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: consensusPowerThreshold()(uint256)
  is: '80'
  says: the power threshold is 80
  for:
  - what
- id: validators
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: getValidators()((address,uint256)[])
  is:
  - - '0x12ece4aa73ee8ea958be327dae41dd785c997118'
    - 40
  - - '0x6f933814903561f79137099587737dfb24c6e86d'
    - 20
  - - '0xb44c32dd1ec374224eed43fd827ebe64db16b0df'
    - 20
  - - '0xab0ddc4b1fc1f24d4f7f67ab87b5dd8e5e0c5ac9'
    - 40
  - - '0xc8225ca10f570d4d7ad6cdb6f0bfeb683dc7c938'
    - 40
  says: five validators hold 160 power
  for:
  - what
- id: multisig
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: getMultisig()(address)
  is: '0x3345702fea1669efa1e085610a62f89d159bc0c8'
  says: the bridge multisig
  for:
  - action
- id: rotate-refused
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  data: '0x761c91c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012ece4aa73ee8ea958be327dae41dd785c99711800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000028'
  reverts_with: Multisig required
  says: modifyValidators refuses any sender but the multisig
  for:
  - action
  - justification
- id: rotate-ok
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  data: '0x761c91c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012ece4aa73ee8ea958be327dae41dd785c99711800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000028'
  from: '0x3345702fea1669efa1e085610a62f89d159bc0c8'
  is: 0x
  says: the multisig can modify the validator set
  for:
  - action
  - justification
- id: paused
  call: '0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9'
  fn: isPaused()(bool)
  is: 'false'
  says: withdrawals are not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63105ee9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: L1ERC20Predicate (verified): syncWithdraw pays a withdrawal when ECDSA signatures of the bridge
    registry''s validators reach the power threshold (lines 169-200). A validator that takes real code stops counting:
    a migration notice (PQ-17), INFORMATIONAL (a row added in review). Five validators hold 160 power against a
    threshold of 80, none with code, so one migrating (at most 40) still leaves enough; the bridge multisig, whose
    members are active, can replace a key. Impact liveness. The refuter agreed. The reader corrected one line of
    the mechanism (the recovery reverts at line 180, before the comparison at line 181), which a model check pointed
    out.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkValidatorSignatures (L1ERC20Predicate.sol:180-198) recovers each validator with ECDSA, no ERC-1271; registry reads 5 EOA validators, 160 power, threshold 80; only the multisig rotates"
  claims: "0332d80b8aabce2cdc60cfad4025ef281277b3e870a9d50d74cd00799772e7ca"
related: []
---

## What happens

This bridge holds users' tokens and pays withdrawals signed with ECDSA by validators reaching the registry's power threshold. A validator whose account takes real code stops counting (an EIP-7702 delegation still works). Five validators hold 160 power against a threshold of 80.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0xa8372d6ff00d48a25baa1af16d6a86c936708f4e#code) recovers each validator signature with ECDSA and requires their summed power to reach the registry's threshold.

## Reviewer notes

### Mechanism

syncWithdraw (lines 72-102) decodes the order, hashes it with the chain id and calls _checkValidatorSignatures (lines 169-200), which recovers each signature with ECDSA (line 180), requires it to equal the listed validator (line 181) and to be a valid validator of the bridge registry (line 182), sums getPower and requires the sum to reach consensusPowerThreshold (line 198). Then it transfers the L1 token to the recipient. A validator with real code recovers nothing under EIP-8151, so ECDSA.recover reverts on its signature (line 180) and the relayer must leave it out. The registry's modifyValidators and removeValidators are callable by the bridge multisig only (an eth_call from another sender reverts with 'Multisig required'; from the multisig it succeeds). At the block: not paused; five validators with powers 40, 20, 20, 40, 40 (total 160) and threshold 80; no one key reaches the threshold alone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _checkValidatorSignatures has none (lines 179-195).
- Ruled out: a direct path for a validator: no function lets a validator release a withdrawal by calling; the multisig's recovery (lines 53-61) moves all tokens without signatures, an operator exit, not the validators' act.
- Ruled out: a pause: isPaused is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
