---
id: agovlpstaking-6b275539-rotate-signer-before-migrating
format: 2
title: Deposit validator key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The validator is a signing key with no code; the owner can replace it with setValidator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b275539a77898f7c075de28559ba5ff84990689'
  name: AGOVLPStaking
  code: verified
  code_url: https://etherscan.io/address/0x4656b40fed25813f2686424cc1d54a503b8bac37#code
  proxy_of: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89109d3c2fe1e56ee3c83a442883b12c3042bd62'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the validator with setValidator before its account takes real code.
evidence_level: source
checks:
- id: verify-call
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  lines:
  - 151
  - 152
  has: if (!_verify(_msgSender(), round, agovInAmount, lock, mpwrOutAmount, timestamp, signature))
  says: deposit reverts when the call to _verify returns false
  for:
  - evidence-1
  - what
- id: verify-def
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 333
  has: function _verify(
  says: the declaration of _verify
  for:
  - evidence-1
  - what
- id: name
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 26
  has: contract AGOVLPStaking is
  says: the implementation's contract line names AGOVLPStaking
  for:
  - name
- id: impl
  storage: '0x6b275539a77898f7c075de28559ba5ff84990689'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004656b40fed25813f2686424cc1d54a503b8bac37'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: adm
  storage: '0x6b275539a77898f7c075de28559ba5ff84990689'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x89109d3c2fe1e56ee3c83a442883b12c3042bd62'
  says: the proxy's admin slot holds the admin address
  for:
  - admin
- id: recover
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 346
  has: address messageSender = messageHash.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 348
  has: if (messageSender != validator) return false;
  says: the recovered address is compared with the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: decl-val
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 46
  has: address private validator;
  says: validator is declared after llcGift in the contract's state
  for:
  - what
- id: decl-gift
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 44
  has: address public llcGift;
  says: llcGift is declared on line 44
  for:
  - what
- id: decl-agov
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 38
  has: address public agovToken;
  says: agovToken is the first address declared
  for:
  - what
- id: agov-get
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: agovToken()(address)
  is: '0xd1420af453fd7bf940573431d416cace7ff8280c'
  says: agovToken() reads this address
  for:
  - what
- id: agov-slot
  storage: '0x6b275539a77898f7c075de28559ba5ff84990689'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000c9'
  is: '0xd1420af453fd7bf940573431d416cace7ff8280c'
  says: slot 201 holds the same address, so the first declared address sits in slot 201
  for:
  - what
- id: gift-get
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: llcGift()(address)
  is: '0xf776f35575a91d52f0150002487840d67e89b23e'
  says: llcGift() reads this address
  for:
  - what
- id: gift-slot
  storage: '0x6b275539a77898f7c075de28559ba5ff84990689'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000cc'
  is: '0xf776f35575a91d52f0150002487840d67e89b23e'
  says: slot 204 holds llcGift, so validator, declared next, sits in slot 205
  for:
  - what
- id: val-slot
  storage: '0x6b275539a77898f7c075de28559ba5ff84990689'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000cd'
  is: '0x9e57779542337740063c0903980d8ca8714418bb'
  says: slot 205 reads the stored validator address
  for:
  - what
- id: val-code
  code: '0x9e57779542337740063c0903980d8ca8714418bb'
  is: empty
  says: the validator account holds no code at the block
  for:
  - justification
  - what
- id: val-nonce
  nonce: '0x9e57779542337740063c0903980d8ca8714418bb'
  is: 0
  says: the validator account has sent no transaction at the block
  for:
  - what
- id: set-line
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 360
  has: function setValidator(address _validator) external onlyOwner {
  says: setValidator is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: owner()(address)
  is: '0xab74e86d7da7966678e72bfb24b6e7c5d510b81c'
  says: the owner read at the block
  for:
  - what
- id: owner-code
  code: '0xab74e86d7da7966678e72bfb24b6e7c5d510b81c'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: rotate-guard
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: setValidator(address)
  args:
  - '0x9e57779542337740063c0903980d8ca8714418bb'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setValidator reverts for a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  from: '0xab74e86d7da7966678e72bfb24b6e7c5d510b81c'
  reverts: false
  says: the same call from the owner does not revert
  data: '0x1327d3d80000000000000000000000009e57779542337740063c0903980d8ca8714418bb'
  for:
  - action
  - justification
  - what
- id: pause-line
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 136
  has: ) external payable whenNotPaused nonReentrant {
  says: deposit carries the whenNotPaused modifier
  for:
  - what
- id: round-line
  source: '0x4656b40fed25813f2686424cc1d54a503b8bac37'
  file: contracts/agov-lp-migration/AGOVLPStaking.sol
  line: 138
  has: if (currentRound != round || currentRound == 0) revert InvalidRound();
  says: deposit requires the stated round to be the current one
  for:
  - what
- id: paused
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: paused()(bool)
  is: false
  says: paused() reads false at the block
  for:
  - what
- id: round
  call: '0x6b275539a77898f7c075de28559ba5ff84990689'
  fn: currentRound()(uint256)
  is: 4
  says: currentRound reads 4 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6b275539, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The validator is a signing key with no code; the owner can replace it with
    setValidator.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: deposit reverts on a false _verify (lines 151-152), _verify recovers and compares with validator (346, 348), validator sits in slot 205 (decl lines, slots 201/204/205 read), no code and nonce 0, setValidator onlyOwner (line 360; non-owner revert and owner call read), owner has no code, paused false and currentRound 4 read with the deposit guards (lines 136, 138) so the path is stated live."
  claims: "64ebd6d6c03b696215f0d4cd40b227d8f2660fc78f3fa439d93ce993a120462c"
related: []
---

## What happens

A deposit must carry a signature that recovers to the stored validator. At the block the validator account holds no code and has sent no transaction. The owner, an account with no code, can replace it with setValidator. paused() reads false and currentRound reads 4.

## Evidence

- [_verify](https://etherscan.io/address/0x6b275539a77898f7c075de28559ba5ff84990689#code) returns false unless the recovered address is the stored validator.
- [setValidator](https://etherscan.io/address/0x6b275539a77898f7c075de28559ba5ff84990689#code) is restricted to the owner.

## Reviewer notes

### Mechanism

recover and compare read the signature's signer against the stored validator. decl-val, decl-gift, decl-agov with agov-slot, gift-slot and val-slot place the validator in slot 205; val-code and val-nonce read that account. set-line, rotate-guard and rotate-ok show the owner's setValidator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: recover and compare show the recovered address is compared with the validator directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
