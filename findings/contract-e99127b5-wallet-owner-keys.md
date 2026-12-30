---
id: contract-e99127b5-wallet-owner-keys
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
  address: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 176631
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: getOwners()(address[])
  is:
  - '0x142aca3ce212d0748bd173140bb1ecfb5be5f488'
  - '0x4809878a723c530a64e94e2b125edce84bd384e0'
  - '0x6d14a0e6774e50f62ac1b52004c09b741c491f0e'
  - '0x84ee66e11c48f6a8a5640689bb6f2be76df0791d'
  - '0xb43797b54e8c468d09a60e81062552c4e201abdf'
  - '0xb511a0c3d5c0a92caf62e936c98d72036899e17f'
  - '0xf42e41f73d97f43965bf3b568d323192c5194d01'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-early
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: nonce()(uint256)
  is: 1
  at: 24000000
  says: 'the nonce was already 1 at block 24,000,000: idle since'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  is: '97880300000000000000'
  says: the wallet holds 97.88 ETH
  for:
  - what
- id: o1
  code: '0x142aca3ce212d0748bd173140bb1ecfb5be5f488'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: n1
  nonce: '0x142aca3ce212d0748bd173140bb1ecfb5be5f488'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x4809878a723c530a64e94e2b125edce84bd384e0'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: n2
  nonce: '0x4809878a723c530a64e94e2b125edce84bd384e0'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x6d14a0e6774e50f62ac1b52004c09b741c491f0e'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: n3
  nonce: '0x6d14a0e6774e50f62ac1b52004c09b741c491f0e'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x84ee66e11c48f6a8a5640689bb6f2be76df0791d'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: n4
  nonce: '0x84ee66e11c48f6a8a5640689bb6f2be76df0791d'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0xb43797b54e8c468d09a60e81062552c4e201abdf'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: n5
  nonce: '0xb43797b54e8c468d09a60e81062552c4e201abdf'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xb511a0c3d5c0a92caf62e936c98d72036899e17f'
  is: empty
  says: owner 6 has no code
  for:
  - notes
- id: n6
  nonce: '0xb511a0c3d5c0a92caf62e936c98d72036899e17f'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf42e41f73d97f43965bf3b568d323192c5194d01'
  is: empty
  says: owner 7 has no code
  for:
  - notes
- id: n7
  nonce: '0xf42e41f73d97f43965bf3b568d323192c5194d01'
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show execute recovers 3 ECDSA owner signatures against fixed stored owners, with nonce as the only storage write and no ERC-1271 path; fits PQ-12."
  claims: "52547e488dee1822711344e098183db39ec1a8ab7e00b0b07963cc0a1426af2f"
related: []
---

## What happens

This wallet pays or calls once three of its seven owners sign with ECDSA; it holds 97.88 ETH. No function changes owners or code, so forging three keys takes it all. One signed execute has run; idle by block 24,000,000. An owner whose account upgrades stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- Of its eleven [functions](https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#code), only execute writes state, and only the nonce.

## Reviewer notes

### Mechanism

Unverified; same runtime code as findings/contract-40f9f920-wallet-owner-keys.md (identical bytes at the block). execute takes exactly threshold ECDSA signatures, each recovered by precompile 0x01 and required to be an ascending stored owner; it then writes nonce+1 and calls the signed destination. No other path moves value.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a check of an owner's account (ERC-1271): neither selector is in the code.
- Ruled out: an owner change or upgrade: eleven selectors; the only storage write is the nonce.
- Ruled out: owners already on real code: all seven are empty with nonce 0 at the block.
- Ruled out: the EIP-8151 effect: a migration notice, not this card.
- Ruled out: other copies: 621 more run this code; this card is this address alone (97.88 ETH, one execute).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
