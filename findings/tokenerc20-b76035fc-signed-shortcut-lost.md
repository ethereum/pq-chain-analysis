---
id: tokenerc20-b76035fc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers only an ECDSA signer; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xae5be6d490c47c7417e91b7911d3a0ce3553438d#code
  proxy_of: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  copies: 235
  family: a066538d4017d2c47d252267ffdc3730
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not by permit, before moving the holding account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  has: '0x363d3d373d3d3d363d73ae5be6d490c47c7417e91b7911d3a0ce3553438d5af43d82803e903d91602b57fd5bf3'
  says: this address is a minimal proxy that runs the verified implementation's code
  for:
  - name
- id: name
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: contracts/token/TokenERC20.sol
  line: 42
  has: contract TokenERC20 is
  says: the implementation's contract is called TokenERC20
  for:
  - name
- id: permit-src
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 branch in the
    lines that follow
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4d4aa50bb817503e50fcd905aa776a1e96f6961481767e60b6bf412b39c8cc935c025f9a67adc083fd7a010533c0482fff8630d3e2fa62b2eeb088215141e6bb'
  is: 0x
  says: 'permit with a valid signature from the owner''s key is accepted: the signed path runs'
  for:
  - what
- id: permit-bad
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bac025d8e980b3a234deeae9aebe1acdb70ea65ec2d7bb320cfaeab0217786f7f6227555147399890c868bd6e44583527d178615508e348d65ed12f5cbcf7f24f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit with another key's signature reverts
  for:
  - notes
- id: permit-bad-1271
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bac025d8e980b3a234deeae9aebe1acdb70ea65ec2d7bb320cfaeab0217786f7f6227555147399890c868bd6e44583527d178615508e348d65ed12f5cbcf7f24f'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'same call, the owner now holds code that answers the ERC-1271 magic value: still reverts, so permit never
    asks the owner'
  for:
  - justification
  - what
- id: approve-direct
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the holder whose account holds that code can still approve by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: totalSupply()(uint256)
  is: '4400000000000000000000'
  says: total supply is 4400000000000000000000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb76035fc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA-only (draft-ERC20PermitUpgradeable.sol:71-72), permit-ok shows the path live, approve-direct works with owner code; every claim backed, no duplicate"
  claims: "34b9f90e0e3b98f99c774161df20ed60497a24f8277d039bcc3b8e02b58b5fbd"
related: []
---

## What happens

The token accepts a permit when its ECDSA signature recovers to the owner; a valid signature is accepted and the total supply is 4400000000000000000000. An owner whose account holds real code is never asked through ERC-1271, so its permit fails; its direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xae5be6d490c47c7417e91b7911d3a0ce3553438d#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit-src: permit recovers an ECDSA signer and requires it to equal the owner. permit-bad-1271: with owner code answering the magic value a wrong signature still reverts. approve-direct: the direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999; 235 addresses run this code.
- Ruled out: permit-bad-1271: no ERC-1271 branch for owners with code; permit-ok shows the path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
