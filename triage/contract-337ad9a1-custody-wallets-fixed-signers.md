---
id: contract-337ad9a1-custody-wallets-fixed-signers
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
  address: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 57315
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
  tx: "0x4749b5f0867dd526d177073726bf6daf68587ead5cb16aad188b37c5bed82627"
  to: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  ok: true
  says: "the custodian's payout account sent the wallet 1,000 UNI"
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
- id: loop
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each recovered address must be marked in the owner mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1; no other write
  for:
  - action
  - what
- id: callseg
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: no1271a
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call path
  for:
  - justification
  - what
- id: no1271b
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy one
  for:
  - justification
  - what
- id: threshold
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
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
  says: the wallet has seven fixed owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce-now
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-before
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: none had run at block 25,000,000
  for:
  - what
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
  says: it holds 11,010 UNI
  for:
  - what
- id: o1
  code: '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xd6c69f5b323a0019150869e71026d4125279477b'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-337ad9a1-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code) recovers each signature with ECDSA and accepts only listed owners, three of seven.
- [The first owner](https://etherscan.io/address/0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b) and the six others have no code at the block.
- [A transfer of 1,000 UNI](https://etherscan.io/tx/0x4749b5f0867dd526d177073726bf6daf68587ead5cb16aad188b37c5bed82627) from the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

Same bytecode as the filed wallet 0x40f9f920 (same code hash). execute needs threshold signatures (slot 1), recovers each with ecrecover, requires the address be marked in the owner mapping (slot 2) and above the previous one, then writes nonce+1 and calls the signed destination. The only storage write is the nonce, so owners cannot change; no ERC-1271 selector.

Whose money (#6123): the custodian's customers'. The wallet took 1,000 UNI from it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners or upgrade: the code writes only the nonce (same code as the filed wallet).
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: a separate PQ-12 owner-key card for this address is not repeated here.

### Questions

- whose money the 11,010 UNI is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
