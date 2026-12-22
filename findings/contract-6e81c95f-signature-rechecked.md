---
id: contract-6e81c95f-signature-rechecked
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
  address: "0x6e81c95fc3790203559197b96d2ff3a202cb0d89"
  name:
  project:
  label:
  code: decompiled
  code_url: code/aef3b2b6204d901c755ab4b058b008a49c5caa1e674062aa9f878af7510f7531.sol
  proxy_of:
  copies: 2
  family: "0xaef3b2b6204d901c755ab4b058b008a49c5caa1e674062aa9f878af7510f7531"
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
  bytecode: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  has: 158015612da3573d6000803e3d6000fd5b5050505050505050565b60008060008084516041141515612dc75760009350612e79565b50505060208201516040830151606084015160001a601b60ff82161015612dec57601b015b8060ff16601b14158015612e0457508060ff16601c14155b15612e125760009350612e79565b60408051600080825260208083018085528a905260ff8516838501526060830187905260808301869052925160019360a0808501949193601f19840193928390039091019190865af1
  says: the runtime recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: user-close
  bytecode: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  has: 63e131e94c
  says: the user close entry point is present
  for:
  - what
  - evidence-1
- id: provider-close
  bytecode: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  has: 63644a72f8
  says: the provider close entry point is present
  for:
  - what
  - evidence-1
- id: settle
  bytecode: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  has: 631f933b3d
  says: the settlement entry point is present
  for:
  - what
  - evidence-1
- id: provider
  call: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  fn: provider()(address)
  is: '0x9d987397cC6741b99FF1399cc7634CE83eB716e6'
  says: the provider address
  for:
  - notes
  - evidence-2
- id: regulator
  call: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  fn: regulator()(address)
  is: '0x9d987397cC6741b99FF1399cc7634CE83eB716e6'
  says: the regulator address
  for:
  - notes
  - evidence-2
- id: provider-code
  code: '0x9d987397cc6741b99ff1399cc7634ce83eb716e6'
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
  - '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  is: '0'
  says: the contract holds 0 wei
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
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
  - '0x6e81c95fc3790203559197b96d2ff3a202cb0d89'
  at: 26670000
  is: '0'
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
  note: "tools/verify_card.py, another model, from --prepare: Provider close 0x644a72f8 (L362) is answered only by 0x1f933b3d (L174), which recovers the provider's ECDSA sig on the newer state; checks back provider, regulator, 0 wei, no owner"
  claims: "4ec25ef737e15824c8262bfc8e9ac217995406603dc4c654c5201ccb6d26946e"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake bullet now backed: eth-now reads 0 wei and the channels are stated as not enumerated; provider close 0x644a72f8 and answer 0x1f933b3d checks pass."
  claims: "10ba7f2907d462e773fc0cc0c2ed27e3295df0c84b1698d7a8fbb4f59aed8576"
related: []
---

## What happens

A provider can close a channel with an old co-signed state in its own call. The user's answer is a newer state, and it must carry the provider's signature too. If the provider takes real code, that answer fails and the old balances settle.

## Evidence

- [The provider close (0x644a72f8) and the user's answer (0x1f933b3d)](code/aef3b2b6204d901c755ab4b058b008a49c5caa1e674062aa9f878af7510f7531.sol) recover co-signed states with ecrecover; the user's answer needs the provider's signature.
- [The contract](https://etherscan.io/address/0x6e81c95fc3790203559197b96d2ff3a202cb0d89) holds 0 wei; its provider is 0x9d987397cC6741b99FF1399cc7634CE83eB716e6 and its regulator is 0x9d987397cC6741b99FF1399cc7634CE83eB716e6.

## Reviewer notes

### Mechanism

The provider close (0x644a72f8) is callable by the provider and records a state the user signed, starting the settle window. On an open channel, the user close (0xe131e94c) requires a state signed by the provider. The user's answer (0x1f933b3d), within the settle window, checks the provider's signature on a newer state. The user's newer state carries the provider's signature, which the provider's code gains by refusing; the user loses the balance it was owed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fix by an owner or upgrade: neither exists.
- The contract holds 0 wei at the block; the issue applies to channels opened through it.

- Stake (block 26,670,000): the contract holds 0 wei of ETH (eth-now). Its users' channels are not enumerated by these checks; naming them, and any channel in a token, needs a scan of its open events.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
