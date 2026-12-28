---
id: contract-ee9bca9b-custody-wallets-fixed-signers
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
  address: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  code: bytecode
  code_url: https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 866202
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
  tx: "0x633135461e79617053c709433bb312431a4b5d83c8386658246862d6dbe04139"
  to: "0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f"
  ok: true
  says: "the wallet sent the custodian's payout account 100 ETH"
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
- id: deposit-1
  tx: "0xef567c3d26c12908bd7abe696b754c16fefe53f1b61a344426e1b2f942a8ec4c"
  to: "0x039e4b541bc94d3748a2863a67c629f736fb25ef"
  ok: true
  says: "0x039e4b54 paid 650 ETH into the wallet"
  for: [whose, what, justification, notes]
- id: depositor-in
  tx: "0xce927bb709baafe2522e3cc6f3496bf5c03cd975c2c8229472b1a16279de368e"
  to: "0x039e4b541bc94d3748a2863a67c629f736fb25ef"
  ok: true
  says: "that depositor had paid the payout account 2,500 ETH"
  for: [whose, what, justification, notes]
- id: depositor-back
  tx: "0xfda1421724de7c1a9d17e08a84bae7a483b61fc79987d0196b345d3f7420606e"
  to: "0x039e4b541bc94d3748a2863a67c629f736fb25ef"
  ok: true
  says: "and had been paid 3,500 ETH by it"
  for: [whose, what, justification, notes]
- id: flow-out-2
  tx: "0xb32580cbba3d660e230d064238453f94e51427f4782dce958148ff4b4935b9ad"
  to: "0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f"
  ok: true
  says: "the wallet also sent the payout account 70 ETH"
  for: [whose, what, justification, notes]
- id: payout-account
  nonce: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  min: 11000
  says: "the payout account has sent more than 11,000 transactions"
  for: [whose, notes]
- id: dispatch
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors, none of which adds, removes or replaces an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping,
    else revert
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: execute writes only nonce + 1 to slot 0
  for:
  - what
- id: selgetowners
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()
  says: the owner list getter exists
  for:
  - notes
- id: selisowner
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isOwner(address)
  says: the owner lookup exists
  for:
  - notes
- id: no1271a
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()(address[])
  is:
  - '0x3881874c42e2b2ea2928b281a6474d279e107167'
  - '0x50f0832c4c3286057863432307f04605b33d45ce'
  - '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  - '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  - '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  - '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  - '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  says: the wallet has seven owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  is: '480007420000000016384'
  says: the wallet holds about 480 ETH
  for:
  - what
- id: nonce-a
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  at: 25800000
  is: 2
  says: two signed calls had run by block 25,800,000
  for:
  - evidence-2
- id: nonce-b
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  at: 25900000
  is: 3
  says: a third ran before block 25,900,000
  for:
  - evidence-2
- id: nonce-c
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  is: 3
  says: no further call ran up to the block
  for:
  - evidence-2
- id: o1
  code: '0x3881874c42e2b2ea2928b281a6474d279e107167'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x50f0832c4c3286057863432307f04605b33d45ce'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  is: empty
  says: owner 7 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-ee9bca9b-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code) recovers each signature with ECDSA, accepts only listed owners, needs three of seven and has no way to change them.
- [The wallet](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f) is in use: its signed-call counter went from 2 to 3 between blocks 25,800,000 and 25,900,000 and has not moved since.
- [A transfer of 100 ETH](https://etherscan.io/tx/0x633135461e79617053c709433bb312431a4b5d83c8386658246862d6dbe04139) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute needs exactly threshold (slot 1) signatures. For each it calls ecrecover with all remaining gas, requires the recovered address to be above the previous one and marked in the owner mapping (slot 2), else reverts. The only storage write in the code is nonce + 1. The dispatcher has eleven selectors, none of which writes owners or threshold; no delegatecall. Same code hash as the parent card's wallet (0xde6740cf...), but its own state: 3-of-7 owners, 480 ETH.

Whose money (#6123): the custodian's customers'. The wallet paid 100 ETH to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. Its ETH came from 0x039e4b54, a depositor that the payout account has paid back before. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: only a nonce write exists; not a proxy.
- Ruled out: unused address: its nonce rose after block 25,800,000 and it holds 480 ETH.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: forging three owner keys with a quantum computer is the PQ-12 wallet-owner-keys card of this address, not repeated here.
- Ruled out: the parent card's wallet is a different deployment (other owners, balance).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
