---
id: polygondatacommittee-d219ff97-rotate-signer-before-migrating
format: 2
title: 'Prom validium data committee: rotate a member before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; the owner can set up a new committee first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd219ff97329ee70a2eb5baaef293ccd10a05809a'
  name: PolygonDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0xb2308014e5f2639106b859e5f80ca569069c7780#code
  proxy_of: '0xb2308014e5f2639106b859e5f80ca569069c7780'
  copies: 2
  family: 92df77b548cf0694b185cc945c78918c
  upgradeable: 'yes'
  admin: '0x4bd367de3efdca2cad9066dd0d794296dffd2e84'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 88
impact: liveness
action: Call setupCommittee with a replacement member before that member's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb2308014e5f2639106b859e5f80ca569069c7780'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  line: 153
  has: address currentSigner = ECDSA.recover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xb2308014e5f2639106b859e5f80ca569069c7780'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 169
  - 179
  has: revert CommitteeAddressDoesNotExist();
  says: a recovered address not on the committee list reverts
  for:
  - evidence-1
  - justification
  - what
- id: setup
  source: '0xb2308014e5f2639106b859e5f80ca569069c7780'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 73
  - 77
  has: ) external onlyOwner {
  says: setupCommittee, owner only, installs a new member list
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xd219ff97329ee70a2eb5baaef293ccd10a05809a'
  fn: owner()(address)
  is: '0x75da61d6394497eaed410670d1c0fc34c4b2a06a'
  says: the owner that can call setupCommittee
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x75da61d6394497eaed410670d1c0fc34c4b2a06a'
  is: 3
  says: 'the owner account has sent transactions: a live key'
  for:
  - action
  - justification
- id: req
  call: '0xd219ff97329ee70a2eb5baaef293ccd10a05809a'
  fn: requiredAmountOfSignatures()(uint256)
  is: 1
  says: signatures required
  for:
  - what
- id: amt
  call: '0xd219ff97329ee70a2eb5baaef293ccd10a05809a'
  fn: getAmountOfMembers()(uint256)
  is: 2
  says: committee size
  for:
  - what
- id: dap
  call: '0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8'
  fn: dataAvailabilityProtocol()(address)
  is: '0xd219ff97329ee70a2eb5baaef293ccd10a05809a'
  says: the validium lists this committee as its data availability protocol
  for:
  - what
- id: name
  call: '0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8'
  fn: networkName()(string)
  is: prom
  says: the validium that uses this committee calls itself prom
  for:
  - what
- id: seqtx
  tx: '0x81e22e40d8f4c42bc62992e5e238c6a7d0c98a2441917ef166ba91864b77b97b'
  to: '0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8'
  ok: true
  says: a batch transaction to the validium succeeded at block 26,393,475 (2026-11-11)
  for:
  - what
- id: rcode
  replay: '0xbd5fe9b3ba5b1d7a166ed8d1b0fd281530128d765655a2f28204acdc1a5b25da'
  run: eip8151_signer_code
  ok: false
  says: the batch fails when the signing member has real code
  for:
  - justification
  - what
- id: rdeleg
  replay: '0xbd5fe9b3ba5b1d7a166ed8d1b0fd281530128d765655a2f28204acdc1a5b25da'
  run: eip8151_signer_delegated
  ok: true
  says: the batch succeeds when the signing member has an EIP-7702 delegation
  for:
  - what
- id: r8151
  replay: '0xbd5fe9b3ba5b1d7a166ed8d1b0fd281530128d765655a2f28204acdc1a5b25da'
  run: eip8151
  ok: true
  says: the batch succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d219ff97, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PolygonDataCommittee for the Prom validium (verified proxy): a batch needs 1 ECDSA signature
    from its 2 members (both without code), OpenZeppelin ECDSA.recover, no ERC-1271; the validium has no other sequencing
    path. Live: a batch went through on 2026-11-11, and the EIP-8151 replay succeeds with nobody migrating. The
    owner (key without code, live) can replace members with setupCommittee. PQ-17, INFORMATIONAL (re-rated from
    LOW), confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage (PolygonDataCommittee.sol:125-182) only ECDSA.recovers against the 1-of-2 member list; owner-only setupCommittee (73-116) replaces it; prom validium points here and batched 2026-11-11"
  claims: "15385fa86e06850b8a06d01b97c905029b884055afd2a8b71ea88c0c71ea42b0"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every node check re-runs ok at block 26438999: verifyMessage recovers each signature with ECDSA against the committee list only, and setupCommittee (owner-only, live owner) replaces the set"
  claims: "15385fa86e06850b8a06d01b97c905029b884055afd2a8b71ea88c0c71ea42b0"
related: []
---

## What happens

This committee confirms the Prom validium's batch data when 1 of its 2 members signs with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The validium is in use: it sequenced batches in November 2026.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xb2308014e5f2639106b859e5f80ca569069c7780#code) recovers each signer with ECDSA.recover and checks it against the stored committee hash.
- [setupCommittee](https://etherscan.io/address/0xb2308014e5f2639106b859e5f80ca569069c7780#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

The Prom validium (networkName 'prom') lists this proxy as its dataAvailabilityProtocol and calls verifyMessage when its trusted sequencer submits batches. verifyMessage reads requiredAmountOfSignatures (1 at the block), checks that the address part of the input hashes to committeeHash (line 142), recovers each signature with OpenZeppelin 4.x ECDSA.recover (line 153) and reverts with CommitteeAddressDoesNotExist when the recovered address is not in the list (lines 169-179). There is no ERC-1271 or code-size branch. setupCommittee (lines 73-116, onlyOwner) replaces the whole member list, the hash and the threshold. The owner at the block is an account without code (nonce 3); the proxy's admin is a ProxyAdmin owned by a contract with getMinDelay 3600 (a timelock), which can also upgrade the code. Members at the block: 0x8c04a3789c8e39a8b07737be8f83557a53e4ef7b and 0x9786aa5fe3c604fc3eb93fb415c1c0826c5f6c05, both without code; both signed batches in the 14 days before the block. With a threshold of 1, batches still pass while one member keeps a key-only or delegated account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a member with code: verifyMessage has none (lines 125-182), it uses ECDSA.recover only.
- Ruled out: a break with nobody migrating: the replay of batch transaction 0xbd5fe9b3 under EIP-8151 alone succeeds; it fails only when the signing member has real code, and succeeds with an EIP-7702 delegation.
- Ruled out: a dormant or closed path: the validium points to this address and its sequencer sent a successful batch transaction at block 26,393,475 (2026-11-11).
- Ruled out: an unused implementation: this is the proxy the validium uses; its implementation 0xb2308014 is not the row.
- Ruled out: the other copy of this code is a separate row and was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
