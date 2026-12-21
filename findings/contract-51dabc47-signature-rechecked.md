---
id: contract-51dabc47-signature-rechecked
format: 2
title: Payment channel provider loses user-signed balances once users take real code
status: confirmed
severity: MEDIUM
justification: "A user that takes real code voids the balance it signed: the provider loses those earnings."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x51dabc47e4f17f24b4d3504471c901deb5c45226"
  name:
  project:
  label:
  code: decompiled
  code_url: code/9402c8123e06babd5e9b0470cbf02a5b83ffe5dfde17b420abbc9600fa9b06ff.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Settle each open channel with its user-signed balance before EIP-8151 goes live."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  has: 50955050505050915091565b6000806000806041855114151561350557600093505050506135c6565b6020850151925060408501519150606085015160001a9050601b8160ff16101561353057601b810190505b601b8160ff16141580156135485750601c8160ff1614155b1561355957600093505050506135c6565b60018682858560405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the runtime recovers the user-signed balance with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: user-sig
  bytecode: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  has: 7f696e76616c69642075736572207369676e617475726500000000000000000000
  says: the code holds the revert text "invalid user signature"
  for:
  - evidence-2
  - what
- id: dispute
  bytecode: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  has: 6357a4bfed
  says: the provider dispute entry point is present
  for:
  - what
  - evidence-1
- id: settlement
  bytecode: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  has: 63908c1c06
  says: the settlement entry point is present
  for:
  - what
  - evidence-1
- id: provider
  call: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  fn: provider()(address)
  is: '0x8ac6B028E9BcD83ff3a18900fee44c9d6B5F76cd'
  says: the provider address
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  is: '303000'
  says: the contract holds 303000 wei
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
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
  - '0x51dabc47e4f17f24b4d3504471c901deb5c45226'
  at: 26670000
  is: '303000'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Provider answer 0x57a4bfed (lines 182-184) recovers the user's signature after the user's unsigned close 0x5a95b4da; no owner or upgrade; MEDIUM fits a provider-earnings Litex build."
  claims: "dd7f34357bbf040d39c55b6aaf97315f5b36a51c8f6ca617895531d6e1f4878e"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake bullet now backed: eth-now reads 303,000 wei and the channels are stated as not enumerated; dispute 0x57a4bfed and settlement 0x908c1c06 ecrecover the user (checks pass)."
  claims: "33d4fd358a03fe65195ce52d747743a58b67e71db3e676111e0e11fe2e637cb4"
related: []
---

## What happens

Users pay the provider with off-chain signed balances, recovered with ECDSA. If a user takes real code, neither dispute nor settlement can apply the balance it signed. Neither amended rule helps: only the user's own code could vouch, which the provider cannot force; warming changes only the price.

## Evidence

- [The dispute and settlement](code/9402c8123e06babd5e9b0470cbf02a5b83ffe5dfde17b420abbc9600fa9b06ff.sol) apply a user-signed balance only when ecrecover returns the channel's user; the code holds the revert text "invalid user signature".
- [The contract](https://etherscan.io/address/0x51dabc47e4f17f24b4d3504471c901deb5c45226) holds 303000 wei; the provider is 0x8ac6B028E9BcD83ff3a18900fee44c9d6B5F76cd.

## Reviewer notes

### Mechanism

The provider dispute (0x57a4bfed) and settlement (0x908c1c06) recover the user's off-chain signed balance with ecrecover and compare it with the channel's user. A user whose account has real code recovers to nothing, so the provider cannot settle on the balance that user signed; the user's own unsigned close-time claim settles instead. The provider, who served against the signed balance, loses those earnings. The user's own deposit is not taken.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas.
- The provider is set and the contract holds the balance above.


- Stake (block 26,670,000): the contract holds 303,000 wei of ETH (eth-now). Its users' channels are not enumerated by these checks; naming them, and any channel in a token, needs a scan of its open events.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
