---
id: drawdropfactory-fa048638-rotate-signer-before-migrating
format: 2
title: Drop factory's attested path stops if its attester key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the attester's account takes real code, and the owner can replace the attester first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  name: DrawDropFactory
  code: verified
  code_url: https://etherscan.io/address/0xfa048638860a580c4a91f541adb020e070bcfb3f#code
  copies: 1
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the attester with setCreatorCoreAttester before the attester's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 288
  has: recovered = ecrecover(digest, v, r, s);
  says: the attestation signer is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 193
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 66
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: the owner can replace the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner who can replace the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 7000
  says: the owner account sends transactions
  for:
  - notes
- id: attester
  call: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester key is set
  for:
  - what
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester account has no code at the block
  for:
  - notes
- id: drops
  call: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  fn: allDropsLength()(uint256)
  is: '0'
  says: no drop has been created by this factory
  for:
  - what
- id: lineage
  call: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  fn: approvedCreatorProxyCodehashes(uint8,bytes32)(bool)
  args:
  - 1
  - '0x59acec25b34f133881991aa05a20d14e971f469f931763f833b8b6f7961c7a77'
  is: 'true'
  says: a creator proxy codehash is approved, so the attested path can be used
  for:
  - what
- id: lineage-tx
  tx: '0x84b39cb2901f9bab56734ffd64b0cc57013d9590c65634a739a4ed5b8c1599a2'
  to: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  ok: true
  says: the owner approved a creator lineage in October 2026
  for:
  - notes
- id: direct
  source: '0xfa048638860a580c4a91f541adb020e070bcfb3f'
  file: contracts/DrawDropFactory.sol
  line: 65
  has: _requireApprovedCreatorCore(msg.sender, creator, uint8(tokenStandard));
  says: createDrawDrop checks only owner-approved creator code, with no signature
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa048638, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DrawDropFactory (second factory): attested drops need an ECDSA signature from the stored attester,
    no ERC-1271; the live owner can setCreatorCoreAttester, and createDrawDrop needs no signature for approved creator
    code. Live but unused. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed. Candidate: whose
    open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "73ed498ef6d128f934f4cb122f509ed10e25162d150f07166c3dfde15727ebec"
related: []
---

## What happens

This factory creates draw drops; one way to create them needs an ECDSA attestation from one stored attester key, which the owner can replace. If that key's account takes real code, attested creation fails; an EIP-7702 delegation keeps working. The path is live but unused: no drop exists yet.

## Evidence

- [The attestation check](https://etherscan.io/address/0xfa048638860a580c4a91f541adb020e070bcfb3f#code) recovers the signer with ecrecover and compares it with the stored attester.
- [setCreatorCoreAttester](https://etherscan.io/address/0xfa048638860a580c4a91f541adb020e070bcfb3f#code) lets the owner replace the attester; createDrawDrop needs no signature for owner-approved creator code.

## Reviewer notes

### Mechanism

createDrawDropWithCoreAttestation (DrawDropFactory.sol line 69) calls _requireCreatorCoreAttestation, which reverts unless _isCreatorCoreAttestationValid holds. That function requires the creator's proxy codehash to be owner-approved (CreatorCoreFactoryBase.sol line 179), a 65-byte signature and a future deadline, then recovers the signer with plain ecrecover (line 288) and compares it with the stored creatorCoreAttester (line 193). There is no ERC-1271 branch. setCreatorCoreAttester (line 66) is onlyOwner and refuses the zero address. The owner at the block is an EOA with an EIP-7702 delegation that sent the lineage approvals in October 2026. The attester at the block has no code and nonce 0, so it is presumed live. createDrawDrop (line 55-67) creates a drop without any signature when the creator's runtime codehash is owner-approved (line 65).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with code: _recover uses only ecrecover (CreatorCoreFactoryBase.sol line 288) and the result is compared with the stored address (line 193).
- Ruled out: a fixed gas amount: ecrecover is called with Solidity's built-in, which forwards all gas (line 288); scan.codes records no gas constant.
- Ruled out: a signature held and rechecked later: the attestation is consumed in the same transaction that creates the drop, so no other party relies on it afterwards.
- Ruled out: children: DrawDrop, EditionDrop and DrawDropDeployer sources contain no ecrecover or ERC-1271 call (only CreatorCoreFactoryBase line 288 does).
- Ruled out: upgrade path: the address is not a proxy (the tool read no proxy) and its code hash matches the dossier's 0xf983b17b...ac13.

### Questions

- Whose money is at stake: the factory holds no ETH or priced tokens at the block and releases no funds itself; does it hold any unpriced token, and should whose be operator (the drop creators) or left empty?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
