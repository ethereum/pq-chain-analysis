---
id: contract-2c3be446-wallet-owner-keys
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
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: executor
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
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
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x2c3be4462514aa0baac99086dbdb701b23882dee'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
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
  - what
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
  says: nor through the legacy ERC-1271 selector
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
- id: n1
  nonce: '0x19f079d8e8d28a05af69dc23d3c805669196bdee'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x1fc5da844752fbd1e5ba973c4e9b1820a9ab72c0'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x1fc5da844752fbd1e5ba973c4e9b1820a9ab72c0'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x484195997ec6c9041b76f2bae156af4698926658'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x484195997ec6c9041b76f2bae156af4698926658'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x509dfeec49fbfafe2625b99d4cc97ce7da13c1c6'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x509dfeec49fbfafe2625b99d4cc97ce7da13c1c6'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0xb10d7b598387b03f36f8dc74d30a425d6a17ac8b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xb10d7b598387b03f36f8dc74d30a425d6a17ac8b'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xcff45fd6ad778413aec8dd5391f15b96eaaa3fb7'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xcff45fd6ad778413aec8dd5391f15b96eaaa3fb7'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf85d61e26b472f00a93ab81522871282fe3ae7c9'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf85d61e26b472f00a93ab81522871282fe3ae7c9'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show 3-of-7 ecrecover owners, nonce as the only SSTORE, no ERC-1271, no owner-change path, 2.0029 ETH held; fits PQ-12 with a fixed signer set."
  claims: "3d565bcfea82a14a9901b4fb4baf237a80a701a8dccd2440e65a21c7c1cbf70e"
related: []
---

## What happens

This wallet pays or calls once three of its seven owners sign with ECDSA; it holds 2.0029 ETH. It ran two executes, none since block 25,000,000. No function changes owners or code, so forging three keys takes everything. An owner upgrading its own account stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- Of its eleven [functions](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#code), only execute writes state, and only the nonce.
- None of the seven [owners](https://etherscan.io/address/0x2c3be4462514aa0baac99086dbdb701b23882dee#readContract) has real code or has sent a transaction.

## Reviewer notes

### Mechanism

Unverified, same runtime code as the filed card (code hash 0xde6740cf...3f06a16 at both addresses). execute(...) requires exactly threshold signatures (slot 1, 3 here). Its one CALLER comparison requires the executor argument to be the caller or zero, then goes on to the signature loop, which calls precompile 0x01 for each signature; the recovered address must exceed the previous one and be marked in the owner mapping (slot 2). execute then writes nonce+1 (slot 0, the only SSTORE) and calls the signed destination with the signed value and data. No ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: ten of eleven selectors are getters; execute writes only the nonce.
- Ruled out: a check of an owner's account (ERC-1271 or code size): neither selector is present, so an owner upgrading its account in place stays forgeable.
- Ruled out: owners who already moved: all seven are empty accounts with nonce 0 at the block (keys only sign), presumed live.
- Ruled out: this address differs from the filed copy: other owners, nonce 2 (not 16), 2.0029 ETH, idle since at least block 25,000,000.
- Ruled out: the EIP-8151 effect: a separate migration notice carries it; this card is the quantum exposure alone.
- Ruled out: 622 addresses run this code; this card is this address alone.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
