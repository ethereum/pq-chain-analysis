---
id: committee-bf2f433d-fixed-signer
format: 2
title: StarkWare data committee cannot replace a member whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; members are fixed at deployment, so only a new committee
  replaces one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  name: Committee
  code: verified
  code_url: https://etherscan.io/address/0xbf2f433d62456ca53e386d3dfd3000e4c497d377#code
  copies: 5
  family: 4db4cbb70fbf7b6a00b327489efe4304
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new committee and point the exchange to it before any member moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  file: Committee.sol
  line: 80
  has: address recovered = ecrecover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  file: Committee.sol
  line: 88
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  says: the recovered address must be a member
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  file: Committee.sol
  lines:
  - 32
  - 41
  has: isMember[committeeMembers[idx]] = true;
  says: members are set in the constructor
  for:
  - action
  - evidence-1
  - justification
- id: noadd
  selector: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  fn: addCommitteeMemeber(address)
  absent: true
  says: no function adds a member
  for:
  - action
  - justification
- id: req
  call: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  fn: signaturesRequired()(uint256)
  is: '1'
  says: signatures required
  for:
  - what
- id: fact
  call: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  fn: hasRegisteredFact()(bool)
  is: 'true'
  says: whether it has registered a fact
  for:
  - what
- id: ident
  call: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  fn: identify()(string)
  is: StarkWare_Committee_2019_1
  says: the contract identifies as a StarkWare committee
  for:
  - what
- id: m1
  call: '0xbf2f433d62456ca53e386d3dfd3000e4c497d377'
  fn: isMember(address)(bool)
  args:
  - '0xb2849cbc25853685bfc4815ab51d28e810606a48'
  is: 'true'
  says: 0xb2849cbc, named at deployment, is a member
  for:
  - what
- id: m1-code
  code: '0xb2849cbc25853685bfc4815ab51d28e810606a48'
  is: empty
  says: that member's account has no code at the block
  for:
  - what
- id: m1-nonce
  nonce: '0xb2849cbc25853685bfc4815ab51d28e810606a48'
  is: 0
  says: that member has sent no transaction, so it is presumed live
  for:
  - what
- id: deploy
  tx: '0x86eccd4b5eb339405a72c4d844e6b78310213d8c20e7c59242c8cb1a32e05bec'
  ok: true
  says: the transaction that created the committee, whose arguments list one member and one signature required
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StarkWare data availability committee (verified): registers a fact when enough members sign with
    ecrecover; members are written only in the constructor, no add function. Moved wallets-fixed-signers MEDIUM
    -> fixed-signer INFORMATIONAL PQ-17 (not a wallet; migration notice like the other committee fixed-signer cards).
    The refuter (unsure) said the members could not be listed: the reader read the creation transaction (0x86eccd4b,
    block 9,539,581): one member, 0xb2849cbc…6a48, one signature required; added isMember, code and nonce checks
    (no code, nonce 0, presumed live) and named it in what-1/what-2. Candidate: which StarkEx exchange lists it
    as an availability verifier and whether that exchange is frozen (logs only).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof ecrecovers (Committee.sol:80) and requires isMember (:88), set only in the constructor (:32-41); no setter, 1 sig required, member 0xb284 is an EOA"
  claims: "6fc6d59e56c293cc2b10b54331268dc6ea5514178f59e8576d351026c9eb9bf5"
related: []
---

## What happens

This StarkWare committee confirms that batch data is available when its one member, 0xb284…6a48, signs with ECDSA. If that member's account takes real code, nothing passes; an EIP-7702 delegation keeps working. It has registered at least one fact.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0xbf2f433d62456ca53e386d3dfd3000e4c497d377#code) recovers each signature with ECDSA and requires a member set at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures (1 at the block) over the claim hash with ecrecover, requires each recovered address to be in isMember and sorted ascending, then registers the fact in its fact registry. isMember is written only in the constructor; the contract has no function to add or remove a member, no owner and no proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for members with code: verifyAvailabilityProof has none (lines 63-93).
- Ruled out: a member setter: addCommitteeMemeber is absent from the code.
- Ruled out: the four StarkEx exchanges named in other committee cards (0x6b19ca7b..., 0xa1d5443f..., 0xd54f502e..., 0xe53a6ed8...) do not list this committee as an availability verifier at the block.

### Questions

- Which StarkEx exchange lists this committee as an availability verifier (LogNewAvailabilityVerifier / isAvailabilityVerifier), and is that exchange frozen at block 26,438,999? Only logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
