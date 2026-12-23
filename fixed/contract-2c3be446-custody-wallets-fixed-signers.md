---
id: contract-2c3be446-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 3614
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: lencheck
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1, the only storage write in the code
  for:
  - evidence-2
  - what
- id: callseg
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
- id: selgetowners
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - action
  - evidence-2
  - what
- id: selisowner
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: threshold
  call: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: getOwners()(address[])
  is:
  - '0x19f079d8e8d28a05af69dc23d3c805669196bdee'
  - '0x1fc5da844752fbd1e5ba973c4e9b1820a9ab72c0'
  - '0x484195997ec6c9041b76f2bae156af4698926658'
  - '0x509dfeec49fbfafe2625b99d4cc97ce7da13c1c6'
  - '0xb10d7b598387b03f36f8dc74d30a425d6a17ac8b'
  - '0xcff45fd6ad778413aec8dd5391f15b96eaaa3fb7'
  - '0xf85d61e26b472f00a93ab81522871282fe3ae7c9'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce-now
  call: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - what
- id: nonce-early
  call: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: nonce()(uint256)
  is: 2
  at: 25000000
  says: 'the same two executes had run by block 25,000,000: no call since'
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  is: '2002900000000000000'
  says: the wallet holds 2.0029 ETH
  for:
  - what
- id: bal-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  is: '2002900000000000000'
  at: 25000000
  says: it held the same at block 25,000,000
  for:
  - what
- id: o1
  code: '0x19f079d8e8d28a05af69dc23d3c805669196bdee'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: o2
  code: '0x1fc5da844752fbd1e5ba973c4e9b1820a9ab72c0'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: o3
  code: '0x484195997ec6c9041b76f2bae156af4698926658'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: o4
  code: '0x509dfeec49fbfafe2625b99d4cc97ce7da13c1c6'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: o5
  code: '0xb10d7b598387b03f36f8dc74d30a425d6a17ac8b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: o6
  code: '0xcff45fd6ad778413aec8dd5391f15b96eaaa3fb7'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: o7
  code: '0xf85d61e26b472f00a93ab81522871282fe3ae7c9'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show 3-of-7 ECDSA owners, nonce as the only storage write, no ERC-1271, owners without code; fits PQ-17 (a wallet's owners, fixed) as an INFORMATIONAL notice."
  claims: "c93b14cb36f4af37b237624f594ae0c642363e643bdc56b9f3287fc834de547a"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seven owners lose; an owner sends execute (the executor field the owners sign is the caller or zero, per the same-runtime card contract-40f9f920) after calling the signing owners' wallets, which vouch for the threshold signatures execute recovers (checks loop, recover); the payout is a call to the signed destination with the signed value and data (check callseg)."
related: [contract-2c3be446-wallet-owner-keys]
---

## What happens

This wallet pays or calls once three of its seven owners sign with ECDSA; it holds 2.0029 ETH. It ran two executes and none since block 25,000,000. No function changes the owners, so if five move to real code the ETH is locked; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- Of its eleven [functions](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#code), only execute writes state, and only the nonce; none changes an owner.
- None of the seven [owners](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#readContract) has real code today.

## Reviewer notes

### Mechanism

Unverified code, same runtime hash as contract-40f9f920-custody-wallets-fixed-signers. execute requires exactly threshold signatures (slot 1, 3 here), recovers each with precompile 0x01, requires the address to exceed the previous one and be marked in the owner mapping (slot 2), writes nonce+1 and calls the signed destination. No selector adds or replaces an owner; no ERC-1271. An owner whose account takes real code is no longer recovered under EIP-8151, so five of seven doing so leaves fewer than three working owners.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners or upgrade: ten of eleven selectors are getters; execute writes only the nonce.
- Ruled out: an ERC-1271 path for owners with code: neither selector is present.
- Ruled out: owners already with code: all seven accounts are empty at the block.
- Ruled out: forgeable owner keys (PQ-12): a separate card, contract-2c3be446-wallet-owner-keys, carries it.
- Ruled out: other copies: 621 more addresses run this code; this card is this address alone, with its own owners, nonce 2 and 2.0029 ETH, idle since at least block 25,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
