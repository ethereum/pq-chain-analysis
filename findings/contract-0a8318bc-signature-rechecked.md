---
id: contract-0a8318bc-signature-rechecked
format: 2
title: Ledger channel parties can void newer co-signed states by taking real code
status: confirmed
severity: CRITICAL
justification: "No update path: a party that disputes with an old state and takes real code voids the newer state that answers it."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2ff65505c5738b05c0cd42d2642db7ba89439c9bd19442ef788d589f7cfb1deb.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Open no channels here: none is open today, and nobody can change its signature check."
evidence_level: bytecode
checks:
- id: library
  bytecode: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  has: 73f580ae27e854554f7b95c63487770efeb267bf86
  says: the ledger delegatecalls a fixed ECTools library
  for:
  - what
  - evidence-1
  - upgradeable
- id: library-code
  code: '0xf580ae27e854554f7b95c63487770efeb267bf86'
  is: contract
  says: the library is deployed code
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xf580ae27e854554f7b95c63487770efeb267bf86'
  has: 8091039020945087516084141515610b3d5760009650610c09565b610b52610b4d89600260846104e9565b6103db565b90506020810151935060408101519250606081015160001a9150601b8260ff161015610b7f57601b820191505b601b8260ff161080610b945750601c8260ff16115b15610ba25760009650610c09565b604080516000808252602080830180855289905260ff8616838501526060830188905260808301879052925160019360a0808501949193601f19840193928390039091019190865af1
  says: the library recovers state signers with ecrecover
  for:
  - evidence-2
  - what
  - evidence-1
  - justification
- id: update
  selector: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: updateLCstate(bytes32,uint256[4],bytes32,string,string)
  says: a party can put a higher-sequence state signed by both parties on chain
  for:
  - what
  - evidence-1
  - justification
- id: consensus
  selector: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: consensusCloseChannel(bytes32,uint256,uint256,uint256,string,string)
  says: a cooperative close also needs both signatures
  for:
  - what
  - notes
- id: close
  selector: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: byzantineCloseChannel(bytes32)
  says: after the window the stored balances are paid
  for:
  - what
  - justification
- id: no-upgrade
  selector: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - evidence-2
  - upgradeable
- id: no-owner
  selector: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - evidence-2
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: no-channels
  call: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  fn: numChannels()(uint256)
  is: '0'
  says: no joined channel is open
  for:
  - what
  - action
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  is: '0'
  says: the ledger holds no ETH
  for:
  - what
  - notes
- id: create-today
  call: '0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba'
  data: '0xaa03dfaaec7caecfd52901bdbb4d272d954711da37cf0f10ca070f8808fd9d6c1b33c9e10000000000000000000000009add95b696bbbbcab9846eff99b8fa432cbb7ae10000000000000000000000000000000000000000000000000000000000000e10'
  from: '0xbe0eb53f46cd790cd13851d5eff43d12404d33e8'
  value: '1000000000000000000'
  is: '0x'
  says: anyone can still create a channel here, with 1 ETH in it
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateLCstate needs both parties by ecrecover in a fixed library; byzantineCloseChannel pays the stored state; no owner or upgrade. Anyone can create a channel today."
  claims: "714e1839893440b2a5b75583fc06bd0f72608c427d5af0f6a53dd77593aa52cd"
related: []
---

## What happens

A ledger channel settles a dispute on the last state both parties signed. A party can put an old one on chain in its own call; the answer, a newer state, needs that party's signature too. If it takes real code, the answer fails and the old balances are paid. No channel is open here today.

## Evidence

- [updateLCstate](code/2ff65505c5738b05c0cd42d2642db7ba89439c9bd19442ef788d589f7cfb1deb.sol) accepts a higher-sequence state only with both parties' signatures; byzantineCloseChannel pays the stored balances after the window.
- [The ECTools library](https://etherscan.io/address/0xf580ae27e854554f7b95c63487770efeb267bf86#code) recovers signers with ecrecover; the ledger has no owner or upgrade.

## Reviewer notes

### Mechanism

updateLCstate (0x659ee83e) requires a higher sequence and both parties' signatures, then opens a confirmTime window; only a still higher state signed by both replaces it. byzantineCloseChannel (0xce329570) pays the stored balances after the window. recoverSigner in the fixed ECTools library ends in ecrecover. A party whose account has real code can vouch for its own old state, but the counterparty's newer state carries that party's signature, which its code gains by refusing; the old balances are paid.

### Checks

- Header facts: this address alone, at block 26,660,000; the library is fixed in the code.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by an owner or upgrade: neither exists, and the only DELEGATECALL target is the fixed library.
- The contract holds no ETH and has no open channel at the block; an index of its logs shows none was ever created. It takes only ETH, and anyone can still create a channel (create-today).
- Who relies on it: the party who accepted payments on the newer state. Without migrating, the other party can't take them back, because the newer state answers an old one inside the window.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
- 2026-12-27: confirmed by another reader. Rated by its design, as the owner's census session ruled for unused contracts (#5330): value can still come in, so CRITICAL stands.
