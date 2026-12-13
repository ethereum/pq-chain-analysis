---
id: erc721minitializablev1-0-0-e8f06355-rotate-signer-before-migrating
format: 2
title: Mint cosigner must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the cosigner's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  name: ERC721MInitializableV1_0_0
  code: verified
  code_url: https://etherscan.io/address/0xe8f0635591190fb626f9d13c49b60626561ed145#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24575925a38a60efb08189c83796e243c27147e2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the cosigner with setCosigner before its account takes real code, unless that code answers ERC-1271.
evidence_level: source
checks:
- id: clone
  bytecode: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  has: 7300000000b55a1126458841cc756e565c507594845af43d3d93803e602a57fd5bf3
  says: the 44-byte code pushes a fixed implementation address and delegates every call to it
  for:
  - evidence-1
  - upgradeable
- id: impl
  code: '0x00000000b55a1126458841cc756e565c50759484'
  is: contract
  bytes: 20034
  says: the implementation the clone delegates to holds 20,034 bytes of code
  for:
  - notes
- id: gate
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol
  lines:
  - 421
  - 422
  has: if (getCosigner() != address(0)) {
  says: the cosignature is checked only when a cosigner is set
  for:
  - evidence-3
  - what
- id: cosign
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/common/Cosignable.sol
  lines:
  - 100
  - 126
  has: SignatureCheckerLib.isValidSignatureNow(
  says: assertValidCosign checks the signature against the stored cosigner
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 65
  - 84
  has: 1, // Address of `ecrecover`.
  says: a 65-byte signature is first recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 88
  - 110
  has: shl(224, 0x1626ba7e)
  says: when the recovery gives nothing, the signer is called with the ERC-1271 selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/common/Cosignable.sol
  line: 125
  has: revert InvalidCosignSignature();
  says: the mint reverts when neither check accepts the signature
  for:
  - what
- id: setter
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol
  lines:
  - 288
  - 290
  has: function setCosigner(address cosigner) external override onlyOwner {
  says: the owner replaces the cosigner with setCosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setup-owner
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol
  line: 254
  has: ) external onlyOwner {
  says: setup is owner-only
  for:
  - what
- id: setup-cap
  source: '0x00000000b55a1126458841cc756e565c50759484'
  file: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol
  lines:
  - 258
  - 259
  has: _maxMintableSupply = maxMintableSupply;
  says: setup sets the supply cap it is given
  for:
  - what
- id: owner
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: owner()(address)
  is: '0x24575925a38a60efb08189c83796e243c27147e2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x24575925a38a60efb08189c83796e243c27147e2'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x24575925a38a60efb08189c83796e243c27147e2'
  is: 38
  says: the owner has sent 38 transactions
  for:
  - notes
- id: owner-set
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: setCosigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x24575925a38a60efb08189c83796e243c27147e2'
  is: []
  says: a call from the owner to setCosigner succeeds at the block
  for:
  - action
  - evidence-2
- id: cosigner
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: getCosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no cosigner is set
  for:
  - evidence-3
  - what
- id: cosigner-slot
  storage: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  slot: '0x7a773b7a6a1a56c71d7c444f8c85789ff8084674fcb1b3c236aa236aec141e00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the stored cosigner word is zero
  for:
  - notes
- id: supply
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: totalSupply()(uint256)
  is: 2000
  says: 2,000 tokens exist
  for:
  - evidence-3
  - what
- id: max
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: getMaxMintableSupply()(uint256)
  is: 2000
  says: the cap is 2,000, so the supply is full
  for:
  - evidence-3
  - what
- id: stages
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: getNumberStages()(uint256)
  is: 3
  says: three mint stages are stored
  for:
  - what
- id: nostage
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  fn: getActiveStageFromTimestamp(uint256)(uint256)
  args:
  - 1794969479
  reverts_with: '0xe82a5329'
  says: no stage covers the block's time
  for:
  - what
- id: mint-reverts
  call: '0xe8f0635591190fb626f9d13c49b60626561ed145'
  data: '0xb971b4c40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x800113cb'
  says: a buyer's mint reverts at the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e8f06355, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This 44-byte EIP-1167 clone runs ERC721MInitializableV1_0_0 at 0x00000000b55a: a mint checks
    a stored cosigner''s signature, ECDSA first and then ERC-1271, and setCosigner and setup (both owner-only, owner
    a live EOA with nonce 38) set it and reopen the sale. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17).
    Dormant, not closed: no cosigner is set and all 2,000 tokens are minted, so no mint runs and a buyer''s mint
    reverts NoSupplyLeft; the owner can set a cosigner and open a new stage. A cosigner whose account takes real
    code without ERC-1271 then stops every buyer and authorized mint. The LESSONS 2026-12-11 ERC-1271 removal (0x3fcd8794)
    does not apply: this is Solady''s ecrecover-first helper, and a cosigner whose code answers ERC-1271 survives,
    which the card says. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints check a stored cosigner with ECDSA then ERC-1271; no cosigner is set and the cap is full, but the live owner can setCosigner and reopen with setup, and a cosigner with real code but no ERC-1271 then stops every mint."
  claims: "f269dd0bbcc323f2963c8eaf4661066f6af262421af71b96db539f893cc41795"
related: []
---

## What happens

Mints check a stored cosigner's signature, ECDSA first then ERC-1271, when one is set. No cosigner is set and all 2,000 tokens are minted, so no mint runs; the owner can set one and reopen the sale. A cosigner whose account takes real code without ERC-1271 then stops every buyer and authorized mint.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x00000000b55a1126458841cc756e565c50759484#code), in the implementation this address delegates to, checks the cosigner's signature with the ecrecover precompile first and an ERC-1271 call after.
- [setCosigner](https://etherscan.io/address/0x00000000b55a1126458841cc756e565c50759484#code), in the same code, is owner-only; the owner at the block is an account without code that can call it.
- [getCosigner](https://etherscan.io/address/0xe8f0635591190fb626f9d13c49b60626561ed145#readContract) returns zero, and the collection is minted to its 2,000 cap, so no signature is checked today.

## Reviewer notes

### Mechanism

mint (ERC721MInitializableV1_0_0.sol 122-129) and authorizedMint (138-147) call _mintInternal (410-425); line 421 checks the cosignature only when getCosigner() is not zero. assertValidCosign (Cosignable.sol 100-126) checks the signature against the stored cosigner with SignatureCheckerLib.isValidSignatureNow: for a 65-byte signature it calls the ecrecover precompile first (SignatureCheckerLib.sol 65-84) and, when that returns nothing, calls the signer with the ERC-1271 selector 0x1626ba7e (88-111); when both fail it reverts InvalidCosignSignature (125). Under EIP-8151 a cosigner with real code recovers nothing, so its signature counts only if that code answers ERC-1271. setCosigner (288-290, onlyOwner) replaces the key. This address is a 44-byte clone that pushes 0x00000000b55a1126458841cc756e565c50759484 and delegates every call to it, so the source and the state reads are that implementation's, through the proxy. At block 26,438,999 getCosigner is zero; owner 0x2457...47e2 has no code and nonce 38; totalSupply is 2,000 of a 2,000 cap and no stage covers the block's time, so a mint reverts NoSupplyLeft; setup (246-272, onlyOwner) rewrites the cap and stages, so the owner can reopen the sale; ownerMint (342-344) needs no cosignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is given all remaining gas before each staticcall to the precompile (SignatureCheckerLib.sol 49-56 and 68-76), so no gas figure is fixed in the code.
- Ruled out: an ERC-1271 path that keeps a cosigner with real code signing: SignatureCheckerLib asks ERC-1271 after ECDSA (65-111), so a cosigner whose new code answers it keeps signing; that fallback is why this is a notice.
- Ruled out: a signature another party holds and the contract checks later: the cosignature is checked in the same call that mints (line 422).
- Ruled out: a live signed path at the block: getCosigner returns zero and the storage slot is zero, and the supply is at its cap with no active stage, so no mint runs; the card says so.
- Ruled out: the path closed for good: the owner is an account without code with 38 transactions, and a call from it to setCosigner succeeds, so it can set a cosigner; setup lets it raise the cap and set stages again, so the sale is dormant, not closed.
- Ruled out: a direct unsigned mint for buyers: ownerMint (342-344) needs no signature but only the owner can call it; setting the cosigner to zero turns cosigning off for every mint.
- Ruled out: copies: the study counts one address with this code, and this card covers this address alone.
- Ruled out: project: no verified line and no chain read names the team that runs the collection, so it is left empty.
- Ruled out: a replay: the dossier lists none for this address, so no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
