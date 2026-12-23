---
id: contract-2266cba4-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2266cba407310da8e1e822a71805ebe9336e33fb'
  code: bytecode
  code_url: https://etherscan.io/address/0x2266cba407310da8e1e822a71805ebe9336e33fb#code
  proxy_of: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  copies: 2
  family: 9e871fc1bdee0d4c401b7bd68e08cb5f
  upgradeable: 'yes'
  admin: '0x91d2b251017868f3e62f6e4f7d402357df0a4de1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: no-1271
  bytecode: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  has: 612fac565b9092919261303c565b168481036108d557506108d3935061294c565b005b
  says: permit recovers the signer and sets the allowance only if it equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0x3baa58bc0827ca859e84439bb9962899ebe88588'
  has: 5b60243590611ec061246e565b81158015611ed8575b611ed290612252565b3361294c56
  says: approve sets the allowance with the caller as the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x2266cba407310da8e1e822a71805ebe9336e33fb'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x2266cba407310da8e1e822a71805ebe9336e33fb'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2266cba4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code behind a proxy, read from its bytes: permit recovers with ECDSA and must match
    the holder, beside approve for the caller; not paused, no supply at the block. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires the holder (recover); no ERC-1271 (no-1271); approve direct for the caller (approve-body); not paused, no supply (paused, supply)"
  claims: "b54a48ac26706a456d67ae91a5f88d8ac57504ea742be4bc7b9c8fdaa26b4954"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused and has no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3baa58bc0827ca859e84439bb9962899ebe88588#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3baa58bc0827ca859e84439bb9962899ebe88588#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x3baa58bc. permit (selector d505accf, entry 0x771) checks whenNotPaused (OpenZeppelin Pausable storage, revert EnforcedPause), requires the owner not frozen (mapping at slot 5, revert OWNER_FROZEN) and the deadline not passed (ERC2612ExpiredSignature), bumps the owner's nonce, builds the EIP-712 digest with the permit typehash, recovers through ECDSA.tryRecover (STATICCALL to precompile 1 with all gas, 0x3000), and at 0x8c0 compares the result with the owner, reverting ERC2612InvalidSigner otherwise, before _approve (0x294c). approve (095ea7b3, entry 0x1e98) applies the same pause guard and, for a nonzero amount, the same frozen check on the caller, then calls _approve with CALLER as owner. Both guards gate permit and approve alike, so pausing or freezing removes neither path alone. Under EIP-8151 the recovery returns no address for an owner with real code, so its permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: another signed function: the code calls precompile 1 once (0x3000), inside the tryRecover routine whose only caller is permit (0x8b3).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: an unused address: the proxy answers paused() at the block, but totalSupply() reads 0 there, so the card states the empty supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
