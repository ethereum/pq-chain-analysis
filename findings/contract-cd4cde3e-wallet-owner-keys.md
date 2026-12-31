---
id: contract-cd4cde3e-wallet-owner-keys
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
  address: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 904815
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - what
- id: executor
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - what
- id: lencheck
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: getOwners()(address[])
  is:
  - '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  - '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  - '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  - '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  - '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  - '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  - '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  is: 13
  says: thirteen signed executes have run
  for:
  - what
- id: nonce-early
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  is: 8
  at: 25800000
  says: eight had run at block 25,800,000, so five ran since
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  is: '501405000000000016384'
  says: the wallet holds 501.41 ETH
  for:
  - what
- id: o1
  code: '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute recovers 3 of 7 stored owners by ecrecover, nonce is the only storage write, no ERC-1271, no admin; PQ-12 fixed-signer wallet fits."
  claims: "849a1210270278820646ad1cf2c698e52969d6080a4acd6026b5f9456bc7c1b3"
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 501.41 ETH. No function changes the owners or the code, so forging three owner keys takes its ETH. Its nonce rose from 8 to 13 since block 25,800,000.

## Evidence

- [Its code](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner.
- None of its seven owners has real code or has sent a transaction, [see the wallet](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0).

## Reviewer notes

### Mechanism

Unverified, same runtime code as the card for 0x40f9f920 (code hash 0xde6740cf... read at this address). execute takes exactly threshold signatures (slot 1, 3 here), the only caller comparison is the executor filter which then proceeds to the recovery, each signature goes to precompile 0x01, the recovered address must exceed the previous one and be marked in the owner mapping (slot 2), then nonce+1 is stored and the signed destination is called with the signed value and data.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: the dispatcher routes eleven selectors, execute writes only the nonce (same code as the parent card).
- Ruled out: a check of an owner's account through ERC-1271: neither selector is in the code, so an owner that upgrades its account in place stays forgeable.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a migration notice on this address would be separate; this card is the quantum exposure alone.
- Ruled out: copies: 621 more addresses run this code; this card is this address alone (thirteen executes, 501.41 ETH, owners different from the parent's).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
