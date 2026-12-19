---
id: mintwrapperfactory-51c15f5b-rotate-signer-before-migrating
format: 2
title: Mint wrapper factory stops attested creations if its attester takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attester account takes real code, and the owner can install another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78#code
  copies: 1
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Install a replacement attester with setCreatorCoreAttester before the current attester's account takes real
  code.
evidence_level: source
checks:
- id: wrapper-fn
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  line: 266
  has: MintWrapper wrapper = new MintWrapper(
  says: creating a wrapper deploys a MintWrapper contract
  for:
  - what
- id: manifold
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 13
  - 14
  has: MANIFOLD_ERC721_CREATOR_CORE_V3
  says: creation is gated to Manifold ERC721 creator cores
  for:
  - what
- id: attest-fn
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 120
  - 137
  has: function createWrapperWithCoreAttestation(
  says: the attested creation function runs the attestation check before creating a wrapper
  for:
  - what
- id: compare
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  line: 347
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 376
  - 389
  has: recovered = ecrecover(digest, v, r, s);
  says: the attestation is recovered with the ecrecover precompile, no fixed gas
  for:
  - evidence-1
- id: rotate
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 167
  - 170
  has: function setCreatorCoreAttester(address attester_) external onlyOwner
  says: the owner can replace the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: plain-path
  source: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 205
  - 208
  has: return approvedCreatorCodehashes[creator.codehash];
  says: the signature-free creation path needs the creator's own codehash pre-approved
  for:
  - notes
- id: attester-key
  call: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester key stored at the block
  for:
  - action
  - what
- id: attester-eoa
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester account has no code at the block
  for:
  - evidence-2
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester account has never sent a transaction
  for:
  - notes
- id: owner-set
  call: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner that can call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  code: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, so it still acts as an account
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 1
  says: the owner account has sent transactions (7,043 at the block)
  for:
  - notes
- id: tx-used-1
  tx: '0x8db8c94024a101517898651456d558383efdbcf158ff1cd36525be2b25eec8ee'
  to: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  ok: true
  says: a transaction to the factory succeeded (block 26,042,108)
  for:
  - evidence-3
- id: tx-used-2
  tx: '0x54c19ab26637a666c33770b53bdccf063941d20748d6d0c157f74dac93ee7cb7'
  to: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  ok: true
  says: a transaction to the factory succeeded (block 25,952,657)
  for:
  - evidence-3
- id: created-1
  logs: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  topic: '0x797424b14568be5c1aa5dc94b5a0c0cf73a5e078ceb76aa44c229d599b2a8e8d'
  from: 26042108
  to: 26042108
  min: 1
  says: the factory emitted its creation event in block 26,042,108
  for:
  - evidence-3
- id: created-2
  logs: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  topic: '0x797424b14568be5c1aa5dc94b5a0c0cf73a5e078ceb76aa44c229d599b2a8e8d'
  from: 25952657
  to: 25952657
  min: 1
  says: the factory emitted its creation event in block 25,952,657
  for:
  - evidence-3
- id: wrappers-total
  call: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  fn: allWrappersLength()(uint256)
  is: 4
  says: the factory has created 4 wrappers in total
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78'
  is: 0
  says: the factory holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-51c15f5b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintWrapperFactory (verified source): creating an attested wrapper recovers the signature with
    raw ecrecover and requires it to equal the stored creatorCoreAttester; the attester is replaceable only by the
    owner-only setCreatorCoreAttester, and the live owner (an account with an EIP-7702 delegation, 7,043 transactions)
    can call it. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — attested creation stops counting only if
    the attester''s account takes real code, until the owner installs another attester; an EIP-7702 delegation keeps
    working. The path is live (two attested creations in the 90 days to the block, events at 25,952,657 and 26,042,108)
    and not the only exit: the owner can approve a proxy lineage, after which a plain createWrapper needs no signature.
    No ERC-1271 fallback, no fixed recovery gas, no failing transaction. Author and refuter agree (refuter re-ran
    18 checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only signature check is raw ecrecover compared with the stored, owner-replaceable attester (lines 167-170, 347, 388); attester has no code, owner is live; no ERC-1271 path; path live at the block."
  claims: "f16792620d400a5c9bcb356ac3d6d43c2271c2db365dd460fc4c2a8bf985e201"
related: []
---

## What happens

This factory creates minting wrappers for Manifold creator cores. One creation path needs an attestation whose signer must equal a stored attester key. An attester account that takes real code stops counting until the owner installs another key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x51c15f5bb1fd42ee467a0ce58a37c4cfb289fd78#code) recovers each attestation with ecrecover and compares the signer with the stored attester.
- The [owner](https://etherscan.io/address/0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f) can install another attester; the attester at the block is an account with no code.
- A wrapper was created in a successful transaction before the block ([tx](https://etherscan.io/tx/0x8db8c94024a101517898651456d558383efdbcf158ff1cd36525be2b25eec8ee)); a second did the same.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation (line 120) runs _requireCreatorCoreAttestation (line 137), which ends in _isCreatorCoreAttestationValid (lines 321-348): the implementation's codehash must be pre-approved, the deadline must not have passed, the signature must be 65 bytes, and _recover (lines 376-389) must return the stored creatorCoreAttester (line 39). _recover calls the ecrecover precompile with all remaining gas; there is no ERC-1271 fallback. The plain createWrapper (line 95) needs no signature but requires the creator's own codehash in approvedCreatorCodehashes, which only the owner's approval functions (lines 173-199) write. setCreatorCoreAttester (line 167, onlyOwner) replaces the attester. State at block 26,438,999: the attester is 0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e, an account with no code that has never sent a transaction; the owner 0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f is an active account holding an EIP-7702 delegation. The factory holds no ETH and has created 4 wrappers. Two of the five calls in the 90 days to the block were attested creations (selector 0x7e2714e2, a 65-byte signature each); both succeeded, each emitted the creation event, and the study's trace recovered the stored attester in both. Under the change, an attester account with real code stops recovering, so attested creation stops until the owner sets another key; the owner can also approve a proxy lineage directly, which needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the only signature check is the raw ecrecover in _recover (lines 376-389), and the final ERC-1271 selector is absent from the runtime code.
- Ruled out: A fixed precompile gas grant: _recover gives ecrecover no gas constant (lines 376-389), so this is not a fixed-gas case.
- Ruled out: A signature a party already holds and relied on, checked later on chain: the attestation is checked inside the same call that creates the wrapper, so this stays a stored-key notice.
- Ruled out: A direct call that replaces the signature for the creator: without an attestation the creator needs the owner's approval functions (lines 173-199) first; the attestation is a third party's, so the stored-key notice stands.
- Ruled out: A closed path: the attester at the block is an account with no code, both recent attested creations succeeded, and the owner can always set another attester.
- Ruled out: Implementation code not in use: this address is the factory itself, called 5 times in the 90 days to the block, and its two attested creations succeeded.
- Ruled out: A real transaction failing on its sender's gas limit: no replay of this code is in the dossier, and both recent attested creations succeeded as sent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
