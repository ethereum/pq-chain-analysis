---
id: basednft-9d4ccb27-rotate-signer-before-migrating
format: 2
title: NFT pass allowlist mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint signer moves its account to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  name: BasedNFT
  code: verified
  code_url: https://etherscan.io/address/0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8151cedc4193a60991fa369af7e26c86bb59c1a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Replace the mint signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  file: contracts/BasedNFT.sol
  lines:
  - 188
  - 191
  has: address recoveredSigner = ECDSA.recover(digest, signature_);
  says: the mint request is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  file: contracts/BasedNFT.sol
  lines:
  - 79
  - 81
  has: if (request_.account != msg.sender) {
  says: the signed request's account must be the caller
  for:
  - what
  - whose
- id: mintto
  source: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  file: contracts/BasedNFT.sol
  line: 102
  has: _callMint(request_.account, amount_);
  says: the signed mint goes to the requesting account
  for:
  - whose
- id: setsigner
  source: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  file: contracts/BasedNFT.sol
  lines:
  - 117
  - 120
  has: _requireCallerIsContractOwner();
  says: setSigner lets the contract owner replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: setmax
  source: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  file: contracts/Supply.sol
  lines:
  - 14
  - 17
  has: _maxSupply = maxSupply_;
  says: setMaxSupply lets the contract owner change the supply cap
  for:
  - evidence-2
  - what
- id: signerval
  call: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  fn: signer()(address)
  is: '0x30fd5f2b61598075ca4d22b82b292205e98597de'
  says: the stored mint signer at the block
  for:
  - what
- id: owner
  call: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  fn: owner()(address)
  is: '0xd8151cedc4193a60991fa369af7e26c86bb59c1a'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xd8151cedc4193a60991fa369af7e26c86bb59c1a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  fn: totalSupply()(uint256)
  is: '2000'
  says: 2,000 passes are minted
  for:
  - evidence-2
  - what
- id: max
  call: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  fn: maxSupply()(uint256)
  is: '2000'
  says: the cap is 2,000, so it is reached
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271oz
  bytecode: '0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d4ccb27, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedNFT (BasedVC NFT Pass, verified): stagedMint runs only when whenAuthorized''s ECDSA recovery
    matches the stored signer 0x30fd... (no code), with no ERC-1271 selector in either form. The owner (no code,
    nonce 10) can replace it with setSigner. Minting is dormant at the block (unpaused at stage 1, but 2,000 of
    2,000 minted), and the owner can raise the cap with setMaxSupply, so the card states the dormancy. Migration
    notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BasedNFT.sol 188-191 ECDSA.recover vs signer; setSigner/setMaxSupply owner-only; owner EOA nonce 10; supply 2000 = cap (dormant), paused false, stage 1 Whitelist read on node"
  claims: "039a5e3d2d68804032214aa63708488e5fb3fe050f2489ae7ef7a0643001b48f"
related: []
---

## What happens

This NFT pass mints to allowlisted callers only with a request signed by one stored key, checked with ECDSA. Minting is dormant: all 2,000 passes exist, and the owner can raise the cap. If the signer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [whenAuthorized](https://etherscan.io/address/0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7#code) recovers the request's signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner and setMaxSupply](https://etherscan.io/address/0x9d4ccb27e285a9d1d8a7c3dbe4b7d8a1945229c7#code) let the owner, an account without code, replace the key and raise the reached cap.

## Reviewer notes

### Mechanism

stagedMint (BasedNFT.sol lines 73-103) runs whenNotPaused and whenAuthorized. whenAuthorized (lines 182-193) hashes the MintRequest (account, stage, mintLimit) with EIP-712, recovers it with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271) and reverts unless the result equals the stored signer (line 33). stagedMint then requires the request's account to be the caller and the stage to match, and mints through _callMint, which requires totalSupply + amount <= maxSupply (Supply.sol line 26). At the block the contract is not paused, stage is 1 (Whitelist), signer is 0x30fd5f2b61598075ca4d22b82b292205e98597de (an account without code, nonce 6), and totalSupply equals maxSupply at 2,000, so no mint passes until the owner calls setMaxSupply (Supply.sol lines 14-17). The owner 0xd8151cedc4193a60991fa369af7e26c86bb59c1a has no code and nonce 10, so it can call setSigner (lines 117-120) and setMaxSupply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has neither 0x1626ba7e nor 0x0b135d3f nor the legacy 0x20c13b0b.
- Ruled out: a closed path: the supply cap is reached, but the owner is a live account without code and setMaxSupply can raise the cap, so the signed path can reopen.
- Ruled out: a direct path for the signer's holder: ownerMint (OwnerMint.sol) mints without a signature, but only for the contract owner, a different address from the signer; it does not let the signer key act.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through Solidity's ecrecover; the dossier lists no replays and no fixed gas amount.
- Ruled out: copies: the dossier lists none; the code family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
