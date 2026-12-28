---
id: contract-a712fc56-custody-wallets-fixed-signers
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
  address: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 974464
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
  for: [evidence-2, what, justification, whose, notes]
- id: flow-out
  tx: "0x719e8198658cb1558a9f47f6ccea03e54b637339eee71d04ceddc3c0dd7c3a11"
  to: "0xa712fc560cdb8f7055308c7f160d7450892c11c9"
  ok: true
  says: "the wallet sent the custodian's payout account 1,150 ETH"
  for: [evidence-2, what, justification, whose, notes]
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
  tx: "0x7d851c81b2b05b0a2012e07df7ec5d7858d4d93e3e455549606698a8e8101134"
  to: "0xc2afa675de0e73cae3bfd95dd14d50fa6203cfc9"
  ok: true
  says: "an outside wallet, 0xc2afa675, paid 1,000 ETH into this one"
  for: [whose, what, justification, notes]
- id: deposit-2
  tx: "0xde99482d9e660b1b86cacfbdaba7a734d71214b1a48c5a89a4d5cb5e724bf6d3"
  to: "0xa712fc560cdb8f7055308c7f160d7450892c11c9"
  ok: true
  says: "another outside account, 0x6c55c336, paid 690 ETH into it"
  for: [whose, what, justification, notes]
- id: payout-account
  nonce: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  min: 11000
  says: "the payout account has sent more than 11,000 transactions"
  for: [whose, notes]
- id: dispatch
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: loop
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must be marked in the owner mapping, else revert
  for:
  - evidence-1
  - what
- id: callseg
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: threshold
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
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
  says: the wallet has seven owners
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  is: '540000830599999913984'
  says: the wallet holds 540 ETH
  for:
  - what
- id: nonce
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  is: 2
  says: its nonce is 2
  for:
  - what
- id: nonce-old
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  is: 1
  at: 26000000
  says: the nonce was 1 at block 26,000,000
  for:
  - what
- id: no1271
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: selnonce
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selthreshold
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selisowner
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isOwner(address)
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selgetowners
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: getOwners()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: seldomain
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: domainSeparator()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selname
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: NAME_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selversion
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: VERSION_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: seltxtype
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: TXTYPE_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selsalt
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: SALT()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: o1
  code: '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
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
related: [contract-a712fc56-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code) recovers each owner signature with ecrecover and checks it against its stored owners.
- [A transfer of 1,150 ETH](https://etherscan.io/tx/0x719e8198658cb1558a9f47f6ccea03e54b637339eee71d04ceddc3c0dd7c3a11) to the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

execute (selector 0xa0ab9653) loops threshold times, calls ecrecover and requires each recovered address to be a stored owner, then calls the signed destination with the signed value. No ERC-1271 selector is present, so a signer with real code is never asked. The eleven selectors are execute, getters and constants; none changes the owners. Seven owners with threshold three: once five owners hold real code, only two can still sign and the ETH is stuck. The quantum-exposure side of this address is its PQ-12 card.

Whose money (#6123): the custodian's customers'. The wallet paid 1,150 ETH to it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. Its ETH came from two outside accounts, 0xc2afa675 (1,000) and 0x6c55c336 (690), that never dealt with the payout account. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a function replacing owners: the eleven dispatched selectors are execute, getters and constants.
- Ruled out: an ERC-1271 path: both selectors are absent.
- Ruled out: the other copies of this code: each is its own card; this wallet's owners, balance and nonce were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
