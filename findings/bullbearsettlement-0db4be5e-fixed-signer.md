---
id: bullbearsettlement-0db4be5e-fixed-signer
format: 2
title: BullBear fees and relayed swaps stop if its fixed attestor takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the relayed swap and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0x0db4be5e475db21f27a735c86c00b4b1f2414b2b#code
  copies: 2
  family: '4a0a4fd7a2f46b9dedbe67ff11f721ed'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: liveness
unfixed: third-party
action: Deploy a new settlement with a new attestor before moving the attestor account to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 1216
  has: return ecrecover(digest, v, r, s);
  says: the attestor signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: benchmark
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 1850
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the fee benchmark counts only if the recovered address is the attestor
  for:
  - evidence-1
  - what
- id: feezero
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 1626
  has: if (_benchmarkAttested(params)) {
  says: the fee is charged only when the benchmark is attested; otherwise it stays zero
  for:
  - what
- id: bbs
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 856
  has: a signing outage must cost BBS its fee,
  says: a failed attestation costs the operator its fee, not the user the swap
  for:
  - what
  - whose
- id: route
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1380
  - 1382
  has: routeSignature) != BENCHMARK_ATTESTOR) revert RouteNotAttested();
  says: a relayed swap reverts unless the attestor signed the route
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 435
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 1090
  has: BENCHMARK_ATTESTOR = benchmarkAttestor;
  says: the attestor is set in the constructor
  for:
  - action
  - justification
- id: guardian-only
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  line: 514
  has: it can flip `paused`, and NOTHING else
  says: the guardian can only pause; it cannot replace the attestor
  for:
  - action
- id: execute
  source: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1245
  - 1255
  has: _safeTransferFrom(params.sellToken, msg.sender, address(this), params.sellAmount);
  says: execute takes the caller's tokens directly with no attestor route check
  for:
  - what
- id: paused
  call: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: attestor
  call: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0xf41a73aeffe7154f4752ed6251db7221c055e56e'
  says: the attestor address
  for:
  - action
- id: attestor-eoa
  code: '0xf41a73aeffe7154f4752ed6251db7221c055e56e'
  is: empty
  says: the attestor has no code today
  for:
  - action
- id: feerec
  call: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  fn: FEE_RECIPIENT()(address)
  is: '0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53'
  says: fees go to a fixed fee recipient
  for:
  - whose
- id: tx
  tx: '0x6793233e2682a51677ea2742a906db724146bb4c4f59661b55b7a4ada4f56290'
  to: '0x0db4be5e475db21f27a735c86c00b4b1f2414b2b'
  ok: true
  says: a relayed swap (executeRelayedToNative) to this contract succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x6793233e2682a51677ea2742a906db724146bb4c4f59661b55b7a4ada4f56290'
  run: eip8151
  ok: true
  says: the relayed swap still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: replay-code
  replay: '0x6793233e2682a51677ea2742a906db724146bb4c4f59661b55b7a4ada4f56290'
  run: eip8151_signer_code
  ok: false
  says: the relayed swap reverts under EIP-8151 with real code at the attestor
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x6793233e2682a51677ea2742a906db724146bb4c4f59661b55b7a4ada4f56290'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the attestor the relayed swap still succeeds
  for:
  - what
- id: "who-sends"
  source: "0x0db4be5e475db21f27a735c86c00b4b1f2414b2b"
  file: "contracts/BullBearSettlement.sol"
  line: 1305
  has: "function executeRelayed("
  says: "any account can relay the swap; the trader and the attestor only sign"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0db4be5e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullBearSettlement: benchmark and route attestations are checked with ecrecover against an immutable
    attestor (no ERC-1271 path, no setter); the guardian can only pause. Replays: the real relayed swap succeeds
    under EIP-8151 alone and with a 7702 delegation, reverts with code at the attestor; execute stays open directly
    and only the fee drops to zero. PQ-17 fixed-signer notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; an INFORMATIONAL migration notice"
  claims: "10805489add13a8443211f610518dd3215cbf82d7da3b101edc68c184c8412b2"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed-swap attestation only: execute still works directly, fees go to a fixed recipient; replay checks show the break with code at the attestor; no funds held behind the signature."
  claims: "314e3e1add482055cffe901c0bcea769412a15cdf8743d7f5a8beaf6ed85ec72"
related: []
---

## What happens

BullBear charges its swap fee only when a fixed attestor key signs the trade benchmark, and relayed swaps need that key to sign the route. If the attestor takes real code, fees fall to zero and relayed swaps revert; users still swap by calling execute directly. Swappers cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x0db4be5e475db21f27a735c86c00b4b1f2414b2b#code) recovers the attestation with ecrecover and compares it with the immutable BENCHMARK_ATTESTOR.
- A real [relayed swap](https://etherscan.io/tx/0x6793233e2682a51677ea2742a906db724146bb4c4f59661b55b7a4ada4f56290) succeeds today and reverts when replayed with real code at the attestor.

## Reviewer notes

### Mechanism

_recoverAttestor (lines 1199-1217) returns ecrecover's result. _benchmarkAttested (1837-1851) requires it to equal BENCHMARK_ATTESTOR, an immutable set in the constructor (435, 1090); _settle charges the surplus fee only when that holds (1626), otherwise the fee is zero and the swap goes on (comment 853-857). _executeRelayed (1340-1395), behind executeRelayed and executeRelayedToNative, reverts RouteNotAttested unless the attestor signed the route (1380-1382), before the Permit2 pull. execute (1245-1255) and the other wallet-sent entries take the seller's tokens directly and need no attestor signature. GUARDIAN can only pause and unpause (comment 513-514, 1117-1127); nothing replaces the attestor. At the block the attestor 0xf41a73ae... has no code and nonce 0, the contract is not paused, and RELAY_PERMIT2 is the canonical Permit2. Amended text: swappers need the key's signature and lose the relayed swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an attestor with code: _recoverAttestor uses ecrecover only (1199-1217).
- Ruled out: a break with nobody migrating: the replayed relayed swap succeeds under EIP-8151 alone; Solidity's ecrecover forwards all gas, so no fixed gas amount.
- Ruled out: a rechecked signature: the route attestation is checked in the same call that uses it, so it is not a later on-chain recheck of a signature another party acted on.
- Ruled out: the replay failing for another signer: the only other signature in the relayed swap is the order owner's Permit2 signature, and only the attestor got code in the replay.
- Ruled out: a pause or setter as a fix: GUARDIAN can only flip paused and permit2DirectPaused; no function writes BENCHMARK_ATTESTOR.
- Ruled out: other copies of this code are not described here; the card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
