---
id: digitalmediacore-d4c5ea96-rotate-signer-before-migrating
format: 2
title: MakersPlace minting signer, once set, must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: paused with no signer set; a signer set later stops working once its account takes real
  code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  name: DigitalMediaCore
  project: makersplace
  code: verified
  code_url: https://etherscan.io/address/0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc385641ed55e24440ef98fb6aaf39b7bb580b114'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving a signer's account to real code, replace that signer with setSignerAddress.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  line: 172
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with ecrecover
  for:
  - what
- id: recover
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  line: 1974
  has: address addressWhoSigned = encodedRequest.recover(signature);
  says: the creation request's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  line: 1975
  has: require(addressWhoSigned == signerAddress, "sig error");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  lines:
  - 1665
  - 1668
  has: signerAddress = _signerAddress;
  says: setSignerAddress replaces the signer, for an approved OBO caller while not paused
  for:
  - action
  - evidence-2
- id: unpause
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  lines:
  - 2242
  - 2243
  has: function unpause() external onlyOwner {
  says: the owner can unpause
  for:
  - action
  - evidence-2
- id: obo-add
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  lines:
  - 524
  - 526
  has: addApprovedOBOImmediately(_oboAddress);
  says: the owner or OBO admin can add an operator for immediate use
  for:
  - action
- id: obo-now
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: canAddOBOImmediately()(bool)
  is: true
  says: immediate operator additions are still enabled
  for:
  - action
- id: ext-off
  source: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  file: DigitalMediaCore.sol
  line: 1972
  has: require(enableExternalMinting == true, "ext minting disabled");
  says: signed minting also needs external minting enabled
  for:
  - what
- id: ext-off-state
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: enableExternalMinting()(bool)
  is: false
  says: external minting is off at the block
  for:
  - notes
- id: signer-unset
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - justification
  - what
- id: paused
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - justification
  - what
- id: owner
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: owner()(address)
  is: '0xc385641ed55e24440ef98fb6aaf39b7bb580b114'
  says: the owner that can unpause and add operators
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xc385641ed55e24440ef98fb6aaf39b7bb580b114'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xc385641ed55e24440ef98fb6aaf39b7bb580b114'
  min: 392
  says: the owner has sent 392 transactions
  for:
  - notes
- id: name
  call: '0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30'
  fn: name()(string)
  is: MakersPlace
  says: the token names itself MakersPlace on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d4c5ea96, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DigitalMediaCore (MakersPlace): creators mint with a signature recovered by OpenZeppelin ECDSA
    and compared with one stored signerAddress, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL:
    it breaks only if a signer''s account takes real code, and setSignerAddress replaces the signer first. Dormant
    at the block: paused, external minting off, no signer set; the owner, a live account without code, can unpause
    and set one. The refuter agreed on every part; no corrections. Project makersplace rests on the name() call.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mint checks ecrecover against signerAddress (lines 1974-1975); node shows paused, no signer, external minting off; owner EOA can unpause and add an OBO, so dormant"
  claims: "d650d6bf29ae49e130418a4038726b87c1ffb412d7c758b37a21f094016a69ce"
related: []
---

## What happens

This MakersPlace token lets creators mint for themselves with a signature from one stored signer key. It is paused, external minting is off, and no signer is set. If a signer is set and its account later takes real code, signed minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [createDigitalMediaAndReleases](https://etherscan.io/address/0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30#code) recovers the signature with ECDSA and requires it to match the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0xd4c5ea9651e519185f95e4c4eba391e7abcb2f30#code) lets an approved operator replace the signer while the contract is not paused; the owner can unpause.

## Reviewer notes

### Mechanism

createDigitalMediaAndReleases (lines 1965-1981) requires msg.sender to be the creator, enableExternalMinting to be true and the contract not paused, hashes (onchainId, creator), recovers the signer with OpenZeppelin ECDSA (ecrecover, line 172) and requires it to equal signerAddress (line 1975). setSignerAddress (lines 1665-1671) replaces the signer, rejects zero, and needs whenNotPaused plus an approved OBO caller. At the block signerAddress is zero (so it was never set), enableExternalMinting is false and paused() is true. The owner, an account without code and with nonce 392, can unpause (line 2242) and, as onlyOBOAdmin, add an OBO immediately (addApprovedOBOAfterDeploy, lines 524-527; canAddOBOImmediately is true), then set a signer. So the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the ECDSA recovery only (lines 1974-1975).
- Ruled out: closed for good: the owner is an account without code with 392 transactions and can unpause and set a signer through an OBO it adds immediately.
- Ruled out: a direct path: approved OBO operators can create media and releases without a signature (oboCreateDigitalMediaAndReleases, lines 2006-2015), on behalf of creators; the card's notice concerns the creators' own signed path.
- Ruled out: a gas fault: the recovery goes through Solidity's ecrecover with all gas forwarded; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
