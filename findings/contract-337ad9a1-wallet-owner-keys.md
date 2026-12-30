---
id: contract-337ad9a1-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three keys moves its tokens'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 57315
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: getOwners()(address[])
  is:
  - '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  - '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  - '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  - '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  - '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  - '0xd6c69f5b323a0019150869e71026d4125279477b'
  - '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  is: '11010000000000000000000'
  says: the wallet holds 11,010 UNI
  for:
  - evidence-3
  - what
- id: uni-symbol
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: that token is UNI
  for:
  - evidence-3
- id: o1
  code: '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xd6c69f5b323a0019150869e71026d4125279477b'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xd6c69f5b323a0019150869e71026d4125279477b'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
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
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks settle it: execute needs 3 of 7 stored ECDSA owners, only nonce is written, no 1271 selector, owners have no code, wallet holds 11,010 UNI."
  claims: "dd869c2460d31482562a3ba94c8e01953bacef493d54d7cc2957e393e027cd70"
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 11,010 UNI and no ETH. No function changes the owners or the code. An owner whose account takes real code stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner.
- [The wallet](https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4) holds 11,010 UNI; none of its seven owners has real code.

## Reviewer notes

### Mechanism

Unverified code, same hash as the parent card's wallet (0xde67...6a16). execute takes exactly threshold signatures (slot 1 = 3), allows only the caller or zero as executor, then recovers each signature with precompile 0x01; each recovered address must exceed the previous one and be marked in isOwner (slot 2). It then writes nonce + 1 (the only SSTORE) and calls the signed destination. No DELEGATECALL, no owner change, no ERC-1271 selector. Owners differ from the parent's.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce.
- Ruled out: a check of an owner's account (ERC-1271): neither selector is in the code.
- Ruled out: owners already moved: all seven accounts are empty with nonce 0, presumed live.
- Ruled out: use: nonce is 1 and the holdings are UNI only; whose money it is is not shown, so whose is empty.
- Ruled out: the EIP-8151 effect: a separate migration notice; this card is the quantum exposure alone.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
