---
id: commitstore-d37a60e8-rotate-signer-before-migrating
format: 2
title: CCIP CommitStore drops an OCR signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an OCR signer moves its account to real code, and the owner can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  name: CommitStore
  code: verified
  code_url: https://etherscan.io/address/0xd37a60e8c36e802d2e1a6321832ee85556beeb76#code
  copies: 13
  family: 4a59acacc998c6e94e0a94092af51056
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an OCR signer with setOCR2Config before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 253
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: transmit recovers each report signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 257
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: a recovered address that is not a configured signer reverts the report
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  lines:
  - 111
  - 118
  has: onlyOwner
  says: setOCR2Config, owner only, installs a new signer and transmitter set
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner that can call setOCR2Config
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: contract
  says: the owner is a contract, live as long as its own signers act
  for:
  - action
  - evidence-2
- id: nsigners
  storage: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: s_signers holds 16 signers
  for:
  - what
- id: signer0code
  code: '0x08eaee68e44caae09aa94367181470d92946310e'
  is: empty
  says: the first configured signer has no code at the block
  for:
  - notes
- id: health
  call: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  fn: isUnpausedAndARMHealthy()(bool)
  is: true
  says: the store is unpaused and the ARM reports no curse
  for:
  - what
- id: quiet
  logs: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  topic: '0x291698c01aa71f912280535d88a00d2c59fb63530a3f5d0098560468acb9ebf5'
  from: 26437000
  to: 26438999
  count: 0
  says: no report was accepted in the 2,000 blocks before the block
  for:
  - what
- id: root
  source: '0xd37a60e8c36e802d2e1a6321832ee85556beeb76'
  file: src/v0.8/ccip/CommitStore.sol
  line: 220
  has: s_roots[report.merkleRoot] = block.timestamp;
  says: an accepted report stores the root of users' cross-chain messages, which verify() later returns
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-d37a60e8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chainlink CCIP CommitStore 1.2.0 (verified): a report needs f+1 = 6 distinct ECDSA signatures
    recovering to the 16 configured OCR signers (OCR2Base.sol 223-257), no ERC-1271. A signer moving to real code
    stops counting; the owner, a timelock (3 h) driven by a live multisig, can replace the signers with setOCR2Config
    first. Unpaused, ARM reports no curse, dormant lane (no report in 2,000 blocks). Re-rated LOW to INFORMATIONAL,
    PQ-17; whose users (accepted reports store message roots); 0 ETH. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OCR2Base 223-257 f+1 ECDSA signatures from configured signers; setOCR2Config by owner timelock; state stated: unpaused, ARM healthy, dormant lane"
  claims: "8f23ce0b86ea3b8e6c9a2a532d23ff8f9cf5b5e9dfe5cc355825cce6b7f25730"
related: []
---

## What happens

This CCIP CommitStore accepts a commit report only with ECDSA signatures from its 16 configured OCR signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is not paused, but accepted no report in the last 2,000 blocks: the lane is dormant.

## Evidence

- [transmit](https://etherscan.io/address/0xd37a60e8c36e802d2e1a6321832ee85556beeb76#code) recovers each signature with ecrecover and reverts unless it is a configured signer.
- The [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a contract, can install new signers with setOCR2Config.

## Reviewer notes

### Mechanism

OCR2Base.transmit calls CommitStore._report (reverts if paused or if the ARM reports a curse, lines 187 and 287), then recovers each of the f+1 signatures with ecrecover (line 253) and reverts unless the recovered address has the Signer role (line 257) and is not repeated. setOCR2Config (lines 111-118, onlyOwner) deletes the old signers and installs a new set. An accepted report stores a merkle root that verify() returns to the OffRamp, which releases the messages users sent; the store itself holds nothing. At the block, 16 signers are configured (f = 5, config 8 set at block 20,574,561); every one has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: transmit has none (lines 250-260).
- Ruled out: a closed lane: the store is unpaused and the ARM is healthy, the owner is a contract that can still call setOCR2Config and unpause, and no function retires the store; it is dormant (no calls in the 90 days before the block, no report in the last 2,000 blocks).
- Ruled out: a signer that already has real code: slot reads of the 16 signers at the block show none with code (e.g. signer 0 0x08eaee68... is empty).
- Ruled out: a failure with nobody migrating: the family's replay (tx 0x41c61d31...) calls another CommitStore copy, 0x2aa101bf..., not this address, so it is not cited; under EIP-8151 alone it succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
