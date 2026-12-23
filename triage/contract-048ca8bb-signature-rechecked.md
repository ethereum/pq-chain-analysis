---
id: contract-048ca8bb-signature-rechecked
format: 2
title: Celer ledger peers moving to real code can void co-signed channel states
status: candidate
severity: CRITICAL
justification: "A peer that relied on a co-signed state loses what it was paid, and nobody can change the ledger."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545"
  name:
  project:
  label:
  code: decompiled
  code_url: code/a1f0cb11d9ddf3e5b635193d105cb86e479bd6b893f5216742df0820907e4669.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have peers snapshot or settle their channels' latest co-signed states before EIP-8151 activates."
evidence_level: bytecode
checks:
- id: library
  bytecode: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  has: 731559574710cfb8537f038db7c6669cd5d5530e7d
  says: the ledger delegatecalls a fixed LedgerOperation library
  for:
  - what
  - evidence-1
  - upgradeable
- id: library-code
  code: '0x1559574710cfb8537f038db7c6669cd5d5530e7d'
  is: contract
  says: the library is deployed code
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x1559574710cfb8537f038db7c6669cd5d5530e7d'
  has: 90945282518083039094018452605c909101909152815191012090565b600080600080845160411461538e57600093505050506114c0565b50505060208201516040830151606084015160001a601b8110156153b057601b015b8060ff16601b141580156153c857508060ff16601c14155b156153d957600093505050506114c0565b6040805160008152602080820180845289905260ff8416828401526060820186905260808201859052915160019260a0808401939192601f1981019281900390910190855afa
  says: the LedgerOperation library recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: intend
  selector: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: intendSettle(bytes)
  says: a peer starts a unilateral settlement with co-signed simplex states
  for:
  - what
  - evidence-1
- id: confirm
  selector: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: confirmSettle(bytes32)
  says: after the deadline the stored balances are paid
  for:
  - what
  - justification
- id: snapshot
  selector: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: snapshotStates(bytes)
  says: peers can record co-signed states on chain
  for:
  - action
  - notes
- id: wallet
  call: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: getCelerWallet()(address)
  is: '0xeD2A6467A5F485de9f0f989E66d9b88CB24060Ae'
  says: the wallet that holds this ledger's channel deposits
  for:
  - evidence-2
  - whose
- id: wallet-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeD2A6467A5F485de9f0f989E66d9b88CB24060Ae'
  is: '0'
  says: the channel wallet holds no ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: owner()(address)
  is: '0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
  says: the owner address
  for:
  - admin
- id: no-upgrade
  selector: '0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related: []
---

## What happens

A Celer ledger settles a dispute on the last simplex states both peers signed. A peer can put an old co-signed state on chain in its own call; the answer is a newer state, which needs that peer's signature too. If it takes real code, the answer fails and the old balances are paid.

## Evidence

- [intendSettle](code/a1f0cb11d9ddf3e5b635193d105cb86e479bd6b893f5216742df0820907e4669.sol) needs both peers' signatures for every non-empty state; confirmSettle pays after the deadline.
- [The channel wallet](https://etherscan.io/address/0xeD2A6467A5F485de9f0f989E66d9b88CB24060Ae) holds no ETH; the ledger's owner can only set balance limits and cannot upgrade it.

## Reviewer notes

### Mechanism

intendSettle delegates to the LedgerOperation library, where _checkCoSignatures recovers both peers' signatures for every non-null state; a null state can be started by one peer. confirmSettle pays the stored balances after the deadline. A peer whose account has real code can vouch for its own old state in its own call, but the counterparty's newer state carries that peer's signature, which its code gains by refusing; the old balances are paid. For this build, the unverified LedgerOperation library recovers signers with ecrecover.

### Checks

- Header facts: this address alone, at block 26,660,000; the LedgerOperation library is fixed in the code.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it can only set balance limits and transfer ownership; there is no upgrade function.
- The channel wallet 0xeD2A6467A5F485de9f0f989E66d9b88CB24060Ae holds no ETH at the block; the issue applies to channels opened through this ledger.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
