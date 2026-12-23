---
id: contract-cf5fb5e0-signature-rechecked
format: 2
title: Payment receivers lose unclaimed ETH if a channel sender moves to real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that moves to real code voids the payments it signed, and receivers cannot claim them."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c2774ff82bb7b9ff24a32ca30e2c4d766ad1f42806114bb7ef02c1d801917f4e.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Receivers should claim open channels now; new channels belong on a version that also accepts ERC-1271 signatures."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  has: 90911790526040519201829003909120979650505050505050565b60008060008084516041141515610c4c5760009350610cfe565b50505060208201516040830151606084015160001a601b60ff82161015610c7157601b015b8060ff16601b14158015610c8957508060ff16601c14155b15610c975760009350610cfe565b60408051600080825260208083018085528a905260ff8516838501526060830187905260808301869052925160019360a0808501949193601f19840193928390039091019190865af1
  says: the runtime recovers the payment signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: claim
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: claim(bytes32,uint256,bytes)
  says: the receiver claims with a payment signed by the sender
  for:
  - what
  - evidence-1
- id: can-claim
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: canClaim(bytes32,uint256,address,bytes)
  says: the claim check compares the recovered signer with the channel sender
  for:
  - what
  - evidence-1
  - justification
- id: start
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: startSettling(bytes32)
  says: the sender starts the settling period
  for:
  - what
  - notes
- id: settle
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: settle(bytes32)
  says: after the period the sender takes the deposit
  for:
  - what
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  is: '500000000000000'
  says: the contract holds 0.0005 ETH
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
  - action
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  at: 26670000
  is: '500000000000000'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
- id: stake-channel
  call: '0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158'
  data: '0x7a7ebd7b6cce6716daec1dd6d71caf8234b10e36a851350f6ef950833064a8ee5bff409c'
  at: 26670000
  is: '0x0000000000000000000000004fee624efea3e7a5de9557f29c73eff6645572740000000000000000000000000c87144e486bb855e95bdd5b5ce5ebb1dc87ffde0000000000000000000000000000000000000000000000000001c6bf52634000000000000000000000000000000000000000000000000000000000000000c4e00000000000000000000000000000000000000000000000000000000000000000'
  says: channels(id) gives sender, receiver, 0.0005 ETH and no settling
  for:
  - notes
- id: stake-sender-code
  code: '0x4fee624efea3e7a5de9557f29c73eff664557274'
  at: 26670000
  is: empty
  says: the sender has no code
  for:
  - notes
- id: stake-receiver-code
  code: '0x0c87144e486bb855e95bdd5b5ce5ebb1dc87ffde'
  at: 26670000
  is: empty
  says: the receiver has no code
  for:
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim 0x7964ea87 and canClaim 0xec8be5b9 recover the sender's signature (decompile lines 88, 289) after the sender's startSettling 0xe62eea47; no owner or upgrade; CRITICAL fits."
  claims: "461ce3af943f692b5e8c65ec35ab91d3e093592284f814c50f2810244b5189b4"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim/canClaim recover the channel sender (ecrecover, can-claim); Stake bullet decodes from stake-channel: 0x4fee624e to 0x0c87144e, 0.0005 ETH = eth-now, not settling; no codes."
  claims: "b5f80ccacfb9c92de681c2dc70aec3514d890ea06470dcf27457520d7c47a3b3"
related: []
---

## What happens

A payment channel sender signs payments to a receiver, who serves against them and claims with the latest one. If the sender then takes real code, the claim fails; after its settling period the sender takes the deposit. Only the sender's own code could vouch, which the receiver cannot make it do.

## Evidence

- [claim and canClaim](code/c2774ff82bb7b9ff24a32ca30e2c4d766ad1f42806114bb7ef02c1d801917f4e.sol) pay the receiver only when ecrecover returns the channel's sender.
- [The contract](https://etherscan.io/address/0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158) holds 0.0005 ETH and has no owner or upgrade.

## Reviewer notes

### Mechanism

claim (0x7964ea87) is callable by the receiver and requires canClaim (0xec8be5b9): the recovered signer of the payment must equal the channel sender. The sender starts settling (0xe62eea47) and, after the settling period, settle (0x987757dd) returns the deposit. A sender whose account has real code recovers to nothing, so payments the receiver served against stop paying; the sender gains by refusing to vouch, and the receiver cannot.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fix by an owner or upgrade: neither exists.

- Stake (block 26,670,000): the contract holds 0.0005 ETH (eth-now), all in one channel by sender 0x4fee624e to receiver 0x0c87144e, not settling (stake-channel); neither has code (stake-sender-code, stake-receiver-code).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
