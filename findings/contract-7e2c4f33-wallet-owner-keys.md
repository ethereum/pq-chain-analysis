---
id: contract-7e2c4f33-wallet-owner-keys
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
  address: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 270684
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: getOwners()(address[])
  is:
  - '0x30b0c63754bfc083b118b1e025b6aaf562e20438'
  - '0x43025be0c636be17c05258fa9a0228b22c61bc1e'
  - '0x847563a90b472cd8860bd097674a94874ae25618'
  - '0x97b04258a66b85d11ca4677147140c228174baa4'
  - '0xa28732aa11890480d6a8fd92579d6b32a9d03a3b'
  - '0xc13b2492a610b43a9daa08134976b1b52252f603'
  - '0xd65c89423741a7496ee503d5dbc4c234fb08ac5a'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: o1
  code: '0x30b0c63754bfc083b118b1e025b6aaf562e20438'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x30b0c63754bfc083b118b1e025b6aaf562e20438'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0x43025be0c636be17c05258fa9a0228b22c61bc1e'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x43025be0c636be17c05258fa9a0228b22c61bc1e'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0x847563a90b472cd8860bd097674a94874ae25618'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x847563a90b472cd8860bd097674a94874ae25618'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0x97b04258a66b85d11ca4677147140c228174baa4'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x97b04258a66b85d11ca4677147140c228174baa4'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0xa28732aa11890480d6a8fd92579d6b32a9d03a3b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xa28732aa11890480d6a8fd92579d6b32a9d03a3b'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xc13b2492a610b43a9daa08134976b1b52252f603'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xc13b2492a610b43a9daa08134976b1b52252f603'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xd65c89423741a7496ee503d5dbc4c234fb08ac5a'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xd65c89423741a7496ee503d5dbc4c234fb08ac5a'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - evidence-3
- id: nonce-now
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run by the pinned block
  for:
  - what
- id: nonce-then
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: nonce()(uint256)
  is: 1
  at: 26000000
  says: the count was already one at block 26,000,000, so no execute ran since
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  is: '149999765900000002048'
  says: the wallet holds about 150 ETH
  for:
  - what
- id: bal-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  is: '149999765900000002048'
  at: 26000000
  says: its balance was the same at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show a 3-of-7 ecrecover owner wallet, no ERC-1271, nonce the only SSTORE, ~150 ETH held; fits PQ-12 (wallet owner keys), no duplicate."
  claims: "e8b3c7730c60fe2b42b185e4a6739b522eaa67693d6308ab8d9fc4f66fcf9977"
related: []
---

## What happens

This wallet pays or calls once three of seven owners sign with ECDSA; it holds about 150 ETH. Nothing changes the owners, so forging three keys takes it all. An owner whose account takes real code stays forgeable: the wallet never asks it. It has run one execute, idle since block 26,000,000.

## Evidence

- [Its code](https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner.
- None of the seven [owners](https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#readContract) has real code or has sent a transaction.

## Reviewer notes

### Mechanism

Unverified, same code as the parent card's wallet (code hash 0xde6740cf...). execute requires exactly threshold signatures (3 here); its one caller comparison is the executor filter, which continues to the recovery. Each signature goes to precompile 0x01; the recovered address must exceed the previous one and be in the owner mapping (slot 2). execute then writes nonce+1 (slot 0, the only SSTORE) and calls the signed destination. Owners here differ from the parent's.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: the only SSTORE writes the nonce; no ERC-1271 selector in the code (checks no1271a, no1271b).
- Ruled out: owners who already moved: all seven are empty accounts with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a migration notice, not this card.
- Ruled out: copies: 621 more run this code; this card is this address alone (one execute, about 150 ETH, idle since block 26,000,000).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
