---
id: contract-412a579d-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three of their keys moves its LINK'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 412709
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-3
  - what
- id: fallback
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: callseg
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-3
- id: selisowner
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-3
- id: selthreshold
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-3
- id: no1271a
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: getOwners()(address[])
  is:
  - '0x39395224263e37663f0674075addbc732ca4b8f1'
  - '0x3cfab2fc78ad6cc5583f1bf94aa652d2da95a5cd'
  - '0x3f5757237370e3ad07465406c426b4bc5376a832'
  - '0x635d1a5c9f4562970e17b2c9ccf95df90f0ebe60'
  - '0x66785da59f415f6e2db28c044e49066858eeb23f'
  - '0x6f6c4d9376eea0bcad19b1055f7a0a5c41b6f940'
  - '0x8eee6cc720b466f8193b2c1d7ba3ea5a556f4906'
  says: the wallet stores seven owners
  for:
  - justification
  - what
- id: nonce
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  is: '45000001600000000000000'
  says: the wallet holds 45,000 LINK
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: o1
  code: '0x39395224263e37663f0674075addbc732ca4b8f1'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x3cfab2fc78ad6cc5583f1bf94aa652d2da95a5cd'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x3f5757237370e3ad07465406c426b4bc5376a832'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x635d1a5c9f4562970e17b2c9ccf95df90f0ebe60'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x66785da59f415f6e2db28c044e49066858eeb23f'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0x6f6c4d9376eea0bcad19b1055f7a0a5c41b6f940'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0x8eee6cc720b466f8193b2c1d7ba3ea5a556f4906'
  is: empty
  says: owner 7 has no code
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
  note: "tools/verify_card.py, another model, from --prepare: Brief checks show 3-of-7 ECDSA owner set, no owner-change or ERC-1271 path, only nonce written, and 45,000 LINK held; fits PQ-12."
  claims: "278e8405255f7bdff8479bdcd2860d78a3fea55ff3fb388fb297ae9719e929b6"
related: []
---

## What happens

This wallet makes any call or payment once three of its seven owners sign with ECDSA. It holds 45,000 LINK and no ETH. No function changes the owners. It never asks an owner's account.

## Evidence

- [Its code](https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#code) recovers each signature with ECDSA, accepts only stored owners and needs three.
- [Its LINK balance](https://etherscan.io/token/0x514910771af9ca656af840dff83e8264ef986ca?a=0x412a579d2a25ebf21cb2337dd20286644e1f66bc) is 45,000 LINK.
- [Its code](https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#code) has eleven functions; only execute writes state, the nonce.

## Reviewer notes

### Mechanism

Unverified code, same code hash as the filed card 0x40f9f920. execute requires exactly threshold signatures (3 here), recovers each with precompile 0x01, requires ascending addresses marked in the owner mapping, then writes nonce+1 and calls the signed target. The only caller comparison is the executor filter, which continues to the recovery. Never asks an owner's account.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: A different state from the parent: this wallet has other owners, holds 45,000 LINK and no ETH, nonce 1 (one execute).
- Ruled out: An owner change or upgrade: execute writes only the nonce; no ERC-1271 selector is in the code, so an owner that upgrades its account in place stays forgeable.
- Ruled out: Owners already moved: all seven owner accounts have no code at the block (checks o1 to o7).
- Ruled out: The EIP-8151 effect is a separate notice.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
