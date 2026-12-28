---
id: rainvestingv2-de46cf01-fixed-signer
format: 2
title: Rain vesting stops registering if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, beneficiaries lose the registration and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde46cf01561b68b4df4f32502768af47240dddde'
  name: RainVestingV2
  code: verified
  code_url: https://etherscan.io/address/0xde46cf01561b68b4df4f32502768af47240dddde#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7263d72d8526fe0f7de896bed0b2c3c329436f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, register the remaining beneficiaries, or withdraw the tokens
  and redeploy with a new signer.
evidence_level: source
checks:
- id: ecdsa
  source: '0xde46cf01561b68b4df4f32502768af47240dddde'
  file: contracts/RainVestingV2.sol
  line: 85
  has: ecrecover(digest, v, r, s) == cSigner
  says: addBeneficiary requires the recovered address to be the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xde46cf01561b68b4df4f32502768af47240dddde'
  file: contracts/RainVestingV2.sol
  line: 26
  has: address public immutable cSigner;
  says: the signer is immutable, set once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xde46cf01561b68b4df4f32502768af47240dddde'
  file: contracts/RainVestingV2.sol
  lines:
  - 33
  - 39
  has: msg.sender == owner() || tokenAmounts[msg.sender] > 0
  says: claimTokens needs no signature, only a registered amount
  for:
  - what
- id: withdraw
  source: '0xde46cf01561b68b4df4f32502768af47240dddde'
  file: contracts/RainVestingV2.sol
  lines:
  - 156
  - 166
  has: _token.safeTransfer(address(msg.sender), withdrawAmount);
  says: the owner can withdraw the whole token balance
  for:
  - action
  - what
- id: signer
  call: '0xde46cf01561b68b4df4f32502768af47240dddde'
  fn: cSigner()(address)
  is: '0x5Ec051E90Ab59e678d00aCA791286362106c606e'
  says: the fixed signer
  for:
  - evidence-2
- id: signer-eoa
  code: '0x5ec051e90ab59e678d00aca791286362106c606e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xe7263d72d8526fe0f7de896bed0b2c3c329436f4'
  is: empty
  says: the owner is an account without code, able to call withdraw
  for:
  - action
  - what
- id: token
  call: '0xde46cf01561b68b4df4f32502768af47240dddde'
  fn: token()(address)
  is: '0x71Fc1F555a39E0B698653AB0b475488EC3c34D57'
  says: the vested token is RAIN
  for:
  - what
- id: balance
  call: '0x71fc1f555a39e0b698653ab0b475488ec3c34d57'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde46cf01561b68b4df4f32502768af47240dddde'
  is: '1119016754372427983539103'
  says: the contract holds about 1.12 million RAIN
  for:
  - evidence-2
- id: "who-sends"
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "contracts/RainVestingV2.sol"
  line: 64
  has: "function addBeneficiary("
  says: "addBeneficiary doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  lines: [101, 114]
  has: "function claimTokens() public onlyBeneficiaries {"
  says: "a registered beneficiary claims without a signature"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-de46cf01, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; it should say the team keeps the signer''s account free of real code, or
    the owner withdraws the RAIN and redeploys with a new signer, paying registered beneficiaries their unclaimed
    share (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RainVestingV2 registers a beneficiary only with an ECDSA signature of its immutable cSigner;
    claims need no signature and the owner (an account without code) can withdraw every token. Re-rated MEDIUM ->
    INFORMATIONAL PQ-17 (migration notice: only new registrations stop if the signer moves its account to code;
    nothing locks). Candidate: whether any allocation still waits to be registered (vesting ended in 2022). Reader
    correction from the refuter: action added (register the rest, or withdraw and redeploy with a new signer, backed
    by the immutable signer and the owner''s withdraw).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addBeneficiary requires ecrecover == immutable cSigner (RainVestingV2.sol:85, :26), no setter, no proxy; signer EOA has no code; claim and withdraw need no signature"
  claims: "0c6c6c39cc606d7cb84e31b5e9bcc9858a2a1e5dbb70a90957795ac1dc1d8993"
related: []
---

## What happens

This RAIN vesting contract registers a beneficiary only with an ECDSA signature of a signer fixed in the code. If that signer's account takes real code, nobody new can register. Beneficiaries cannot make it vouch. Registered beneficiaries claim without a signature; the owner can withdraw the tokens.

## Evidence

- [addBeneficiary](https://etherscan.io/address/0xde46cf01561b68b4df4f32502768af47240dddde#code) requires ecrecover of the signed amount to equal the immutable cSigner.
- At the block the [contract](https://etherscan.io/address/0xde46cf01561b68b4df4f32502768af47240dddde) holds 1,119,016 RAIN; its signer's account has no code.

## Reviewer notes

### Mechanism

addBeneficiary (lines 64-99) builds an EIP-712 digest of (beneficiary, amount) and requires ecrecover(digest, v, r, s) == cSigner (lines 84-87), then records the beneficiary's amount. cSigner is immutable, set in the constructor (lines 26, 56); no function changes it and the contract is not a proxy. claimTokens (lines 101-114) needs no signature: msg.sender must be the owner or a registered beneficiary. withdraw (lines 156-166) lets the owner take any token balance. So a signer that moves to real code ends only new registrations. Amended text: beneficiaries need the key's signature and lose the registration when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: claimTokens pays beneficiaries already registered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a way to replace the signer: cSigner is immutable (line 26) and set only in the constructor (line 56); the contract has no proxy slots or DELEGATECALL (tool facts).
- Ruled out: locked funds: claims need no signature (lines 101-114) and the owner, an account without code, can withdraw every token (lines 156-166).
- Ruled out: an ERC-1271 path for a signer with code: addBeneficiary compares only the ecrecover result (lines 84-87).
- Whether an allocation still waits to be registered can't be read here: only the signer's signed messages say so. The last call to the contract was at block 22,703,701, and registering has no end date in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
