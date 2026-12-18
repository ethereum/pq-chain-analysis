---
id: contract-d20503bd-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signed call's signer is the account manager() returns; whether it can be replaced was not read.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  code: bytecode
  code_url: https://etherscan.io/address/0xd20503bdef236cdf92547ee31c919c3ad70d8bdc#code
  proxy_of: '0x5b56e59812d016074d7d2d8e96af50d9966787e2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcbc35cd78c6ce539c9f7b946e90b1271d61df110'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005b56e59812d016074d7d2d8e96af50d9966787e2'
  says: the address holds the implementation address in its EIP-1967 slot
  for:
  - notes
- id: signer
  call: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  fn: manager()(address)
  is: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  says: the account the signer check compares against, read through this address
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  slot: '0x3'
  is: '0x000000000000000000000000fe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  says: slot 3 holds the same account manager() returns
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - what
- id: wrong-signer
  call: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  data: '0x27cc37b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004131dab51a82b2fc1389da6250eb2f482eb6ed62358320e310ccb487a60d2d9b361c7a54536a7a0122a523ca01277104dd4b5cb6beb5d5ccb20d7d4e799241d4be1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Port3IFO: invalid signer'
  says: a signature by a throwaway key, whose address is not manager(), reverts with this message
  for:
  - what
- id: right-signer
  call: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  data: '0x27cc37b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004131dab51a82b2fc1389da6250eb2f482eb6ed62358320e310ccb487a60d2d9b361c7a54536a7a0122a523ca01277104dd4b5cb6beb5d5ccb20d7d4e799241d4be1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000177eb26728db0a889df15f7042537a0b32d3ee74'
  reverts_with: not ifo time
  says: with slot 3 set to the throwaway key's address the same call passes the signer check and reverts later with
    this message
  for:
  - evidence-1
  - justification
  - what
- id: changed-arg
  call: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  data: '0x27cc37b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004131dab51a82b2fc1389da6250eb2f482eb6ed62358320e310ccb487a60d2d9b361c7a54536a7a0122a523ca01277104dd4b5cb6beb5d5ccb20d7d4e799241d4be1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000177eb26728db0a889df15f7042537a0b32d3ee74'
  reverts_with: 'Port3IFO: invalid signer'
  says: with slot 3 set to the throwaway key's address and one argument changed the same signature is refused with
    the signer message
  for:
  - justification
  - what
- id: code-signer
  call: '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc'
  data: '0x27cc37b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004131dab51a82b2fc1389da6250eb2f482eb6ed62358320e310ccb487a60d2d9b361c7a54536a7a0122a523ca01277104dd4b5cb6beb5d5ccb20d7d4e799241d4be1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd20503bdef236cdf92547ee31c919c3ad70d8bdc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000002222222222222222222222222222222222222222'
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'Port3IFO: invalid signer'
  says: with slot 3 set to an account whose code returns the ERC-1271 magic value the same signature is refused
    with the signer message
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: Re144Z33xd20503bd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: no replay is listed; the implementation''s 3 STATICCALLs all pass GAS (no fixed amount),
    so a gas break looks unlikely but is not shown by a check'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call''s signer is the account manager() returns; whether it can
    be replaced was not read. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: wording: no replay is listed; the implementation''s 3 STATICCALLs all pass GAS (no fixed amount),
    so a gas break looks unlikely but is not shown by a check.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate states what it read: manager() equals slot 3 (signer, signer-slot), wrong-signer refused, right-signer passes the check then reverts 'not ifo time'; reopening left as open question."
  claims: "61774f1b0b46f3417a16cc80fa3834aee93cba9fd1d3cdf882e70dc11d06f548"
related: []
---

## What happens

A signature from the account manager() returns passes the signer check; one from another key reverts with "invalid signer". That account holds no code and has sent no transaction. A valid signature then reverts with "not ifo time"; whether that reopens was not read.

## Evidence

- [This address](https://etherscan.io/address/0xd20503bdef236cdf92547ee31c919c3ad70d8bdc#code) passes the signer check for a signature from the account in slot 3 and reverts with "not ifo time" afterwards.

## Reviewer notes

### Mechanism

right-signer and changed-arg differ in one argument: the signature passes the signer check for the signed arguments when slot 3 holds the signing key. wrong-signer is the unmodified state. code-signer changes only slot 3 to an account with code answering the magic value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: code-signer: a signer account with code answering the ERC-1271 magic value is still refused for this signature.

### Questions

- The implementation is unverified: the signature recovery is tied only by the differential calls, not by source lines.
- Only pool 0's path to the signed call was run; whether other guards or pools differ was not read.
- Whether the signer account can be replaced, and by whom, was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
