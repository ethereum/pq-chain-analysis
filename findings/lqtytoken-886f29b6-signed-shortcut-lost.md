---
id: lqtytoken-886f29b6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA signatures; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  name: LQTYToken
  code: verified
  code_url: https://etherscan.io/address/0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the account, not a permit signature, before moving that account to real
  code.
evidence_level: source
checks:
- id: cname
  source: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  file: contracts/LQTY/LQTYToken.sol
  line: 61
  has: contract LQTYToken is CheckContract, ILQTYToken {
  says: the contract is declared LQTYToken
  for:
  - name
- id: ecdsa
  source: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  file: contracts/LQTY/LQTYToken.sol
  line: 263
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  source: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  file: contracts/LQTY/LQTYToken.sol
  line: 264
  has: 'require(recoveredAddress == owner, ''LQTY: invalid signature'');'
  says: the recovered address must equal the owner
  for:
  - evidence-1
- id: good
  call: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 28
  - '0xb150352f76b2f573af572c5d54b37bddadc2dfb33d984468ca7e629fa4feddd1'
  - '0x6f86927d6ab7684b566ee3ed26931837a2cefae29a9b4940be7326d7e1e5858e'
  is: null
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: bad
  call: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 27
  - '0xed7a80c71fd4636e3c5b31c02a6957a53717075f1e225117e0fcc5e59fa8df4a'
  - '0x30f5dcec09a9943eac1f9a095f6291c65820637d4a3a85b4a422924d46bed96a'
  reverts_with: 'LQTY: invalid signature'
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: badstub
  call: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 27
  - '0xed7a80c71fd4636e3c5b31c02a6957a53717075f1e225117e0fcc5e59fa8df4a'
  - '0x30f5dcec09a9943eac1f9a095f6291c65820637d4a3a85b4a422924d46bed96a'
  reverts_with: 'LQTY: invalid signature'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner is refused the same way
  for:
  - justification
  - what
- id: approve
  call: '0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: the holder's direct approve works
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
- who: r-0x886f29b6, the row's refuter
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
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (LQTYToken.sol:263-264); good accepts a valid signature, bad and badstub revert 'LQTY: invalid signature'; approve works."
  claims: "7b9e433cd5d97bc0b052fa1545c8678cda974db72aa1debfc8ce735383e332c5"
related: []
---

## What happens

Permit sets an allowance from a signature that must recover to the owner's address. A signature by another key is refused even when the owner address holds code that answers ERC-1271. A holder whose account takes real code can no longer permit; approve from the account still works.

## Evidence

- [permit](https://etherscan.io/address/0x886f29b6e0a0461cb5ac6baf55ae0033cffc48eb#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ecdsa and req: permit recovers with ecrecover and requires the owner. good: a valid signature is accepted. bad and badstub: the same wrong-key call reverts with and without ERC-1271-answering code at the owner. approve: the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts like bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
