---
id: contract-f3e98cdb-signature-rechecked
format: 2
title: Channel users lose funds if the provider's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a provider can close with an old co-signed state, and the user's answer needs the provider's signature."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846"
  name:
  project:
  label:
  code: decompiled
  code_url: code/793640e72eb753138a98b48b882f3a8a8669190c33417a1c7b8e51023761e119.sol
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
action: "Users should close channels with the provider's latest signed state before EIP-8151 activates."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  has: 158015612d33573d6000803e3d6000fd5b5050505050505050565b60008060008084516041141515612d575760009350612e09565b50505060208201516040830151606084015160001a601b60ff82161015612d7c57601b015b8060ff16601b14158015612d9457508060ff16601c14155b15612da25760009350612e09565b60408051600080825260208083018085528a905260ff8516838501526060830187905260808301869052925160019360a0808501949193601f19840193928390039091019190865af1
  says: the runtime recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: user-close
  bytecode: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  has: 63e131e94c
  says: the user close entry point is present
  for:
  - what
  - evidence-1
- id: provider-close
  bytecode: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  has: 63644a72f8
  says: the provider close entry point is present
  for:
  - what
  - evidence-1
- id: settle
  bytecode: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  has: 631f933b3d
  says: the settlement entry point is present
  for:
  - what
  - evidence-1
- id: provider
  call: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  fn: provider()(address)
  is: '0xe5973ADe3a3900E5e279c082bD1eB748969b90Fe'
  says: the provider address
  for:
  - notes
  - evidence-2
- id: regulator
  call: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  fn: regulator()(address)
  is: '0x9d987397cC6741b99FF1399cc7634CE83eB716e6'
  says: the regulator address
  for:
  - notes
  - evidence-2
- id: provider-code
  code: '0xe5973ade3a3900e5e279c082bd1eb748969b90fe'
  is: empty
  says: the provider is an account
  for:
  - notes
- id: regulator-code
  code: '0x9d987397cc6741b99ff1399cc7634ce83eb716e6'
  is: empty
  says: the regulator is an account
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  is: '36'
  says: the contract holds 36 wei
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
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
  - '0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846'
  at: 26670000
  is: '36'
  says: the contract's ETH at block 26,670,000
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
  note: "tools/verify_card.py, another model, from --prepare: Provider close 0x644a72f8 is answered by 0x1f933b3d, whose both branches recover the provider's signature; no owner, upgrade or provider setter; CRITICAL fits users' loss."
  claims: "5d800dd2ee940a8ed71daa2514334bb7ddfc3659aaf88bd56ad86f4bf0e8d18a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The user's answer 0x1f933b3d matches ecrecover to provider(); Stake bullet states 36 wei (eth-now) and words unread channels as a limit of the checks."
  claims: "2faf01f87ed26d490f12e9fd8d56e96e1ca1038ff2c3dee0f5a6be7dda3bbd13"
related: []
---

## What happens

A provider can close a channel with an old co-signed state in its own call. The user's answer is a newer state, and it must carry the provider's signature too. If the provider takes real code, that answer fails and the old balances settle.

## Evidence

- [The provider close (0x644a72f8) and the user's answer (0x1f933b3d)](code/793640e72eb753138a98b48b882f3a8a8669190c33417a1c7b8e51023761e119.sol) recover co-signed states with ecrecover; the user's answer needs the provider's signature.
- [The contract](https://etherscan.io/address/0xf3e98cdb247fe6e636cf4e8fb20bd55ba9c2a846) holds 36 wei; its provider is 0xe5973ADe3a3900E5e279c082bD1eB748969b90Fe and its regulator is 0x9d987397cC6741b99FF1399cc7634CE83eB716e6.

## Reviewer notes

### Mechanism

The provider close (0x644a72f8) is callable by the provider and records a state the user signed, starting the settle window. On an open channel, the user close (0xe131e94c) requires a state signed by the provider. The user's answer (0x1f933b3d), within the settle window, checks the provider's signature on a newer state. The user's newer state carries the provider's signature, which the provider's code gains by refusing; the user loses the balance it was owed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fix by an owner or upgrade: neither exists.
- The contract holds 36 wei at the block; the issue applies to channels opened through it.

- Stake (block 26,670,000): the contract holds 36 wei of ETH (eth-now). Its users' channels are not enumerated by these checks; naming them, and any channel in a token, needs a scan of its open events.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
