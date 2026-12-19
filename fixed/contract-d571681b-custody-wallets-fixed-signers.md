---
id: contract-d571681b-custody-wallets-fixed-signers
format: 2
title: Wallet with seven fixed owners locks its LINK if five move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if five owners move their accounts to real code; three owners can first move the LINK
  out.
category: migration-notice
pattern: PQ-17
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
impact: funds-locked
action: Before five owners move their accounts to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - notes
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
- id: selgetowners
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - what
- id: selisowner
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - what
- id: selthreshold
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - what
- id: no1271a
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-2
  - what
- id: no1271b
  selector: '0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-2
  - what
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
- id: o2
  code: '0xc7fe7a66743bdbf1d70a3f184ee7fe3ecea4806a'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: o3
  code: '0xd42994285e42a37e2f6d9022ef551de59092f49a'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: o4
  code: '0xd9c74efa5de0bdeacff378cde13048ca4d1c4c10'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: o5
  code: '0xf0972f3a6598f1d36812399fdf6636b13a1dcda7'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: o6
  code: '0xf6854d7d250157ca61ce43cda223c9f920441703'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: o7
  code: '0xfb40e22e74ad6a549ddafb9b7362e5557fb89bda'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show 3-of-7 ECDSA owners compared to a stored mapping, only nonce SSTORE, no ERC-1271, so five owners taking code lock 2,422 LINK: a PQ-17 notice; the PQ-12 card is a different issue."
  claims: "a7a173b36b15409ec6e6e90b7cbb00202832cd3e756c82c821dc5754d0a5cd31"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: [contract-d571681b-wallet-owner-keys]
---

## What happens

This wallet moves funds only when three of its seven owners sign with ECDSA; no function replaces an owner. It holds 2,422 LINK and ran four signed executes since block 26,000,000. An owner whose account takes real code stops counting, so five doing so lock it.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- The code has no [ERC-1271 call](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code) and its only state write is the nonce, so owners cannot be replaced.
- None of the seven owners has [real code](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0) at the block.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1, 3 at the block); each goes to precompile 0x01 and the recovered address must exceed the previous one and be marked in the owner mapping (slot 2). The only SSTORE is nonce + 1 (slot 0), so owners and threshold are fixed. Same code hash as the 40f9f920 wallet; this card is the fixed-owner notice only: the forgeable-key exposure is the address's own PQ-12 card.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce (check sstore).
- Ruled out: an ERC-1271 check of an owner with code: neither selector is in the code.
- Ruled out: owners already moved: all seven accounts are empty at the block.
- Ruled out: differs from the 40f9f920 parent: its owners, LINK holding and no ETH are its own; the quantum-forgery exposure is its own PQ-12 card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
