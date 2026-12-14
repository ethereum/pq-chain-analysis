---
id: rep-885d7f09-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation recovers with ECDSA only; the holder's own delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  name: Rep
  code: verified
  code_url: https://etherscan.io/address/0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call delegate yourself instead of delegateBySig once your account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  file: src/Rep/Rep.sol
  line: 11
  has: contract Rep is ERC20
  says: the contract is declared as Rep
  for:
  - name
- id: sig
  source: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 154
  - 163
  has: address signer = ECDSA.recover(
  says: the signed delegation recovers its signer with ECDSA and delegates for that address
  for:
  - evidence-1
  - justification
  - what
- id: dirsrc
  source: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 139
  - 141
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the holder delegate by calling it
  for:
  - what
- id: no1271
  bytecode: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - justification
  - what
- id: direct
  call: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  fn: delegate(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
  says: delegate succeeds from an owner address that holds code answering the ERC-1271 magic value
  for:
  - action
  - justification
- id: supply
  call: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  fn: totalSupply()(uint256)
  is: 12136150000000000999685924
  says: total supply is 12136150000000000999685924
  for:
  - what
- id: live
  call: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  - 4102444800
  - 28
  - '0x644f1fc867a8a1ad585442eae04b3e32caef4406d04d82c7527778bf3cb1592e'
  - '0x7e430be26815f54ccfaa572f656c727631e089e90c818be70bbc760565a0b108'
  is: []
  says: a valid signature with nonce 0 and a far expiry is accepted
  for:
  - what
- id: badnonce
  call: '0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 4102444800
  - 28
  - '0x644f1fc867a8a1ad585442eae04b3e32caef4406d04d82c7527778bf3cb1592e'
  - '0x7e430be26815f54ccfaa572f656c727631e089e90c818be70bbc760565a0b108'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: the same signature with a wrong nonce is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x885d7f09, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig (ERC20Votes.sol 154-163) shows delegateBySig recovering with ECDSA; dirsrc and direct show delegate working; live/badnonce show the path runs at the block; names come from source/call reads."
  claims: "55277c9c9d45ad9ea68a0f40e3bb451cdc587cd08ea2e06a4a00900777c63e35"
related: []
---

## What happens

Votes can be delegated by a signed message or by the holder's own call. The signed path recovers the signer with ECDSA only, so an account that takes real code stops using it. Total supply reads 12136150000000000999685924 and a valid signature is accepted.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x885d7f09dbd93204c0dad95f5e226b0966e6fa9b#code) recovers the signer with ECDSA and has no other signature check.

## Reviewer notes

### Mechanism

sig shows the signed delegation recovered with ECDSA; no1271 shows no ERC-1271 selector in the code; direct shows delegate working from an owner address that holds code; live shows a valid signature accepted and a wrong nonce refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for signers with code: no1271 finds no selector in the code and sig shows the only signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
