---
id: contract-1a9e0ed0-custody-wallets-fixed-signers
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
  address: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 2526384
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
  tx: "0xa89733a22c7d85d004b1ed2062a7de5a993737cb2bf1f680895e3540e0f43328"
  to: "0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e"
  ok: true
  says: "the custodian's payout account sent the wallet 200 ETH"
  for: [evidence-3, what, justification, whose, notes]
- id: flow-out
  tx: "0xd172ae4c7ee502b2a5cfd2d87ad267abd9881ff191ae7ce5383b8afd08ef3389"
  to: "0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e"
  ok: true
  says: "the wallet sent the custodian's payout account 600 ETH"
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
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: lencheck
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - notes
- id: loop
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - what
- id: callseg
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: selgetowners
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - what
- id: selisowner
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - notes
- id: no1271a
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-2
  - what
- id: no1271b
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed at this address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()(address[])
  is:
  - '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  - '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  - '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  - '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  - '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  - '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  - '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  says: the wallet stores seven owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-early
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  at: 25790000
  is: 1
  says: the count was already one before the last 90 days, so no execute ran in them
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  is: '1399999867683246800000'
  says: the wallet holds 1,400 ETH
  for:
  - what
- id: balance-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  at: 26000000
  is: '1399999867683246800000'
  says: the same 1,400 ETH sat in it at an earlier block
  for:
  - notes
- id: o1
  code: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: empty
  says: owner 1 has no real code
  for:
  - notes
- id: n1
  nonce: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: empty
  says: owner 2 has no real code
  for:
  - notes
- id: n2
  nonce: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: empty
  says: owner 3 has no real code
  for:
  - notes
- id: n3
  nonce: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: empty
  says: owner 4 has no real code
  for:
  - notes
- id: n4
  nonce: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: empty
  says: owner 5 has no real code
  for:
  - notes
- id: n5
  nonce: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: empty
  says: owner 6 has no real code
  for:
  - notes
- id: n6
  nonce: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  is: empty
  says: owner 7 has no real code
  for:
  - notes
- id: n7
  nonce: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
- id: codehash
  code: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  is: contract
  bytes: 5201
  says: the address holds 5,201 bytes of code, the size of the filed wallet's code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-1a9e0ed0-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- [The same code](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code) never asks an owner's account through ERC-1271, and only the nonce is ever written.
- [A transfer of 600 ETH](https://etherscan.io/tx/0xd172ae4c7ee502b2a5cfd2d87ad267abd9881ff191ae7ce5383b8afd08ef3389) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute takes exactly threshold signatures (slot 1), recovers each with precompile 0x01 and requires each recovered address, increasing, to be marked in the owner mapping (slot 2). The only SSTORE writes nonce+1, then it calls the signed destination with the signed value. No owner change, upgrade or ERC-1271 path, so owners whose accounts hold real code stop recovering and, with five of seven gone, fewer than three signatures remain possible. Bytecode only; decompiler not used.

Whose money (#6123): the custodian's customers'. The wallet took 200 ETH from it and paid 600 ETH to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner-change or upgrade path: eleven selectors, execute writes only the nonce.
- Ruled out: a check of an owner's account through ERC-1271: neither selector is in the code.
- Ruled out: owners already with real code: all seven accounts are empty with nonce 0 at the block (presumed live).
- Ruled out: forging owner keys with a quantum computer: the separate PQ-12 card of this address covers it, not this notice.
- Ruled out: other copies (621 more addresses) are their own cards; this one has its own seven owners and 1,400 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
