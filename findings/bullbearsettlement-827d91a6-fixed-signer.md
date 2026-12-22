---
id: bullbearsettlement-827d91a6-fixed-signer
format: 2
title: Trader-sent swaps pay no fee if the fixed attestor key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attestor's account takes real code; then fees on swaps traders send stop until
  a new deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x827d91a6250654e07577ea131e9a534644bfa540'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0x827d91a6250654e07577ea131e9a534644bfa540#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the attestor takes real code, deploy a new contract for trader-sent fees; relayed fills need the
  attestor's code to vouch first.
evidence_level: source
checks:
- id: immutable
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 350
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is an immutable, written only by the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 693
  has: BENCHMARK_ATTESTOR = benchmarkAttestor;
  says: the constructor sets the attestor from a deployment argument
  for:
  - action
  - what
- id: ecrecover
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 767
  has: return ecrecover(digest, v, r, s);
  says: attestor signatures are recovered with ecrecover
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: fee-gate
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1089
  - 1090
  has: surplusFee = _calculateSurplusFee(producedByThisSwap, params.benchmarkOutput, params.quotedOutput);
  says: the surplus fee is charged only when the benchmark attestation checks out; otherwise it stays zero
  for:
  - evidence-1
  - what
  - whose
- id: fee-match
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 1186
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the benchmark attestation counts only when the recovered address is non-zero and equals the attestor
  for:
  - evidence-1
  - justification
  - what
- id: route-match
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 892
  has: routeSignature) != BENCHMARK_ATTESTOR) revert RouteNotAttested();
  says: a relayed swap reverts unless the route signature recovers to the attestor
  for:
  - action
  - evidence-2
  - what
- id: pull
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 802
  has: _safeTransferFrom(params.sellToken, msg.sender, address(this), params.sellAmount);
  says: a direct swap is sent by the trader, whose tokens it pulls
  for:
  - justification
  - what
- id: same-key
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 449
  has: co-signed by BENCHMARK_ATTESTOR — the same off-chain key that
  says: the source describes the attestor as the team's own off-chain key that also signs fee benchmarks
  for:
  - notes
- id: attestor
  call: '0x827d91a6250654e07577ea131e9a534644bfa540'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  says: the attestor at the block
  for:
  - action
  - evidence-3
  - what
- id: attestor-code
  code: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  is: empty
  says: the attestor's account has no code at the block
  for:
  - evidence-3
- id: attestor-nonce
  nonce: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  is: 7
  says: the attestor's account has sent 7 transactions
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x827d91a6250654e07577ea131e9a534644bfa540'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: relayer-gate
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  line: 873
  has: if (order.relayer != address(0) && msg.sender != order.relayer) revert RelayNotAuthorised(msg.sender, order.relayer);
  says: a relayed fill may come from any sender, or only the one the order names
  for:
  - action
  - what
- id: hot-relayer
  source: '0x827d91a6250654e07577ea131e9a534644bfa540'
  file: contracts/BullBearSettlement.sol
  lines:
  - 449
  - 451
  has: wallet that broadcasts
  says: relayed fills are broadcast by the team's own hot relayer wallet
  for:
  - what
- id: fee-recipient
  call: '0x827d91a6250654e07577ea131e9a534644bfa540'
  fn: FEE_RECIPIENT()(address)
  is: '0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53'
  says: the fee goes to a set fee recipient
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-827d91a6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 / title: under the amended text relayed swaps do not have to revert: the team sends relayed
    fills (its hot relayer, or the attestor itself when order.relayer is zero or the attestor, line 873) and the
    attestor''s own code can vouch first; only fees on trader-sent execute() are lost (third-party).; justification:
    ''fees and relayed swaps stop until a new deployment'' should read ''fees on swaps traders send stop until a
    new deployment; relayed fills keep working if the attestor''s code vouches  (the card was edited after this
    answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BullBearSettlement charges its surplus fee, and runs relayed fills, only on a signature that recovers
    to the immutable BENCHMARK_ATTESTOR; no owner, admin or upgrade. PQ-17 INFORMATIONAL notice, unfixed third-party
    for the fee on swaps traders send: traders gain when the check fails, so they will not make the key vouch. Reader
    corrections per the refuter: title, justification, what and action no longer say relayed swaps stop, because
    relayed fills come from the team''s relayer or any sender the order allows (line 873), so the attestor''s code
    can vouch first; only the trader-sent fee path needs a new deployment. whose is now operator: the money at stake
    is fee income paid to the set fee recipient.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable attestor, ecrecover-only fee and route checks, trader-sent pull, relayer gate, fee recipient as read."
  claims: "f38697ea19b16a368cde093861ed42d917ae694a84fc9468e3cec9bb71afaa7f"
related: []
---

## What happens

This swap contract charges its fee, and runs relayed fills, only on a signature from one attestor key fixed at deployment. If that account takes real code, swaps traders send pay no fee; a 7702 delegation keeps working. Traders gain, so they will not make the key vouch; the team's relayer can.

## Evidence

- [The fee check](https://etherscan.io/address/0x827d91a6250654e07577ea131e9a534644bfa540#code) recovers with ecrecover and charges a fee only on a match with the immutable attestor.
- [Relayed swaps](https://etherscan.io/address/0x827d91a6250654e07577ea131e9a534644bfa540#code) revert unless the route signature recovers to the same attestor.
- The attestor [0xa7001d0c…3cd4](https://etherscan.io/address/0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4) has no code and has sent 7 transactions.

## Reviewer notes

### Mechanism

_recoverAttestor (lines 750-768) rejects high-s and bad v, then calls ecrecover and returns its answer. execute, executeNative, executeToNative and executeFot pull the sell token from msg.sender and run _settle; _settle (line 1089) charges the surplus fee only when _benchmarkAttested returns true, and _benchmarkAttested (line 1186) needs a recovered address that is non-zero and equal to BENCHMARK_ATTESTOR, else the fee is zero and the trader gets the whole output. executeRelayed and executeRelayedToNative revert RelayDisabled when the attestor is unset, then revert RouteNotAttested (line 892) unless the route signature recovers to BENCHMARK_ATTESTOR, before Permit2 pulls the owner's tokens. BENCHMARK_ATTESTOR is an immutable set in the constructor (lines 350, 693); at the block it is 0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4, an account with no code and nonce 7. The contract is not a proxy and has no owner, so only a new deployment changes the attestor. If the attestor's account takes real code, ecrecover returns nothing for its signatures: fees stop and relayed swaps revert. The amended text lets the attestor's code vouch, but only where that code runs first in the same transaction: a trader who sends a direct swap pays no fee when the check fails and gains from leaving it out, so the operator, who loses the fee, depends on a sender that gains from the failure.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: the runtime code has no 1626ba7e bytes, and _recoverAttestor only calls ecrecover (line 767).
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover at line 767 forwards the available gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an empty answer taken as a match: the fee check requires a non-zero recovered address (line 1186) and the relayed path reverts when the attestor is unset (line 865), so a failed recovery never passes.
- Ruled out: locked funds: a trader's direct swap still settles with fee zero, and a relayed swap that reverts undoes the Permit2 pull in the same transaction; traders keep the direct swap functions (line 802).
- Ruled out: relayed swaps sent by the team's own relayer: the relayer could call the attestor's wallet first, so that path alone would be covered by the vouch; a relayer named by the user, or any sender when the order names none (line 873), cannot.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
