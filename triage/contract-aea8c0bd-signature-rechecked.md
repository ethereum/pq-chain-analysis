---
id: contract-aea8c0bd-signature-rechecked
format: 2
title: Payment channel provider loses user-signed balances once users take real code
status: candidate
severity: MEDIUM
justification: "A user that takes real code voids the balance it signed: the provider loses those earnings."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xaea8c0bd934821af53e649bb0541e25024c27b2a"
  name:
  project:
  label:
  code: decompiled
  code_url: code/73dc51caa12a3aa642555c51cfb550eab948ad03aef1fe7fea22e34d86a4d51f.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 474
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
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 008060006020850151925060408501519150606085015160001a90507f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a082600190041115613e575760009350505050613eed565b601b8160ff1614158015613e6f5750601c8160ff1614155b15613e805760009350505050613eed565b60018682858560405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the runtime recovers the user-signed balance with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: user-sig
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 7f696e76616c69642075736572207369676e617475726500000000000000000000
  says: the code holds the revert text "invalid user signature"
  for:
  - evidence-2
  - what
- id: dispute
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 6357a4bfed
  says: the provider dispute entry point is present
  for:
  - what
  - evidence-1
- id: settlement
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 63908c1c06
  says: the settlement entry point is present
  for:
  - what
  - evidence-1
- id: provider
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: provider()(address)
  is: '0x3b12309c7544cD27BFc39c1367537c7a444eaF80'
  says: the provider address
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  is: '310000000000000000'
  says: the contract holds 310000000000000000 wei
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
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
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

Users pay the provider with off-chain signed balances, recovered with ECDSA. If a user takes real code, neither dispute nor settlement can apply the balance it signed. Neither amended rule helps: only the user's own code could vouch, which the provider cannot force; warming changes only the price.

## Evidence

- [The dispute and settlement](code/73dc51caa12a3aa642555c51cfb550eab948ad03aef1fe7fea22e34d86a4d51f.sol) apply a user-signed balance only when ecrecover returns the channel's user; the code holds the revert text "invalid user signature".
- [The contract](https://etherscan.io/address/0xaea8c0bd934821af53e649bb0541e25024c27b2a) holds 310000000000000000 wei; the provider is 0x3b12309c7544cD27BFc39c1367537c7a444eaF80.

## Reviewer notes

### Mechanism

The provider dispute (0x57a4bfed) and settlement (0x908c1c06) recover the user's off-chain signed balance with ecrecover and compare it with the channel's user, as in the carded build of this protocol. A user whose account has real code recovers to nothing, so the provider cannot settle on the balance that user signed; the user's own unsigned close-time claim settles instead. The provider, who served against the signed balance, loses those earnings. The user's own deposit is not taken.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas.
- The provider is set and the contract holds the balance above.


### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
