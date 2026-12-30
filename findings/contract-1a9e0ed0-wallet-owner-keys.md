---
id: contract-1a9e0ed0-wallet-owner-keys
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
  address: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 2526384
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
- id: no1271b
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
- id: threshold
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed at this address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()(address[])
  is:
  - '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  - '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  - '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  - '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  - '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  - '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  - '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-early
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  at: 25790000
  is: 1
  says: the count was already one before the last 90 days, so no execute ran in them
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  is: '1399999867683246800000'
  says: the wallet holds 1,400 ETH
  for:
  - what
- id: balance-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  at: 26000000
  is: '1399999867683246800000'
  says: the same 1,400 ETH sat in it at an earlier block
  for:
  - notes
- id: o1
  code: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: empty
  says: owner 1 has no real code
  for:
  - notes
- id: n1
  nonce: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: empty
  says: owner 2 has no real code
  for:
  - notes
- id: n2
  nonce: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: empty
  says: owner 3 has no real code
  for:
  - notes
- id: n3
  nonce: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: empty
  says: owner 4 has no real code
  for:
  - notes
- id: n4
  nonce: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: empty
  says: owner 5 has no real code
  for:
  - notes
- id: n5
  nonce: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: empty
  says: owner 6 has no real code
  for:
  - notes
- id: n6
  nonce: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  is: empty
  says: owner 7 has no real code
  for:
  - notes
- id: n7
  nonce: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show one SSTORE (nonce), ecrecover against a stored owner mapping, threshold 3 of 7, no ERC-1271, 1,400 ETH held; fits PQ-12."
  claims: "01beffc6987e67ae0872f57327eff0e9e3730343ec583d5694943f3a9ff87ce7"
related: []
---

## What happens

This wallet pays out or calls any contract once three of its seven owners sign with ECDSA; it holds 1,400 ETH. No function changes the owners or the code, so forging three owner keys takes everything. One signed execute has run, none in the 90 days before the block.

## Evidence

- [Its code](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code), only execute writes state, and only the nonce: nothing changes an owner or upgrades it.

## Reviewer notes

### Mechanism

Same code as the filed wallet 0x40f9f920 (identical code hash 0xde6740cf...), unverified, read from bytecode. execute takes exactly threshold signatures (slot 1), recovers each with precompile 0x01 and needs each address stored in the owner mapping (slot 2); the only SSTORE writes nonce+1, then it calls the signed destination. No owner-change, upgrade or ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce (same code as the parent card).
- Ruled out: a check of an owner's account through ERC-1271: neither selector is in the code, so an owner that upgrades its account in place stays forgeable.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block (presumed live).
- Ruled out: the EIP-8151 effect: carried by a separate migration notice; this card is the quantum exposure alone.
- Ruled out: this address differs from the parent in state: its seven owners are other keys, it holds 1,400 ETH, one execute ever, idle 90+ days; other copies are their own cards.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
