---
id: contract-9b2e1d03-signed-shortcut-lost
format: 2
title: tOWNTUNE holders lose permit and delegateBySig if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed shortcuts stop for a holder with real code; the direct approve and delegate keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b2e1d035a136ad3679a2aa5f0518746f74f2329#code
  copies: 2
  family: 38f78fe96356356de6a49bfd414e9ae1
  upgradeable: 'no'
  admin: '0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve and delegate directly instead of permit and delegateBySig before moving a holder account to
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  is: contract
  bytes: 10719
  says: this address holds 10,719 bytes of contract code
  for:
  - evidence-1
- id: name
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: name()(string)
  is: tOWNTUNE
  says: the contract's name() is tOWNTUNE
  for:
  - what
- id: supply
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000000'
  says: total supply is positive, so holders exist
  for:
  - what
- id: permit-ok
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x49AD9e08ADb4cB31DF06146b78EC5dAD3DBB9777'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x58b321a205f09662f81cd51a3ae401d12f662fc164345d34475dfed5c2711c04'
  - '0x4c7e45ebeadd1b36a7ec658ebc63928407dae5ab76f8ce99fe9089773ed4251b'
  is: []
  says: 'permit runs, no revert, for a throwaway key''s valid signature for its own account: path is live'
  for:
  - action
  - evidence-1
  - what
- id: permit-stub
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xc2dc5e9fb6266f479b80b7bcb4a32a2e3f29aad2fee3d651727a28fbc0176eaf'
  - '0x58b2e0287a4ccb9b2cc4afd6455374ac38853d5ad23e2fac864ef9b9b4acff33'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000049ad9e08adb4cb31df06146b78ec5dad3dbb9777'
  says: a stub owner answering valid to ERC-1271 is refused for another key's signature; the revert names the recovered
    key
  for:
  - evidence-1
  - justification
  - what
- id: stub-valid
  call: '0x5555555555555555555555555555555555555555'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub account's code answers the ERC-1271 magic value to any signature
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the contract's code
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  has: 60015afa1561
  says: the code calls the precompile at address 1 forwarding all its gas
  for:
  - justification
  - what
- id: deleg-ok
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 4102444800
  - 28
  - '0x780293f0d5c44582d4e00b2ffcc9d21cafa7297bb12882abef5d7c9cde86b04a'
  - '0x1e71a81376bac967dc0b036e3ae76eec076b14aa95504d720a0dd0629b551cca'
  is: []
  says: 'delegateBySig runs, no revert, for a throwaway key''s valid signature: path is live'
  for:
  - action
  - what
- id: holder-code
  code: '0xb10b5cdbadb9eebf6cc02e7b66561d9422b14a29'
  is: contract
  says: a holder of 250,000,000 tokens at the block is an account with real code
  for:
  - evidence-2
  - what
- id: holder-bal
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb10b5cdbadb9eebf6cc02e7b66561d9422b14a29'
  is: '250000000000000000000000000'
  says: that holder's balance
  for:
  - what
- id: approve-ok
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xb10b5cdbadb9eebf6cc02e7b66561d9422b14a29'
  is: true
  says: that holder, an account with real code, calls approve directly and it returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-ok
  call: '0x9b2e1d035a136ad3679a2aa5f0518746f74f2329'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb10b5cdbadb9eebf6cc02e7b66561d9422b14a29'
  is: []
  says: that holder calls delegate directly and it does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b2e1d03, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): tOWNTUNE holders lose permit and delegateBySig if their account
    takes real code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the
    magic value is refused; the holder''s direct call still works); path state as the card states it from the guards
    read: A holder whose account takes real code loses both; approve and delegate still work. Evidence: bytecode
    evidence (unverified code), a candidate. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-stub shows permit refuses an ERC-1271-valid stub owner for another key's signature; permit-ok, deleg-ok, approve-ok and delegate-ok back the live path and the direct calls."
  claims: "3ba9d5ef88c5cc2c259c6d83c45b2fe147dee694e67bb9c012fcdac4e25b8d5c"
related: []
---

## What happens

tOWNTUNE runs permit and delegateBySig for a valid signature made by the account's own key, and its supply is positive. It never asks an owner with code through ERC-1271. A holder whose account takes real code loses both; approve and delegate still work.

## Evidence

- [Contract code](https://etherscan.io/address/0x9b2e1d035a136ad3679a2aa5f0518746f74f2329#code): permit refuses an owner that answers valid to ERC-1271 and accepts the owner's own key.
- [Contract code](https://etherscan.io/address/0x9b2e1d035a136ad3679a2aa5f0518746f74f2329#code): a holder with real code calls approve and delegate directly.

## Reviewer notes

### Mechanism

permit-ok and deleg-ok: both signed calls run for a valid signature, so the path is live (supply shows holders). permit-stub: with an owner whose code answers valid (stub-valid), a signature by another key reverts naming the recovered key; no1271 shows no ERC-1271 selector; ecrec shows a call to the precompile at address 1. approve-ok and delegate-ok: direct calls work from a holder with real code (holder-code).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Source is not verified at this address (code check only): evidence is bytecode and calls, so the finding stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
