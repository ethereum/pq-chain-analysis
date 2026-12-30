---
id: contract-50d2bd49-wallet-owner-keys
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
  address: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  code: bytecode
  code_url: https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 4562482
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: getOwners()(address[])
  is:
  - '0x1b47351748df9b549b505d9f4d50f7dacc448bed'
  - '0x33f3cf8462a2e6743787d25576af7f3934ac2ea6'
  - '0x359813876cf9b7f31445ee942419fb9113c8fb40'
  - '0x72f4c3ff49ed6ae438a58cce6c1f475210dbed3b'
  - '0x8685450ebce184d25d9a832d5de8a49449e27143'
  - '0x8c68f4806e8c468cf15d7ee41c46e4b6650825f9'
  - '0xb55ed78c097e43b3eef42376d0184d83887d2e8f'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - what
- id: nonce-old
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: nonce()(uint256)
  is: 2
  at: 25000000
  says: the count was already two at block 25,000,000, so nothing has run since
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  is: '2528306999999999770624'
  says: the wallet holds about 2,528.31 ETH
  for:
  - evidence-3
  - what
- id: o1
  code: '0x1b47351748df9b549b505d9f4d50f7dacc448bed'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x1b47351748df9b549b505d9f4d50f7dacc448bed'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x33f3cf8462a2e6743787d25576af7f3934ac2ea6'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x33f3cf8462a2e6743787d25576af7f3934ac2ea6'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x359813876cf9b7f31445ee942419fb9113c8fb40'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x359813876cf9b7f31445ee942419fb9113c8fb40'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x72f4c3ff49ed6ae438a58cce6c1f475210dbed3b'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x72f4c3ff49ed6ae438a58cce6c1f475210dbed3b'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x8685450ebce184d25d9a832d5de8a49449e27143'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0x8685450ebce184d25d9a832d5de8a49449e27143'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0x8c68f4806e8c468cf15d7ee41c46e4b6650825f9'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0x8c68f4806e8c468cf15d7ee41c46e4b6650825f9'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xb55ed78c097e43b3eef42376d0184d83887d2e8f'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xb55ed78c097e43b3eef42376d0184d83887d2e8f'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute recovers 3 of 7 stored ECDSA owners, the nonce is the only storage write, no ERC-1271, balance about 2,528 ETH; fits PQ-12 (wallet with fixed owner keys)."
  claims: "eb6ea8522fa6efbe672472b3b1a9de1bf3e2dccc544b79a0cf2888be2e8d1477"
related: []
---

## What happens

This wallet pays or calls anything once three of its seven owners sign with ECDSA; it holds about 2,528 ETH. No function changes the owners or the code, so forging three owner keys takes everything. It is idle: its nonce is 2 and was 2 at block 25,000,000.

## Evidence

- [Its code](https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad#code), only execute writes state, and only the nonce.
- [Its balance](https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad) is about 2,528 ETH; none of the seven owners has real code.

## Reviewer notes

### Mechanism

Same code as the filed card on 0x40f9f920 (identical code hash). execute(...) requires exactly threshold signatures (slot 1), recovers each with precompile 0x01, requires each recovered address to rise and be marked in the owner mapping (slot 2), then writes nonce+1 and calls the signed destination. The only caller comparison is the executor filter, which continues to the recovery. No owner-change function, no DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 check of an owner's account: neither selector is in the code (no1271a, no1271b).
- Ruled out: owners that already moved: all seven accounts have no code and nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a migration notice, not this card.
- Ruled out: copies: 621 other addresses run this code; this card is this address alone (nonce 2, about 2,528 ETH).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
