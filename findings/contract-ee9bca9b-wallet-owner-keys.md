---
id: contract-ee9bca9b-wallet-owner-keys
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
  address: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  code: bytecode
  code_url: https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 866202
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()(address[])
  is:
  - '0x3881874c42e2b2ea2928b281a6474d279e107167'
  - '0x50f0832c4c3286057863432307f04605b33d45ce'
  - '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  - '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  - '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  - '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  - '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: o1
  code: '0x3881874c42e2b2ea2928b281a6474d279e107167'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: n1
  nonce: '0x3881874c42e2b2ea2928b281a6474d279e107167'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x50f0832c4c3286057863432307f04605b33d45ce'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: n2
  nonce: '0x50f0832c4c3286057863432307f04605b33d45ce'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: n3
  nonce: '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: n4
  nonce: '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: n5
  nonce: '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  is: empty
  says: owner 6 has no code
  for:
  - notes
- id: n6
  nonce: '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  is: empty
  says: owner 7 has no code
  for:
  - notes
- id: n7
  nonce: '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
- id: hash
  code: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  is: contract
  bytes: 5201
  says: this address holds 5,201 bytes of code, the same length as the parent wallet's
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  is: '480007420000000016384'
  says: the wallet holds about 480 ETH
  for:
  - what
- id: nonce
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  is: 3
  says: three signed executes have run
  for:
  - what
- id: nonce-old
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  at: 26000000
  is: 3
  says: 'the count was already three at block 26,000,000: no execute since'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show 3-of-7 ECDSA owners, nonce as the only SSTORE, no ERC-1271 and no owner-change function; PQ-12 fixed signer set fits."
  claims: "9c999731e6250ed00f3b0e0d920fadb52d15963fde8b5f17b7f0679eb710342b"
related: []
---

## What happens

This wallet makes any call once three of its seven owners sign with ECDSA; it holds about 480 ETH. No function changes the owners or the code. An owner that upgrades its own account stays forgeable: the wallet never asks it. It last ran a signed call before block 26,000,000.

## Evidence

- [Its code](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- [Its eleven functions](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code) write only the nonce; none changes an owner.

## Reviewer notes

### Mechanism

Unverified bytecode, same code hash as the filed wallet 0x40f9f920. execute(...) needs exactly threshold signatures (slot 1). Its one caller comparison is the executor filter, which continues to the recovery. Each signature goes to precompile 0x01; the recovered address must exceed the previous one and be marked in the owner mapping at slot 2. Then execute writes nonce+1 (the only SSTORE) and calls the signed destination with the signed value and data.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: execute writes only the nonce (sstore).
- Ruled out: an ERC-1271 check of an owner: neither selector is in the code (no1271a, no1271b).
- Ruled out: owners already moved: all seven are empty accounts with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a migration notice carries it; this card is the quantum exposure alone.
- Ruled out: other copies: this card is this address alone (nonce 3, about 480 ETH).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
