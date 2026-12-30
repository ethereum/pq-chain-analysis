---
id: contract-1d34c518-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three of their keys moves its ETH'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d34c51825d6ad8d1f086d00ea884da564da9897#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 3609
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: getOwners()(address[])
  is:
  - '0x001fb23b1ff6f61f2ca6e671af374a5c0aa93fef'
  - '0x20a5ea52ad96c1e54c31f946b88f9f319dd12379'
  - '0x4ec401f47103a41789ff6c2bd9708061171c61d9'
  - '0x722bf58fc77d55185842629d5c3539c2d51c4602'
  - '0x9c5cc61e05ae55402f1903dbf03ee0d439f66cda'
  - '0xd5b3aad5af8f52019dd4dc19466ea6b608625ff7'
  - '0xda0a0ac05e44f959544fd90e6b58dd1cd765d708'
  says: the wallet stores seven owners
  for:
  - justification
  - what
- id: nonce
  call: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run at the block
  for:
  - what
- id: nonce-earlier
  call: '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  fn: nonce()(uint256)
  is: 1
  at: 26000000
  says: the nonce was already 1 at block 26,000,000, so nothing has run since
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d34c51825d6ad8d1f086d00ea884da564da9897'
  is: '2000000000000000000'
  says: the wallet holds 2 ETH
  for:
  - evidence-3
  - what
- id: o1
  code: '0x001fb23b1ff6f61f2ca6e671af374a5c0aa93fef'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x001fb23b1ff6f61f2ca6e671af374a5c0aa93fef'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x20a5ea52ad96c1e54c31f946b88f9f319dd12379'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x20a5ea52ad96c1e54c31f946b88f9f319dd12379'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x4ec401f47103a41789ff6c2bd9708061171c61d9'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x4ec401f47103a41789ff6c2bd9708061171c61d9'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x722bf58fc77d55185842629d5c3539c2d51c4602'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x722bf58fc77d55185842629d5c3539c2d51c4602'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x9c5cc61e05ae55402f1903dbf03ee0d439f66cda'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0x9c5cc61e05ae55402f1903dbf03ee0d439f66cda'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xd5b3aad5af8f52019dd4dc19466ea6b608625ff7'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xd5b3aad5af8f52019dd4dc19466ea6b608625ff7'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xda0a0ac05e44f959544fd90e6b58dd1cd765d708'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xda0a0ac05e44f959544fd90e6b58dd1cd765d708'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute ecrecovers 3 of 7 stored owners (slot 1=3, slot 2 map), only SSTORE is the nonce, no ERC-1271 selector, 2 ETH held: fits PQ-12."
  claims: "7f5f36269edb7cf3268779d1b992700c0bcb4608463f45db9e16ed490484aea1"
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 2 ETH. No function changes the owners or the code, so forging three owner keys takes everything. Its nonce is 1 at block 26,000,000 and at the pinned block.

## Evidence

- [Its code](https://etherscan.io/address/0x1d34c51825d6ad8d1f086d00ea884da564da9897#code) recovers each signature with ECDSA, accepts only stored owners, needs three and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x1d34c51825d6ad8d1f086d00ea884da564da9897#code), only execute writes state, and only the nonce: nothing replaces an owner.
- [Its balance](https://etherscan.io/address/0x1d34c51825d6ad8d1f086d00ea884da564da9897) is 2 ETH, and none of the seven owners has real code.

## Reviewer notes

### Mechanism

Same code as contract-40f9f920 (code hash 0xde6740cf…). execute needs exactly threshold signatures (slot 1 = 3); each goes to ecrecover, the address must exceed the previous and be marked in the owner mapping (slot 2); execute then writes nonce+1 and calls the signed destination. The one caller comparison is the executor filter, which continues to the recovery. Unverified; read from the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: of eleven selectors only execute writes, and only the nonce.
- Ruled out: an ERC-1271 check of an owner: neither selector is in the code, so an owner upgrading its account in place stays forgeable.
- Ruled out: owners already moved: all seven accounts are empty with nonce 0, presumed live.
- Ruled out: the EIP-8151 effect: a migration notice covers it elsewhere; this card is the quantum exposure alone.
- Ruled out: copies: this card is this address alone; its owners, nonce and 2 ETH differ from the parent's.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
