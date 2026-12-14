---
id: contract-edaacd02-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit takes only the owner's ECDSA signature; approve still works, so only the signed shortcut is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  code: bytecode
  code_url: https://etherscan.io/address/0xedaacd02652b56d521fb087fd9a538d65974bae9#code
  proxy_of: '0x83919e495ec315834f2cae4d0c34ee443d47a6fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcb4e14c03c3d7a9d2411a2d8f205cea426d7c8f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set allowances with approve instead of permit before moving the account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x83919e495ec315834f2cae4d0c34ee443d47a6fd'
  says: the proxy's implementation slot names an implementation whose code runs here
  for:
  - notes
- id: supply
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: totalSupply()(uint256)
  is: 97062617000000000000000000
  says: total supply reads 97062617000000000000000000
  for:
  - what
- id: paused
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: okplain
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1000
  - 4102444800
  - 27
  - '0xd319bbbf4b84c65ed4f5fe1178fcd01081972f1c70acf8ce5396fea73839e8ac'
  - '0x2d63a52c2e2b16d188b4bc16d6c5138168dc5a7a05cf97e1294ea80374a8f3b8'
  says: permit with a valid signature of the owner succeeds
  is: []
  for:
  - evidence-1
  - what
- id: okstub
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1000
  - 4102444800
  - 27
  - '0xd319bbbf4b84c65ed4f5fe1178fcd01081972f1c70acf8ce5396fea73839e8ac'
  - '0x2d63a52c2e2b16d188b4bc16d6c5138168dc5a7a05cf97e1294ea80374a8f3b8'
  says: the same call succeeds with ERC-1271-answering code at the owner
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
  for:
  - evidence-1
  - justification
- id: badplain
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1000
  - 4102444800
  - 28
  - '0xd319bbbf4b84c65ed4f5fe1178fcd01081972f1c70acf8ce5396fea73839e8ac'
  - '0x2d63a52c2e2b16d188b4bc16d6c5138168dc5a7a05cf97e1294ea80374a8f3b8'
  says: permit with a signature of another signer reverts
  reverts: true
  for:
  - evidence-1
- id: badstub
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1000
  - 4102444800
  - 28
  - '0xd319bbbf4b84c65ed4f5fe1178fcd01081972f1c70acf8ce5396fea73839e8ac'
  - '0x2d63a52c2e2b16d188b4bc16d6c5138168dc5a7a05cf97e1294ea80374a8f3b8'
  says: the same call still reverts with ERC-1271-answering code at the owner
  reverts: true
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xedaacd02652b56d521fb087fd9a538d65974bae9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1000
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve called by an owner whose account has code succeeds
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x83919e495ec315834f2cae4d0c34ee443d47a6fd'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xedaacd02, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified implementation); refuter agreed,
    no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: okplain/okstub vs badplain/badstub (one variable: owner code) show permit takes only the ECDSA owner signature; approve passes from a coded owner; paused() false, supply read."
  claims: "8aff07e064cefd4af5f438f5712e2c018919a06ab30945a408093e20236fb9a1"
related: []
---

## What happens

Supply reads 97062617000000000000000000 and paused() reads false. Permit accepts the owner's ECDSA signature and does not ask an owner's ERC-1271 code. An owner whose account takes real code loses permit; approve still works.

## Evidence

- [Permit at this proxy](https://etherscan.io/address/0xedaacd02652b56d521fb087fd9a538d65974bae9#code) passes for the owner's signature and reverts for another signer's, with or without ERC-1271-answering code at the owner.

## Reviewer notes

### Mechanism

Checks okplain and okstub: permit passes for the owner's signature. Checks badplain and badstub: a signature of another signer reverts in both, so the ERC-1271-answering code changes nothing. Check no1271: the implementation holds no ERC-1271 selector. Check approve: the direct call works from such an owner. The proxy delegates to the implementation (check impl).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: supply and paused() read as in checks supply and paused, and okplain shows permit runs without the stub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
