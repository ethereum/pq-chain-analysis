---
id: biconomysponsorshippaymaster-00000072-rotate-signer-before-migrating
format: 2
title: Sponsorship signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop counting once the signer takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  name: BiconomySponsorshipPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x00000072a5f551d6e80b2f6ad4fb256a27841bbc#code
  copies: 2
  family: 11a4c935c0cca61955fcf391b4fdb10f
  upgradeable: 'no'
  admin: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifying signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  file: contracts/sponsorship/BiconomySponsorshipPaymaster.sol
  line: 30
  has: contract BiconomySponsorshipPaymaster is
  says: the contract is named BiconomySponsorshipPaymaster
  for:
  - name
- id: recover
  source: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  file: contracts/sponsorship/BiconomySponsorshipPaymaster.sol
  lines:
  - 416
  - 422
  has: tryRecover(
  says: the signature is recovered with tryRecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  file: contracts/sponsorship/BiconomySponsorshipPaymaster.sol
  lines:
  - 416
  - 422
  has: ') == verifyingSigner ? true : false;'
  says: the recovered address is compared with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  file: contracts/sponsorship/BiconomySponsorshipPaymaster.sol
  lines:
  - 103
  - 111
  has: function setSigner(address newVerifyingSigner) external payable onlyOwner
  says: setSigner stores a new verifying signer and is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  fn: verifyingSigner()(address)
  is: '0xC6dAB8652E5E9749523bA948F42d5944584E4e73'
  says: the stored verifying signer at the block
  for:
  - action
  - what
- id: scode
  code: '0xc6dab8652e5e9749523ba948f42d5944584e4e73'
  is: empty
  says: the signer address holds no code
  for:
  - what
- id: snonce
  nonce: '0xc6dab8652e5e9749523ba948f42d5944584e4e73'
  is: 0
  says: the signer has sent no transactions
  for:
  - what
- id: owner
  call: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  fn: owner()(address)
  is: '0x129443cA2a9Dec2020808a2868b38dDA457eaCC7'
  says: the owner at the block
  for:
  - what
- id: ocode
  code: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: validate-sel
  bytecode: '0x00000072a5f551d6e80b2f6ad4fb256a27841bbc'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x00000072a5f551d6e80b2f6ad4fb256a27841bbc"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x129443ca2a9dec2020808a2868b38dda457eacc7"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x00000072a5f551d6e80b2f6ad4fb256a27841bbc"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x00000072, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures stop counting once the signer takes real code; the owner can
    replace the signer first.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp (BiconomySponsorshipPaymaster.sol:416-422 in _validatePaymasterUserOp) and setSigner onlyOwner (103) are source-checked; signer/owner have no code, signer nonce 0."
  claims: "3eaf9413449cbcff036494b41f37d4a7aacaf72ac740d0e8172be2f7d54927a0"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored verifying signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "97df1098160d1c392f3fe7f0ed45c5ea34e19d1ff42b6f94e6627022bc025847"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "a4bb506d02adb456d701d5bbb54fe4bf37a15d17e793dee0ec5b1883f9e62301"
related: []
---

## What happens

The paymaster recovers a signature with ECDSA and compares it with its stored verifying signer, an address with no code and no sent transactions; the owner can replace it with setSigner. If it takes real code, its signatures stop; no vouch can be set in the bundler's validation.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x00000072a5f551d6e80b2f6ad4fb256a27841bbc#code) recovers the signature with tryRecover and compares it with verifyingSigner.

## Reviewer notes

### Mechanism

recover and cmp show the recovery and the compare with the stored signer. setter shows setSigner and its onlyOwner guard. signer, scode, snonce read the current signer, its code and its transaction count; owner and ocode read the owner and its code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Covered: the owner 0x1294…acc7 replaces the signer by setSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
