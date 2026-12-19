---
id: contract-81c07e6d-entry-by-own-signature-only
format: 2
title: NFT exchange makers whose accounts take real code can no longer place orders
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; that maker can then place no order.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81c07e6d8a469930b928f0e5bb1a4258a7c2dfd4'
  code: bytecode
  code_url: https://etherscan.io/address/0x81c07e6d8a469930b928f0e5bb1a4258a7c2dfd4#code
  proxy_of: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  copies: 1
  upgradeable: 'yes'
  admin: '0x638a2075452df67b50234d7252efe34673e9a2bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a way to approve orders on chain or through ERC-1271 before makers move their accounts to real code.
evidence_level: bytecode
checks:
- id: dexname
  call: '0x81c07e6d8a469930b928f0e5bb1a4258a7c2dfd4'
  fn: name()(string)
  is: DaoMax NFT DEX
  says: the proxy is initialized and names itself an NFT exchange
  for:
  - what
- id: implslot
  storage: '0x81c07e6d8a469930b928f0e5bb1a4258a7c2dfd4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000398a931f48f72af97997452c14be16d7e51d6d96'
  says: the proxy runs the code at 0x398a931f48f72af97997452c14be16d7e51d6d96
  for:
  - action
  - evidence-1
- id: recover
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: maker
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 61209c565b90506114c36020890189612f7b565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611527576040517f9952800b
  says: the recovered address must equal the order's first field, the maker, or the fill reverts
  for:
  - evidence-1
  - justification
  - what
- id: fillcaller
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 5b6002606d553360008080610e1f878787876113f7565b
  says: the fill function takes the reentrancy lock and runs the signature check for the caller
  for:
  - what
- id: cancel
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 5b3360005b828110156108fd5736848483818110610749576107496130fb565b6101a00291909101915061076290506020820182612f7b565b73ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff16146107c6576040517f9952800b
  says: cancelOrders requires the caller to be each order's maker, with no signature
  for:
  - what
- id: cancelset
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 5b6000818152609f602052604080822080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff16610100179055
  says: cancelOrders sets the order's cancelled flag
  for:
  - what
- id: no1271
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271old
  bytecode: '0x398a931f48f72af97997452c14be16d7e51d6d96'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
- id: adminowner
  call: '0x638a2075452df67b50234d7252efe34673e9a2bb'
  fn: owner()(address)
  is: '0x3DA01990C04b67cDe49FE1d848f10d74bAe6f744'
  says: the proxy's admin contract is owned by 0x3da0...f744
  for:
  - action
- id: adminnonce
  nonce: '0x3da01990c04b67cde49fe1d848f10d74bae6f744'
  is: 20
  says: the admin owner is an account that has sent 20 transactions, a live key that can upgrade
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-81c07e6d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: makers with real code can still trade as takers; only placing orders stops, so the title
    should say they can no longer place (list) orders (the card was edited after this answer)'
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DaoMax NFT DEX proxy (unverified): a fill needs the maker''s ECDSA signature recovered against the
    order''s maker field, with no ERC-1271 and no direct way to place an order; makers cancel by direct call. No
    stored signer key, so the issue is entry-by-own-signature-only, INFORMATIONAL PQ-21, not signer-upgrade-only
    HIGH. The refuter objected that a maker with real code can still trade as a taker; I reworded the title to ''can
    no longer place orders'' (What happens already said so) and resubmitted. No calls in 90 days, left as a question.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks pass: the fill recovers the order signer with ECDSA and requires the order's maker, there is no ERC-1271 call, and makers cancel by direct call. The title now says makers lose placing orders, not trading. No other card covers this address."
  claims: "51b7346f638e43c82ada9eb77354470a823ff1e57f6b0baeef8644a96764d19a"
related: []
---

## What happens

This NFT exchange fills an order only with the maker's ECDSA signature, and no function places an order directly. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation keeps working. Makers still cancel orders by a direct call.

## Evidence

- The [implementation code](https://etherscan.io/address/0x398a931f48f72af97997452c14be16d7e51d6d96#code) recovers the order's signer with ECDSA and reverts unless it equals the order's maker.
- The [implementation code](https://etherscan.io/address/0x398a931f48f72af97997452c14be16d7e51d6d96#code) has no ERC-1271 call.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x398a...6d96. The fill function (selector 0xd6340b0c, payable, an order tuple and a signature) takes the reentrancy lock, pushes CALLER and calls an internal check (0x13f7). That check rejects filled or cancelled orders (flags in mapping slot 0x9f), builds the EIP-712 digest (0x1901 prefix), recovers it with the OpenZeppelin ECDSA library (STATICCALL to precompile 1 with all gas), and reverts with 0x9952800b unless the result equals the order's first field, the maker; it then requires maker != caller and that the order's taker is zero or the caller. The fill marks the order filled and moves the assets. cancelOrders (0x68a5a5b0) loops over orders, requires CALLER == maker, and sets the cancelled flag without a signature; cancelAllOrders bumps the caller's nonce. No function places or approves an order on chain, and no ERC-1271 selector is in the code. The proxy admin is a ProxyAdmin whose owner is an account with 20 transactions, so an upgrade can add another path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored signer key replaceable only by upgrade (the old claim): the recovered address is compared with the order's maker from calldata, not with storage; no stored key exists.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation code.
- Ruled out: A direct path to place an order: only cancelOrders and cancelAllOrders act for the caller; neither fills or approves an order.
- Ruled out: Signature rechecked later: the signature is checked in the same call that fills the order, so no party has acted on it before.
- Ruled out: Fixed gas: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: Unused implementation: this address is the initialized proxy itself; name() answers DaoMax NFT DEX.

### Questions

- Activity: the dossier lists no calls to this proxy in the 90 days to the block; whether anyone still trades here is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
