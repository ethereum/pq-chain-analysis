---
id: contract-27f97020-custody-wallets-fixed-signers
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
  address: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 58663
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
  tx: "0x83557b01f73aa85023babf1a0a066de3e4ecb0eb2d06f38cda65ceed08b18c5b"
  to: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  ok: true
  says: "the custodian's payout account sent the wallet 95 AAVE"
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
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: lencheck
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - notes
- id: sstore
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - what
- id: no1271a
  selector: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: getOwners()(address[])
  is:
  - '0x202a220534aab0c290efde01db47325656413352'
  - '0x2e1e80d6ddf778b44cd0023ff398542f2e74610a'
  - '0x3d11d29e635e81b84474a835967223794b269fc5'
  - '0x7267855067006a24b9626802b3ce043c0a6024eb'
  - '0x7ec465f1405bee9b8d183faaf3f05efc66edd4c4'
  - '0x9486a1bdffc9623eda761a1e151fc7777052dffc'
  - '0xa14b8c241a72912ee4c76ca51512f5e8719b501b'
  says: the wallet stores seven owners
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-old
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: none had run at block 25,000,000
  for:
  - what
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  is: '528000000000000000000'
  says: the wallet holds 528 AAVE
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: o1
  code: '0x202a220534aab0c290efde01db47325656413352'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o2
  code: '0x2e1e80d6ddf778b44cd0023ff398542f2e74610a'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o3
  code: '0x3d11d29e635e81b84474a835967223794b269fc5'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o4
  code: '0x7267855067006a24b9626802b3ce043c0a6024eb'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o5
  code: '0x7ec465f1405bee9b8d183faaf3f05efc66edd4c4'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o6
  code: '0x9486a1bdffc9623eda761a1e151fc7777052dffc'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o7
  code: '0xa14b8c241a72912ee4c76ca51512f5e8719b501b'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-27f97020-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [Its code](https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#code) recovers each signature with ECDSA, accepts only stored owners and needs three.
- [Seven owners](https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#readContract) have no real code today.
- [A transfer of 95 AAVE](https://etherscan.io/tx/0x83557b01f73aa85023babf1a0a066de3e4ecb0eb2d06f38cda65ceed08b18c5b) from the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

Same code as the filed wallet contract-40f9f920 (same code hash at this block). execute requires exactly threshold signatures, recovers each with precompile 0x01 and requires the address to exceed the previous and be a stored owner; it writes only nonce + 1 and calls the signed destination. This address's owners, token and state are its own: three of seven, 528 AAVE, no ETH, nonce 1. Forging owner keys is the PQ-12 card; this card is the loss of owners that take real code.

Whose money (#6123): the custodian's customers'. The wallet took 95 AAVE from it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: an owner change or upgrade: execute writes only the nonce.
- Ruled out: owners already with real code: all seven accounts are empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
