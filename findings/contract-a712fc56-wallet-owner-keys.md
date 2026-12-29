---
id: contract-a712fc56-wallet-owner-keys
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
  address: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 974464
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
- id: no1271b
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
- id: samecode
  code: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  is: contract
  bytes: 5201
  says: this address runs 5,201 bytes of runtime code, the length of the reviewed wallet's code
  for:
  - notes
- id: threshold
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: getOwners()(address[])
  is:
  - '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  - '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  - '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  - '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  - '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  - '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  - '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - what
- id: nonce-before
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  at: 26385960
  is: 1
  says: one signed execute had run before block 26,385,961
  for:
  - what
- id: nonce-after
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  at: 26385961
  is: 2
  says: the second ran in block 26,385,961
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  is: '540000830599999913984'
  says: the wallet holds 540.00 ETH
  for:
  - what
- id: balance-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  at: 26385960
  is: '1690000830599999913984'
  says: it held 1,690.00 ETH before that execute
  for:
  - what
- id: exectx
  tx: '0x719e8198658cb1558a9f47f6ccea03e54b637339eee71d04ceddc3c0dd7c3a11'
  to: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  ok: true
  says: a signed execute on this wallet succeeded in block 26,385,961
  for:
  - action
  - evidence-3
  - what
- id: o1
  code: '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute needs 3 of 7 stored ECDSA owners (threshold 3), only the nonce is written, no owner-change or ERC-1271 selector; PQ-12 fits and no other card exists."
  claims: "6f2c08febeed6235e5284cd37253816f935f7e2ee7be0f7b2d0a7ca7b0570c70"
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 540 ETH. No function changes the owners or the code, so forging three owner keys takes everything. Its second execute, in block 26,385,961, took the balance down from 1,690 ETH.

## Evidence

- [Its code](https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [A payout](https://etherscan.io/tx/0x719e8198658cb1558a9f47f6ccea03e54b637339eee71d04ceddc3c0dd7c3a11) in block 26,385,961 was a signed execute; none of the seven owners has real code.

## Reviewer notes

### Mechanism

Unverified code, byte-identical in hash to the reviewed wallet 0x40f9f920 (same code hash 0xde6740cf…3f06a16, 5,201 bytes). execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires exactly threshold signatures (slot 1), recovers each through precompile 0x01, requires ascending addresses marked in isOwner (slot 2), writes nonce+1 (slot 0, the only SSTORE) and calls the signed destination. The only CALLER comparison is the executor filter, which continues to the recovery; the fallback only logs deposits. No owner-change selector, no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce (same code as the reviewed wallet).
- Ruled out: a check of an owner's account (ERC-1271 or code size): neither selector is in the code, so an owner upgrading its own account in place stays forgeable.
- Ruled out: owners that already moved: all seven accounts are empty with nonce 0 at the block (keys used only to sign), presumed live.
- Ruled out: the EIP-8151 effect: this card is the quantum exposure alone; the migration notice for such wallets is a separate finding.
- Ruled out: copies: 621 more addresses run this code; this card is this address alone (540 ETH, two executes, seven owners that differ from the reviewed wallet's).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
