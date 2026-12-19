---
id: aggregator-2f68417a-rotate-signer-before-migrating
format: 2
title: PancakeSwap aggregator's source signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the source signer's account takes real code; the owner can enable a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f68417a18da681589f4ea64b9cc9839209acff7'
  name: Aggregator
  project: pancakeswap
  code: verified
  code_url: https://etherscan.io/address/0xb480bd00dae702b3122c182729ea57839b4bbe78#code
  proxy_of: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  copies: 3
  family: e1f15b474e4fba9c98544ed5a5a5c0d8
  upgradeable: 'yes'
  admin: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38509
impact: liveness
action: Enable a new source signer with batchSetSourceSigners before moving the current signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  file: src/Aggregator.sol
  lines:
  - 321
  - 322
  has: if (err != ECDSA.RecoverError.NoError || !isSourceSigner[signer]) revert InvalidSourceSignature();
  says: the signature is recovered with ECDSA and must come from an enabled source signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  file: src/Aggregator.sol
  line: 803
  has: function batchSetSourceSigners(address[] calldata signers, bool[] calldata enabled) external onlyOwner {
  says: the owner enables and disables source signers
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x2f68417a18da681589f4ea64b9cc9839209acff7'
  fn: owner()(address)
  is: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  says: the owner is a live Safe multisig
  for:
  - action
  - justification
- id: team
  source: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  file: src/Aggregator.sol
  line: 131
  has: keccak256("PancakeSwapAggregator")
  says: the verified source names its signing domain PancakeSwapAggregator
  for:
  - project
  - what
- id: signer
  call: '0x2f68417a18da681589f4ea64b9cc9839209acff7'
  fn: isSourceSigner(address)(bool)
  args:
  - '0x3c6e3ee5a7da77f2e24fc8dd5e8245490648e8ac'
  is: true
  says: a source signer is enabled at the block
  for:
  - evidence-2
  - what
- id: eoa
  code: '0x3c6e3ee5a7da77f2e24fc8dd5e8245490648e8ac'
  is: empty
  says: the enabled source signer has no code today
  for:
  - what
- id: enable
  tx: '0x54694f1260e5d3171ca7ff7d86dc1fb31bd18ac7265e7404903f61de6690b130'
  to: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  ok: true
  says: the owner Safe executed the transaction that enabled the source signer
  for:
  - evidence-2
- id: direct
  selector: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  fn: swapExactIn(uint256,(address,address,uint256,uint256),uint256[],(uint256[],address[],uint256[],bytes[],address)[][],uint256,address)
  says: a swap function without a signature is in the implementation
  for:
  - what
- id: fallback
  source: '0xb480bd00dae702b3122c182729ea57839b4bbe78'
  file: src/interfaces/IAggregator.sol
  lines:
  - 198
  - 199
  has: (or when the signing service is down) fall back to `swapExactIn` /
  says: callers without a signature fall back to the unsigned swap functions
  for:
  - what
- id: enablelog
  logs: '0x2f68417a18da681589f4ea64b9cc9839209acff7'
  topic: '0x959e62dd0e970740848582847f2b0be8c42641437ce5613ee19a54924f72d59e'
  topics:
  - '0x0000000000000000000000003c6e3ee5a7da77f2e24fc8dd5e8245490648e8ac'
  from: 26381498
  to: 26381498
  count: 1
  says: the aggregator emitted SourceSignerSet for this signer in that block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f68417a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Through this proxy PancakeSwap''s Aggregator accepts
    attributed swaps (swapExactInWithSource) only when an enabled source signer''s ECDSA signature recovers, with
    no ERC-1271 path; the signer is stored and the owner, a 3-of-7 Safe, can replace it with batchSetSourceSigners,
    and unsigned swapExactIn stays open. It breaks only if the signer moves its own account to code, so the old
    LOW becomes an INFORMATIONAL migration notice. The author corrected the old note''s key (SWAP_EXECUTOR) to the
    enabled source signer 0x3c6e…e8ac, and set whose to empty since the contract holds nothing by design. The refuter
    agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: recover/setter checks quote _verifySource's ECDSA+isSourceSigner revert (Aggregator.sol:321-322) and onlyOwner batchSetSourceSigners (803); signer enabled, code-less; unsigned swaps present"
  claims: "2c92c84d7547e7a8b775ef47bea5c240aff8eb79026f5f8d2c3ba54bcb3ea040"
related: []
---

## What happens

This PancakeSwap aggregator accepts a swap with source attribution only when an enabled backend key signs it with ECDSA. If that key's account takes real code, attributed swaps revert; an EIP-7702 delegation keeps working. Plain swaps without a signature stay open.

## Evidence

- [_verifySource](https://etherscan.io/address/0xb480bd00dae702b3122c182729ea57839b4bbe78#code) recovers the signature and requires an enabled source signer; the owner sets signers with batchSetSourceSigners.
- [This transaction](https://etherscan.io/tx/0x54694f1260e5d3171ca7ff7d86dc1fb31bd18ac7265e7404903f61de6690b130) by the owner multisig enabled the source signer that is still enabled at the block.

## Reviewer notes

### Mechanism

swapExactInWithSource (Aggregator.sol line 272) calls _verifySource (lines 307-323), which builds an EIP-712 digest over sourceId, sender and the swap parameters, recovers it with ECDSA.tryRecover (line 321) and reverts unless isSourceSigner[signer] is true (line 322). The mapping is written only by batchSetSourceSigners (lines 803-817), onlyOwner. The owner at the block is a Safe 1.3.0 (3 of 7 owners). The signer 0x3c6e3ee5a7da77f2e24fc8dd5e8245490648e8ac was enabled in tx 0x54694f12... (block 26,381,498, sent to the proxy by the owner Safe) and is still enabled at block 26,438,999; it holds no code and has nonce 0. The interface states the source id is attribution only and that callers without a signature fall back to swapExactIn / swapExactInWithRefundTo, which run the same swap without any signature (lines 241-266). The proxy is UUPS; _authorizeUpgrade is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 path for a signer with code: none; _verifySource uses only ECDSA.tryRecover (line 321-322) and the interface says ERC-1271 is not supported.
- Ruled out: the old note's SWAP_EXECUTOR as the key: it is an immutable executor contract, not a signer; the recovered address is compared with isSourceSigner only.
- Ruled out: loss of swaps: swapExactIn and swapExactInWithRefundTo need no signature and are present in the implementation's selectors; the three latest traced transactions used swapExactIn and recovered nothing.
- Ruled out: something breaking with nobody migrating: tryRecover forwards all gas to the precompile (no fixed gas), and the dossier lists no replays.
- Ruled out: paused: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
