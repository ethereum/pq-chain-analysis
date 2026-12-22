---
id: spacegirls-b305298e-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed relayed path; the holder's own direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  name: Spacegirls
  code: verified
  code_url: https://etherscan.io/address/0xb305298e194a85441d01bcce72df4f45c689fe70#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95ae3b32e83ea7ff93913e688476a819121a1f3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Make your own calls, such as setApprovalForAll, instead of signing relayed calls before moving your account
  to real code.
evidence_level: source
checks:
- id: name-src
  source: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  file: Spacegirls.sol
  line: 1699
  has: contract Spacegirls is ERC721Tradable {
  says: the contract is named Spacegirls
  for:
  - name
- id: verify-src
  source: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  file: Spacegirls.sol
  lines:
  - 1534
  - 1552
  has: ecrecover(
  says: verify compares the signer with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: exec-src
  source: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  file: Spacegirls.sol
  lines:
  - 1478
  - 1512
  has: Signer and signature do not match
  says: executeMetaTransaction requires verify to pass before the relayed call
  for:
  - evidence-2
  - what
- id: valid
  call: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x905ea497aca9fabb6c0cf6d0f25162af02608654647a5abdc36a8f0b62945425'
  - '0x46fc429a01cf6a636ac22d31a55dbc704e3d5570a1c76f23357c0022d96bd395'
  - 27
  is: 0x
  says: a valid signature by a key with no code is accepted and the call runs
  for:
  - action
  - what
- id: stub-bad
  call: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x905ea497aca9fabb6c0cf6d0f25162af02608654647a5abdc36a8f0b62945425'
  - '0x46fc429a01cf6a636ac22d31a55dbc704e3d5570a1c76f23357c0022d96bd395'
  - 28
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: a wrong signature is refused even when the user's address holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0xb305298e194a85441d01bcce72df4f45c689fe70'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: setApprovalForAll called directly from an address that holds code works
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb305298e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: verify (Spacegirls.sol:1534-1552) compares signer only with ecrecover, no isValidSignature in source; valid call succeeds at the block (path live), direct call works."
  claims: "493731aec306e52911362eeea5ca4b6228c5c04b4aa2d5fa1b098b343c49501d"
related: []
---

## What happens

executeMetaTransaction runs a relayed call for a user when ecrecover returns that user's address. An address holding real code is never asked for its own approval, so a signed call for it is refused. A valid signature is accepted at the block, and the user's own direct call works.

## Evidence

- [verify](https://etherscan.io/address/0xb305298e194a85441d01bcce72df4f45c689fe70#code) compares the signer with the result of ecrecover.
- [executeMetaTransaction](https://etherscan.io/address/0xb305298e194a85441d01bcce72df4f45c689fe70#code) requires that match before it relays the call.

## Reviewer notes

### Mechanism

exec-src shows the relayed call runs only after verify, and verify-src shows verify compares the user with ecrecover. valid shows a signature by a key with no code is accepted. stub-bad shows a bad signature for an address that holds code answering the ERC-1271 magic value is refused, so the account is not asked. direct shows the same act from the user's own address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub-bad refuses a bad signature for an address that holds code answering the magic value, as it does for one without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
