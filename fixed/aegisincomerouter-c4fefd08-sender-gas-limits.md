---
id: aegisincomerouter-c4fefd08-sender-gas-limits
format: 2
title: Aegis income swaps sent with pre-EIP-8151 gas limits can run out of gas
status: candidate
severity: LOW
justification: A real swap runs out of gas under EIP-8151 at its sender's limit; the sender sets that limit, so
  it is LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  name: AegisIncomeRouter
  code: verified
  code_url: https://etherscan.io/address/0xc4fefd0851a37282a2d430186194939a4e7c2dec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4fe78ef65bd8edded480efab030ba680646503c8'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Re-estimate the gas limit of routeIncome calls under EIP-8151; a real swap that used 299,353 of 332,488
  gas ran out.
evidence_level: executed
checks:
- id: tx
  tx: '0xc22f31b3edd520191c45725613dad06fa658cc536681a885860c66f9cdb8ea27'
  to: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  ok: true
  says: 'a routeIncome UNISWAP swap from 0x32bd6160 in block 26,377,646: limit 332,488, used 299,353, succeeded'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rtoday
  replay: '0xc22f31b3edd520191c45725613dad06fa658cc536681a885860c66f9cdb8ea27'
  run: today
  ok: true
  says: the replay reproduces the transaction as it ran
  for:
  - evidence-1
  - justification
  - what
- id: r8151
  replay: '0xc22f31b3edd520191c45725613dad06fa658cc536681a885860c66f9cdb8ea27'
  run: eip8151
  ok: false
  says: under EIP-8151 the same transaction runs out of gas at its limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendercode
  code: '0x32bd61608702aa0dcc7c205404b05cea2221b3ce'
  is: empty
  says: the swap's sender is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: role
  call: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfc061c348c2ad96fe80628eef517860b8b48657612957e9216a4768a79be561e'
  - '0x32bd61608702aa0dcc7c205404b05cea2221b3ce'
  is: true
  says: the sender holds INCOME_ROUTER_ROLE at the block
  for:
  - whose
- id: ownbal
  source: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  file: contracts/AegisIncomeRouter.sol
  line: 26
  has: Spends from its own token balance
  says: the router spends protocol income it is funded with, not users' deposits
  for:
  - whose
- id: route
  source: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  file: contracts/AegisIncomeRouter.sol
  lines:
  - 245
  - 249
  has: _verifyDexOrder(order, signature);
  says: routeIncome verifies a signed order for the DEX routes, for INCOME_ROUTER_ROLE when not paused
  for:
  - evidence-2
  - what
- id: verify
  source: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  file: contracts/AegisIncomeRouter.sol
  lines:
  - 484
  - 485
  has: if (signer != trustedSigner) revert OrderLib.InvalidSignature();
  says: the recovered signer must be trustedSigner
  for:
  - evidence-2
  - what
- id: ecr
  source: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  has: 82805260015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  fn: trustedSigner()(address)
  is: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  says: the trusted signer at the block
  for:
  - what
- id: paused
  call: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - notes
- id: dex
  call: '0xc4fefd0851a37282a2d430186194939a4e7c2dec'
  fn: approvedDexRouters(address)(bool)
  args:
  - '0x66a9893cc07d91d95644aedd05d03f95e1dba8af'
  is: true
  says: the Uniswap router the swap used is approved at the block
  for:
  - notes
- id: signercode
  code: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  is: empty
  says: the trusted signer has no code at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4fefd08, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: AegisIncomeRouter swaps protocol income on an order its trustedSigner signs; routeIncome recovers
    it with OpenZeppelin ECDSA (all remaining gas, no fixed amount). Real swap 0xc22f31b3 runs out of gas at its
    332,488 limit in the eip8151 replay, and fails earlier at the signature check only when the signer gets code,
    so the plain failure is gas: PQ-18, LOW, liveness, fix is re-estimating the routeIncome gas limit. Refuter agreed
    on every part. Candidate: no eip8151_more_gas replay. The signer''s notice is already filed (aegisincomerouter-c4fefd08-rotate-signer-before-migrating).
    No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: routeIncome recovers the trustedSigner with all remaining gas (no fixed amount); the dossier replay of 0xc22f31b3 runs out of gas at its 332,488 limit under EIP-8151"
  claims: "411433a944916a4a09313fa746fb1a37b41baa430165e4b3f60341edcbbcdbcf"
related: []
---

## What happens

Aegis's income router swaps protocol income to YUSD only on an order its trusted signer signs, recovered with all remaining gas. A real swap used 299,353 of its 332,488 gas; replayed under EIP-8151, where a recovery costs more, it runs out of gas.

## Evidence

- [A real swap](https://etherscan.io/tx/0xc22f31b3edd520191c45725613dad06fa658cc536681a885860c66f9cdb8ea27) succeeds as sent and runs out of gas at its 332,488 limit when replayed under EIP-8151.
- [routeIncome](https://etherscan.io/address/0xc4fefd0851a37282a2d430186194939a4e7c2dec#code) checks the order against trustedSigner by ECDSA; the recovery gets all remaining gas, no amount is fixed in code.

## Reviewer notes

### Mechanism

routeIncome (lines 240-261) is callable by INCOME_ROUTER_ROLE when not paused. For the CURVE and UNISWAP routes it calls _verifyDexOrder, which hashes the order (EIP-712) and recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, a STATICCALL to address 1 with all remaining gas: bytecode 60015afa), then requires signer == trustedSigner (lines 484-485). Tx 0xc22f31b3 (block 26,377,646), from 0x32bd6160 (a plain account holding the role), used route 2 (UNISWAP) with gas limit 332,488 and used 299,353 net of refunds. It made one recovery, of the trusted signer 0xb28c97e3, an account without code. The dossier's replay shows it succeeding as on chain today and running out of gas at the full limit under EIP-8151 (also with the signer delegated); with code at the signer it reverts at the signature check. At block 26,438,999 the router is unpaused, the sender still holds INCOME_ROUTER_ROLE, the Universal Router 0x66a9893c is approved, and trustedSigner is still 0xb28c97e3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the only recovery forwards all remaining gas (GAS before STATICCALL to address 1), so this is the sender's limit, not a constant.
- Ruled out: a bundled signed step: the other calls in the transaction are the router's own Permit2 approve and a Universal Router execute, which check no signature; the only recovery is this contract's check of the trusted signer.
- Ruled out: a closed path: paused() is false, the sender holds INCOME_ROUTER_ROLE and the Uniswap router is approved at the block.
- Ruled out: the MINTING route: its signature is checked by AegisMinting against its own signer, not by this contract.
- Ruled out: the trusted signer moving its account to real code makes every DEX order revert (eip8151_signer_code run); the default admin (a Safe, 0x4fe78ef6) can replace it with setTrustedSigner (lines 309-313). That is a separate migration notice, not this card.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- The dossier has no eip8151_more_gas replay of 0xc22f31b3edd520191c45725613dad06fa658cc536681a885860c66f9cdb8ea27, and the study's replays.tsv has no line for it. That a higher gas limit fixes it rests on the recovery forwarding all remaining gas; please add the eip8151_more_gas run, which also gives the extra gas this swap needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
