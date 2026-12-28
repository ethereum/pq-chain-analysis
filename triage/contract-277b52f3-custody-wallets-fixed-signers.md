---
id: contract-277b52f3-custody-wallets-fixed-signers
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
  address: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  code: bytecode
  code_url: https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 88426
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
  tx: "0xc98969452c6614c7c2600332ee7f680dad86d9c6df8e4cf0a192d99c01b40f62"
  to: "0x277b52f37b83c329b55c583a24dd96c693c5d119"
  ok: true
  says: "the custodian's payout account sent the wallet 10 ETH"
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
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each recovered address must be above the previous one and marked in the owner mapping, else revert
  for:
  - evidence-1
  - justification
  - what
- id: callseg
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: sstore
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - what
- id: no1271a
  selector: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: getOwners()(address[])
  is:
  - '0x82b80ad6e5f84aff868855d87a1f2f235ab2d69d'
  - '0x8f680cb7df30c5fd0d87725d44076b7b9225a523'
  - '0x999c74caa95fa2aa97aef335f9222c14adddeb68'
  - '0x9ec593d5c9e3f259394e7974b4898e44e64fc0b3'
  - '0xa7b4e6daa18c9d2ac7e2d173771c4f1cf5ef18da'
  - '0xa84fe5eb1400126e7c3faa417ce5ad7b5a43ebbf'
  - '0xca3f4edf259e4a7252c58a2c50f8f4e714da4fd7'
  says: the wallet has seven owners
  for:
  - evidence-1
  - what
- id: nonce-now
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - notes
  - what
- id: nonce-before
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: nonce()(uint256)
  at: 25790999
  is: 0
  says: none had run 90 days before the block
  for:
  - notes
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  is: '49001339637151000446'
  says: the wallet holds 49.00 ETH
  for:
  - what
- id: o1
  code: '0x82b80ad6e5f84aff868855d87a1f2f235ab2d69d'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x8f680cb7df30c5fd0d87725d44076b7b9225a523'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x999c74caa95fa2aa97aef335f9222c14adddeb68'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x9ec593d5c9e3f259394e7974b4898e44e64fc0b3'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xa7b4e6daa18c9d2ac7e2d173771c4f1cf5ef18da'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xa84fe5eb1400126e7c3faa417ce5ad7b5a43ebbf'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xca3f4edf259e4a7252c58a2c50f8f4e714da4fd7'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
- id: dispatch
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-277b52f3-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#code) recovers each signature with ECDSA and accepts only stored owners, three of seven.
- [All seven owner accounts](https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#readContract) have no code at the block.
- [A transfer of 10 ETH](https://etherscan.io/tx/0xc98969452c6614c7c2600332ee7f680dad86d9c6df8e4cf0a192d99c01b40f62) from the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

Same runtime code as findings/contract-40f9f920-custody-wallets-fixed-signers (equal code hash 0xde6740cf...a16, read here). execute takes exactly threshold signatures, recovers each with ecrecover, requires ascending addresses that are marked in the owner mapping (slot 2), then writes nonce+1 and calls the signed destination. Own state here: 3 of 7 owners, 49 ETH, nonce 1; the parent holds 20,205 ETH.

Whose money (#6123): the custodian's customers'. The wallet took 10 ETH from it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: ERC-1271 for owners with code: neither selector is in the code.
- Ruled out: a function that replaces owners or upgrades: execute writes only the nonce (slot 0).
- Ruled out: three forged owner keys (PQ-12) is a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
