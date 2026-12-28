---
id: contract-cd4cde3e-custody-wallets-fixed-signers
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
  address: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 904815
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
  tx: "0x39dad994b80e1bf50ca3e5ab6101f6a51e60156a3913095ff89632f7371509b0"
  to: "0xcd4cde3e4032230dc659a082724b0a88f4151fa0"
  ok: true
  says: "the custodian's payout account sent the wallet 120 ETH"
  for: [evidence-3, what, justification, whose, notes]
- id: flow-out
  tx: "0x0ad46774306116594a17b43cee4a226c9371b2057e665bb71762593a9191c79d"
  to: "0xcd4cde3e4032230dc659a082724b0a88f4151fa0"
  ok: true
  says: "the wallet sent the custodian's payout account 468 ETH"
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
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors; none sets or changes an owner
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA and must be a listed owner, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures, execute writes only the nonce
  for:
  - action
  - what
- id: threshold
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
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
  says: the wallet lists seven owners
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  is: 13
  says: the wallet's nonce is 13 at the block
  for:
  - what
- id: nonce-before
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  at: 26000000
  is: 10
  says: the nonce was 10 at block 26,000,000, so the wallet executed signed calls since
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  is: '501405000000000016384'
  says: the wallet holds about 501 ETH
  for:
  - what
- id: o1
  code: '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - what
- id: o2
  code: '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - what
- id: o3
  code: '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - what
- id: o4
  code: '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - what
- id: o5
  code: '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - what
- id: o6
  code: '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - what
- id: o7
  code: '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-cd4cde3e-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code) recovers each signature with ECDSA, accepts only listed owners and needs three.
- None of the seven [owner accounts](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#readContract) has code at the block.
- [A transfer of 468 ETH](https://etherscan.io/tx/0x0ad46774306116594a17b43cee4a226c9371b2057e665bb71762593a9191c79d) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute requires threshold signatures (slot 1, 3), recovers each with the ecrecover precompile and requires the recovered address to be above the previous one and marked in the owner mapping (slot 2), else reverts. It then writes nonce+1 and calls the signed destination. The dispatcher has eleven selectors, ten of them getters; none changes owners or threshold, and the code has no delegatecall. Same code as the card for 0x40f9f920 (same recovery and owner-check bytes); owners, threshold, nonce and balance here are this address's own.

Whose money (#6123): the custodian's customers'. The wallet took 120 ETH from it and paid 468 ETH to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: the code's only static call is the recovery.
- Ruled out: a way to replace owners or upgrade: only the nonce is written after the signatures; no delegatecall.
- Ruled out: unused address: nonce 10 to 13 since block 26,000,000 and about 501 ETH held.
- Ruled out: owners already with code: all seven accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
