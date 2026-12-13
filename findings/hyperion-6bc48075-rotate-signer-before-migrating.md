---
id: hyperion-6bc48075-rotate-signer-before-migrating
format: 2
title: Validator keys must be rotated before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator signature is checked by ecrecover alone; updateValset can store a new set's checkpoint.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  name: Hyperion
  code: verified
  code_url: https://etherscan.io/address/0x6bc48075f283e1c2b048e94765c3398b5b057497#code
  copies: 4
  family: f809a25c2db066c7d6704cdff2b56b34
  upgradeable: 'no'
  admin: '0x7e62c5e7eba41fc8c25e605749c476c0236e0604'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace any validator key with updateValset before moving that validator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 60
  has: contract Hyperion is
  says: the contract is named Hyperion
  for:
  - what
- id: ecdsa
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 209
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a validator signature is checked only by comparing the signer with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  lines:
  - 300
  - 309
  has: function updateValset(
  says: updateValset takes a new validator set, the current one and their signatures
  for:
  - action
  - justification
  - what
- id: setcp
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 363
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: the new set's checkpoint replaces the stored one
  for:
  - action
  - justification
  - what
- id: nopause
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 309
  has: external whenNotPaused
  says: updateValset runs only while the contract is not paused
  for:
  - what
- id: paused
  call: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: thr
  call: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  fn: state_powerThreshold()(uint256)
  args: []
  is: '1431655765'
  says: a power threshold is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6bc48075, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: validator signatures are checked with ecrecover alone and updateValset stores
    a new set''s checkpoint; reader corrections after two reviewer rejections (unproven): the batch and power-threshold
    sentences and the owner-shortcut remark, no check reading them, were cut; refuter agreed on the earlier draft.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (Hyperion.sol:199-210, pure) is the only validator signature check, via checkValidatorSignatures in updateValset; ecdsa, setcp, nopause, paused and thr back each sentence; path live."
  claims: "90c6e9067d1ea8c49663de27c3bdf45d587be875c4b8e49469f3a2555f3ab66c"
related: []
---

## What happens

Hyperion compares each validator signature with the ecrecover result alone and stores a power threshold. A validator with real code is not asked through ERC-1271; updateValset takes the current set and stores the new set's checkpoint. At the block the contract is not paused.

## Evidence

- [verifySig](https://etherscan.io/address/0x6bc48075f283e1c2b048e94765c3398b5b057497#code) compares the signer with the ecrecover result, with no ERC-1271 call.

## Reviewer notes

### Mechanism

ecdsa shows each validator signature is matched with ecrecover. rotate shows updateValset takes the current set and signatures; setcp shows it stores the new checkpoint. nopause shows it runs only while not paused; paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: ecdsa shows the only signer check is ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
