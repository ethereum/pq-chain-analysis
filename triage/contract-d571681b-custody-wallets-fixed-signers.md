---
id: contract-d571681b-custody-wallets-fixed-signers
format: 2
title: "Customers' money locks if five of a custodian's seven keys take real code"
status: candidate
severity: CRITICAL
justification: "If five of seven keys take real code, customers' money locks for good: nothing replaces a key or upgrades the wallet."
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
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Before the keys' accounts take real code, move the money to a wallet whose signers can be replaced."
evidence_level: bytecode
checks:
- id: customers
  ref: https://github.com/ethereum/pq-chain-analysis/blob/9f5c8c4c88d4911a9d3d1bef83825e594ed87901/custody-wallets/README.md
  says: "the wallet's money comes from or goes to an account that takes many customers' deposits and pays them back"
  for: [evidence-3, what, justification, whose, notes]
- id: flow-in
  tx: "0x99c66b391ad89b16380bd6b7940b068e37238006fdd77d48134b2040a9d786d5"
  to: "0x514910771af9ca656af840dff83e8264ecf986ca"
  ok: true
  says: "the custodian's payout account sent the wallet 529 LINK"
  for: [evidence-3, what, justification, whose, notes]
- id: flow-out
  tx: "0x7fccf4b2c2bbc502fd8df2be3320926375a042526f0b59ca24ee387d63560de8"
  to: "0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0"
  ok: true
  says: "the wallet sent the custodian's payout account 2,561 LINK"
  for: [evidence-3, what, justification, whose, notes]
- id: customer-in
  tx: "0x8f0693f1cb46ae256e78203c76074053213d63ccfac1b4c2e98769304318a272"
  to: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  ok: true
  says: "a customer, 0xa79252dd, paid 255 ETH in to the payout account"
  for: [whose, what, justification, notes]
- id: customer-back
  tx: "0xd6d7d1806eaa5fe21ae1d1738377b63ed8bfcc92a247d54f7ab755b59b81f75c"
  to: "0xa79252dd18f218fb0ca9c646e2504da0e405d017"
  ok: true
  says: "the payout account later paid that customer 262 ETH"
  for: [whose, what, justification, notes]
- id: customer-in-2
  tx: "0xa5fc40f2e9271e4b5b04c8207a80d636d034939dce137757c698428ad4b80351"
  to: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  ok: true
  says: "a second customer, 0x5d6196a8, paid 92 ETH in"
  for: [whose, what, justification, notes]
- id: customer-back-2
  tx: "0xd0bd6a019fac8a6a07ef6fc25ff1008ed045987f190368bef5078678c891548c"
  to: "0x5d6196a8df072082e3fdb0de80e4f2aab3e7023b"
  ok: true
  says: "and was later paid 100 ETH"
  for: [whose, what, justification, notes]
- id: payout-account
  nonce: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  min: 11000
  says: "the payout account has sent more than 11,000 transactions"
  for: [whose, notes]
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
  - notes
- id: o2
  code: '0xc7fe7a66743bdbf1d70a3f184ee7fe3ecea4806a'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xd42994285e42a37e2f6d9022ef551de59092f49a'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: o4
  code: '0xd9c74efa5de0bdeacff378cde13048ca4d1c4c10'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: o5
  code: '0xf0972f3a6598f1d36812399fdf6636b13a1dcda7'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: o6
  code: '0xf6854d7d250157ca61ce43cda223c9f920441703'
  is: empty
  says: owner 6 has no code
  for:
  - notes
- id: o7
  code: '0xfb40e22e74ad6a549ddafb9b7362e5557fb89bda'
  is: empty
  says: owner 7 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-d571681b-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- The code has no [ERC-1271 call](https://etherscan.io/address/0xd571681b53887b5f1eb48f074a9e3eeda03e3ca0#code) and its only state write is the nonce, so owners cannot be replaced.
- [A transfer of 2,561 LINK](https://etherscan.io/tx/0x7fccf4b2c2bbc502fd8df2be3320926375a042526f0b59ca24ee387d63560de8) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1, 3 at the block); each goes to precompile 0x01 and the recovered address must exceed the previous one and be marked in the owner mapping (slot 2). The only SSTORE is nonce + 1 (slot 0), so owners and threshold are fixed. Same code hash as the 40f9f920 wallet; this card is the fixed-owner notice only: the forgeable-key exposure is the address's own PQ-12 card.

Whose money (#6123): the custodian's customers'. The wallet took 529 LINK from it and paid 2,561 LINK to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute writes only the nonce (check sstore).
- Ruled out: an ERC-1271 check of an owner with code: neither selector is in the code.
- Ruled out: owners already moved: all seven accounts are empty at the block.
- Ruled out: differs from the 40f9f920 parent: its owners, LINK holding and no ETH are its own; the quantum-forgery exposure is its own PQ-12 card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
