---
id: contract-9ea821bc-custody-wallets-fixed-signers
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
  address: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 52444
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
- id: flow-out
  tx: "0x6867e2534466fa29210aa0e9e264b29c0be168e63ca055ba93f7abe7091a2f92"
  to: "0x9ea821bc211f902fe82505d67bc8b19c7bcf575c"
  ok: true
  says: "the wallet sent the custodian's payout account 63 ETH"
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
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - evidence-1
  - what
- id: callseg
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
  - what
- id: selgetowners
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - what
- id: no1271a
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  is: '29062200000000002048'
  says: the wallet holds 29.06 ETH
  for:
  - evidence-2
  - what
- id: owners
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: getOwners()(address[])
  is:
  - '0x136649688534d5e751b03c4a453bdccb707a4b74'
  - '0x4312813a10a4ffcdd4501aec67d8a51ddc89e076'
  - '0x4cccfdca68f7a0f24be4f1815ec80f9a46efd044'
  - '0x927d33b81379265383b11a7e008777fd966fffa5'
  - '0xa757a0d33759604618d642db1b076ad8d5423434'
  - '0xb36b34f909e37684d35a397bcfed30c3080ac744'
  - '0xe6cf233743d49e1f59da58b4ce6c59c93ab2b9c0'
  says: the wallet stores seven owners
  for:
  - action
  - justification
  - what
- id: o1
  code: '0x136649688534d5e751b03c4a453bdccb707a4b74'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - justification
- id: o2
  code: '0x4312813a10a4ffcdd4501aec67d8a51ddc89e076'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - justification
- id: o3
  code: '0x4cccfdca68f7a0f24be4f1815ec80f9a46efd044'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - justification
- id: o4
  code: '0x927d33b81379265383b11a7e008777fd966fffa5'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - justification
- id: o5
  code: '0xa757a0d33759604618d642db1b076ad8d5423434'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - justification
- id: o6
  code: '0xb36b34f909e37684d35a397bcfed30c3080ac744'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - justification
- id: o7
  code: '0xe6cf233743d49e1f59da58b4ce6c59c93ab2b9c0'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - justification
- id: nonce-now
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: nonce()(uint256)
  is: 6
  says: six signed calls have run by the block
  for:
  - what
- id: nonce-before
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: nonce()(uint256)
  is: 5
  at: 26000000
  says: five had run at block 26,000,000, so one ran after it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-9ea821bc-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c#code) recovers each signature with ECDSA, needs three owners and cannot change them.
- The wallet [holds 29.06 ETH](https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c) and none of its seven owner accounts has code today.
- [A transfer of 63 ETH](https://etherscan.io/tx/0x6867e2534466fa29210aa0e9e264b29c0be168e63ca055ba93f7abe7091a2f92) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1, 3 at the block), calls ecrecover with all remaining gas for each, requires each recovered address to rise and be in the owner mapping (slot 2), then writes nonce+1 (slot 0, the only storage write) and calls the signed destination with the signed value and data. No selector adds or replaces owners and neither ERC-1271 selector is present. Same code hash as the family's other wallets; the state here is this address's own: 7 owners, nonce 6, 29.06 ETH.

Whose money (#6123): the custodian's customers'. The wallet paid 63 ETH to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners: the eleven selectors are getters plus execute, whose only storage write is the nonce.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a direct path without signatures: the only caller comparison limits who submits, execute still needs the signatures.
- Ruled out: forged owner keys moving the ETH is the PQ-12 card of this address, not this notice.
- Ruled out: unused address: it holds ETH and its nonce rose from 5 to 6 after block 26,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
