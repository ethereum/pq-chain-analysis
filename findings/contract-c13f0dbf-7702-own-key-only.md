---
id: contract-c13f0dbf-7702-own-key-only
format: 2
title: Payment-gateway account's signed sweeps stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: "0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178"
  is: delegation
  target: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  says: the account's code is an EIP-7702 delegation to 0x06d1...f88f
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: impl
  code: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  is: contract
  bytes: 3011
  says: the delegate is a 3,011-byte contract
  for:
  - what
- id: name
  bytecode: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  has: 5061796d656e7447617465776179537765657044656c6567617465
  says: the delegate carries the name "PaymentGatewaySweepDelegate"
  for:
  - what
- id: nonce
  nonce: "0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178"
  is: 1
  says: the account has sent 1 transaction
  for:
  - whose
  - evidence-2
- id: typehash
  selector: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  fn: SWEEP_TYPEHASH()
  says: the delegate has a typed sweep message
  for:
  - what
- id: prec
  bytecode: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the 0x01 precompile with all gas
  for:
  - evidence-1
  - notes
- id: own
  bytecode: "0x06d1481f91c10952291c8afcf351f11e164df88f"
  has: 6001600160a01b0381163014155b156107e55760405163e357cb3f
  says: the sweep reverts (0xe357cb3f) unless the recovered address equals the account's own address
  for:
  - what
  - evidence-1
  - justification
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the sweep reverts 0xe357cb3f unless the recovered signer is the account's own address (check own); the account delegates to this delegate"
  claims: "4f8253995697bbd3e8c49aac48de324602cf455827e8c8cd0eb5b9091f1b6882"
related: []
---

## What happens

It runs unverified payment-gateway sweep logic through an EIP-7702 delegation, which keeps working. A sweep of its tokens needs a signature that recovers to the account itself. As real code its key would recover nothing, and the signed sweeps stop.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x06d1481f91c10952291c8afcf351f11e164df88f#code), named PaymentGatewaySweepDelegate, sweeps only on a signature whose recovered signer equals the account's own address.
- The [account](https://etherscan.io/address/0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178) delegates to this logic, has sent 1 transaction and holds nothing priced.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to unverified logic 0x06d1...f88f (3,011 bytes, name string PaymentGatewaySweepDelegate). Besides views (NAME, VERSION, domainSeparator, SWEEP_TYPEHASH, FULL_BALANCE, isNonceUsed) it has two unnamed entries, 0x540278f6 and 0x72181f87. The sweep path checks the deadline (SweepExpired), that the token is a contract and the recipient is neither zero nor the account, that the nonce is unused (kept in an ERC-7201 namespaced map), then recover the signer through the 0x01 precompile with all gas and require it to equal ADDRESS (pc 0x7c4, revert 0xe357cb3f) before transferring the token amount. Empty calldata is accepted; nothing else moves funds, and there is no stored key or owner. As a delegation the account keeps recovering under EIP-8151, and its holder can still send its own transactions; as real code the signed sweeps would fail.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x06d1481f91c10952291c8afcf351f11e164df88f)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc13f0dbf5aaf4410f2408451bb2566b7d5c74178: not verified
- Sourcify/Blockscout for 0x06d1481f91c10952291c8afcf351f11e164df88f: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the code holds no address constant, and the only comparison after the recovery is with ADDRESS.
- Ruled out: breaks-by-itself: the recovery forwards all gas.
- Accounts: XATU code diffs from block 26,438,999 to 26,590,000 show this one account delegating to 0x06d1...f88f at the block (the delegate is a post-snapshot row of #465).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
