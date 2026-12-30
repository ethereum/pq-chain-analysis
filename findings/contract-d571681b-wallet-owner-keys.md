---
id: contract-d571681b-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three keys moves its funds'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  code: bytecode
  code_url: https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 22219
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
- id: no1271b
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
- id: threshold
  call: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: getOwners()(address[])
  is:
  - '0x6a8be3b66b8adb8972bc1cf1a854bb3b5acaa46e'
  - '0xc7fe7a66743bdbf1d70a3f184ee7fe3ecea4806a'
  - '0xd42994285e42a37e2f6d9022ef551de59092f49a'
  - '0xd9c74efa5de0bdeacff378cde13048ca4d1c4c10'
  - '0xf0972f3a6598f1d36812399fdf6636b13a1dcda7'
  - '0xf6854d7d250157ca61ce43cda223c9f920441703'
  - '0xfb40e22e74ad6a549ddafb9b7362e5557fb89bda'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  is: '2422673200000000000000'
  says: the wallet holds 2,422.67 LINK
  for:
  - what
- id: nonce-now
  call: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: nonce()(uint256)
  is: 16
  says: sixteen signed executes have run
  for:
  - what
- id: nonce-26m
  call: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: nonce()(uint256)
  at: 26000000
  is: 12
  says: twelve had run at block 26,000,000
  for:
  - what
- id: o1
  code: '0x6a8be3b66b8adb8972bc1cf1a854bb3b5acaa46e'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x6a8be3b66b8adb8972bc1cf1a854bb3b5acaa46e'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0xc7fe7a66743bdbf1d70a3f184ee7fe3ecea4806a'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0xc7fe7a66743bdbf1d70a3f184ee7fe3ecea4806a'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0xd42994285e42a37e2f6d9022ef551de59092f49a'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0xd42994285e42a37e2f6d9022ef551de59092f49a'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0xd9c74efa5de0bdeacff378cde13048ca4d1c4c10'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0xd9c74efa5de0bdeacff378cde13048ca4d1c4c10'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0xf0972f3a6598f1d36812399fdf6636b13a1dcda7'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xf0972f3a6598f1d36812399fdf6636b13a1dcda7'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xf6854d7d250157ca61ce43cda223c9f920441703'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xf6854d7d250157ca61ce43cda223c9f920441703'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xfb40e22e74ad6a549ddafb9b7362e5557fb89bda'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xfb40e22e74ad6a549ddafb9b7362e5557fb89bda'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute needs 3 of 7 stored ECDSA owners, the only SSTORE is the nonce, no ERC-1271 selector, and 2,422 LINK held; nonce 12 to 16 matches."
  claims: "afd6b1412bf8f1e4c9d8baa3c4ff07a293af7c69752f6848a0534a5f1aab3e00"
related: []
---

## What happens

This wallet pays or calls anything once three of its seven owners sign with ECDSA. It holds 2,422 LINK and has run four more signed executes since block 26,000,000. No function changes the owners or the code, so forging three owner keys takes it all.

## Evidence

- [Its code](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- Of its [functions](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code), only execute writes state, and only the nonce; none replaces an owner.
- None of the seven owners has [real code](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0) or has sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, same code hash as the 40f9f920 wallet (0xde6740cf...). execute requires exactly threshold signatures (slot 1, 3 at the block); each goes to precompile 0x01, and the recovered address must exceed the previous one and be marked in the owner mapping (slot 2). The one caller comparison is the executor filter, which continues to the recovery. execute then writes nonce + 1 (slot 0, the only SSTORE) and calls the signed destination.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce (check sstore).
- Ruled out: a check of an owner's account through ERC-1271: neither selector is in the code.
- Ruled out: owners that already moved: all seven accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: this card is the quantum exposure alone; 621 other addresses run this code and each is its own card.
- Ruled out: differs from the parent: its owners, 2,422 LINK and no ETH are its own.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
