---
id: soulboundnftcosigned-e3144552-rotate-signer-before-migrating
format: 2
title: Runestone Voyagers mints and transfers stop if its cosigner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authority key's account takes real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  name: SoulBoundNFTCosigned
  code: verified
  code_url: https://etherscan.io/address/0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a#code
  proxy_of: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new authority key with setAuthority before the current authority account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 314
  - 317
  has: if (signer != authority) revert SoulBoundNFTCosigned__InvalidSignature();
  says: mint recovers the signature with ECDSA and reverts unless the signer is the stored authority
  for:
  - evidence-1
  - justification
  - what
- id: batchesig
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 352
  - 354
  has: if (signer != authority) revert SoulBoundNFTCosigned__InvalidSignature();
  says: batch minting is checked the same way against the stored authority
  for:
  - what
- id: xfersig
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 401
  - 403
  has: if (signer != authority) revert SoulBoundNFTCosigned__InvalidSignature();
  says: a cosigned transfer moves a token only with the authority's signature
  for:
  - evidence-1
  - what
- id: combinedsig
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 572
  - 573
  has: if (_hashTypedDataV4(structHash).recover(signature) != authority) {
  says: the combined mint-and-transfer batch checks the signature against the authority
  for:
  - what
- id: direct
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 666
  - 676
  has: function transferFrom(address, address, uint256) public pure override {
  says: the standard transferFrom and safeTransferFrom are overridden to revert, so tokens move only through the
    cosigned functions
  for:
  - what
- id: ecrecover
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called by the ECDSA library
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 174
  - 178
  has: function setAuthority(address newAuthority_) external onlyOwner {
  says: setAuthority replaces the stored authority key; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  source: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 153
  - 154
  has: authority = authority_;
  says: the authority key is set at initialization
  for:
  - what
- id: authority
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: authority()(address)
  is: '0x3708b857e48f4b70987cdcedd9a7f072a7fe846b'
  says: the stored authority key at the block
  for:
  - what
- id: authcode
  code: '0x3708b857e48f4b70987cdcedd9a7f072a7fe846b'
  is: empty
  says: the authority account has no code at the block, so it signs today
  for:
  - justification
  - what
- id: authnonce
  nonce: '0x3708b857e48f4b70987cdcedd9a7f072a7fe846b'
  is: 0
  says: the authority has never sent a transaction; it only signs off chain
  for:
  - notes
- id: owner
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: owner()(address)
  is: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
  says: the owner that can call setAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
  min: 162
  says: the owner has sent transactions and can act
  for:
  - notes
- id: paused
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: paused()(bool)
  is: false
  says: the collection is not paused
  for:
  - what
- id: fee
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: mintFee()(uint256)
  is: 1000000000000000
  says: each mint costs a 0.001 ETH fee
  for:
  - notes
- id: treasury
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: treasury()(address)
  is: '0x528929221ff6a9da953b3c1dfb9cd6a63dd15523'
  says: the treasury that receives the mint fees
  for:
  - notes
- id: name
  call: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  fn: name()(string)
  is: Runestone Voyagers
  says: the collection's name
  for:
  - what
- id: impl
  storage: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  says: the proxy's implementation slot names the verified SoulBoundNFTCosigned code
  for:
  - notes
- id: proxycode
  code: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  is: contract
  bytes: 170
  says: this address is a 170-byte proxy
  for:
  - notes
- id: baseuri
  storage: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  slot: '0x54034dca961b61bc2a3147cc0c1986762915b42723ed64155364f17a2e296770'
  is: '0x68747470733a2f2f6170692e6d657461646174612d736572766963652e78797a'
  says: the base URI on chain names the collection's metadata service, api.metadata-service.xyz
  for:
  - notes
- id: baseuri2
  storage: '0xe3144552fe011f756df3c0c11db34be4d00ec8f2'
  slot: '0x54034dca961b61bc2a3147cc0c1986762915b42723ed64155364f17a2e296771'
  is: '0x2f72756e6573746f6e652d766f79616765722f00000000000000000000000000'
  says: the base URI's path names the collection's slug, runestone-voyager
  for:
  - notes
- id: noerc1271
  bytecode: '0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e3144552, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Runestone Voyagers collection, the live UUPS proxy of the SoulBoundNFTCosigned code family (this
    row was added in review after its implementation 0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a was removed as unused;
    verified source read through it): every mint, redeem and transfer recovers an EIP-712 signature with raw ecrecover
    and reverts unless it equals the stored authority key (0x3708b857e48f4b70987cdcedd9a7f072a7fe846b at the block,
    codeless, never sent a transaction), and the three standard transfer overrides revert unconditionally, so no
    signature-free path exists; the key is replaceable only by the owner-gated setAuthority (owner 0x8569b632a23640137c84d6f8879d4e5d776e1ee1,
    live, 162 transactions). Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — mints and moves stop once the
    authority''s account takes real code, until the owner installs a new key; an EIP-7702 delegation keeps working.
    Unpaused and live at the block, 0 ETH; no fixed-gas call site, no ERC-1271 selector. The explorer label stays
    a lead; the team is not established (the base-URI slug named no checkable team, so the merge gate''s refusal
    was fixed by dropping contract.project). Open question kept: whether any token exists at unminted IDs (needs
    logs). The same owner and authority key run the sibling collection filed as soulboundnftcosigned-78242b53 (related
    card). Author and refuter agree (22 and 16 re-run checks); correction by the reader: removed facts.project after
    the gate refused the card for it.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and source lines agree: every mint and cosigned transfer recovers with the precompile against the stored authority, plain transfers revert, setAuthority is owner-gated and the owner is live; no ERC-1271 or unsigned path exists."
  claims: "a75db662bf7b4ce0042970ba7f7e0c7b2e667a6445cf80cd8782b9b8dc6c06c8"
related: []
---

## What happens

The unpaused 'Runestone Voyagers' collection mints and moves soulbound tokens only with an ECDSA signature from one stored authority key; plain transfers revert. If that key's account takes real code, mints and transfers revert until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a#code) recovers the signature with ECDSA and reverts unless the signer is the stored authority; the cosigned transfers and batches do the same.
- [setAuthority](https://etherscan.io/address/0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a#code) lets the [owner](https://etherscan.io/address/0x8569b632a23640137c84d6f8879d4e5d776e1ee1) replace the authority key.

## Reviewer notes

### Mechanism

The proxy's implementation slot names 0x4d1d9a9969d87e3d89ccd9138690455a1fe3913a, verified SoulBoundNFTCosigned code, and the proxy's storage matches that source's layout. mint, mintBatch, the two cosigned transfers, the cosigned batch transfers and mintAndTransferBatchCosigned each build an EIP-712 digest with the per-address nonce, recover the signature with OpenZeppelin's ECDSA, the ecrecover precompile, and revert with InvalidSignature unless the recovered address equals the stored authority (lines 315-317, 352-354, 401-403, 433-435, 470-472, 514-516, 572-573). The standard transferFrom and safeTransferFrom are overridden to revert (lines 666-676), and approvals leave a spender no transfer path: nothing is minted or moved without the authority's signature. The authority is written at initialization (line 154) and by setAuthority (lines 174-181, onlyOwner). At the block the authority is 0x3708b857e48f4b70987cdcedd9a7f072a7fe846b, with no code and no sent transactions; the owner is 0x8569b632a23640137c84d6f8879d4e5d776e1ee1, with no code and 162 transactions. The collection is unpaused and mints cost 0.001 ETH each, paid to a treasury. Under EIP-8151 an authority whose account has real code recovers as zero, so every mint and cosigned transfer reverts until the owner installs a different key; an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: every check compares the ecrecover result with the stored authority, and the final isValidSignature selector is absent from the runtime code.
- Ruled out: a mint or transfer path without the authority's signature: none in the source; the owner can only replace the authority, set the treasury, fee or URIs, pause, or upgrade (UUPS, onlyOwner).
- Ruled out: a dead or missing owner: owner() is an account with no code and 162 sent transactions at the block.
- Ruled out: a paused or unset key: paused() is false and the authority is set, an account with no code, at the block.
- Ruled out: a fixed or capped gas amount on the recovery: every call site in the runtime code passes the remaining gas, not a constant, so nothing breaks by itself on activation day.
- Ruled out: a signature checked again after others relied on it: each function checks its own signature once, in the call that uses it.
- Ruled out: an empty collection that would make the notice moot: the collection is configured live (unpaused, fee and treasury set); sampled token IDs 0-5, 10, 50, 100, 500, 1000 and 10000 have no owner at the block, and other IDs cannot be excluded with the allowed reads.
- Ruled out: another contract deciding the authority's fate: the dossier lists no dependents, and the owner and the authority key are accounts with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
