---
id: socialfeeregistry-331f75d8-rotate-signer-before-migrating
format: 2
title: Fee registry's attestation signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  name: SocialFeeRegistry
  code: verified
  code_url: https://etherscan.io/address/0x331f75d8858ba31105182626eb2d0cb4612a3ca0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x569d590b7f3ce6ed9073ca7abc8a9c475a7a2fb2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the platform signer with setSocialSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 149
  has: if (_recover(d, sig) != socialSigner) revert BadAttestation();
  says: claim accepts only an attestation that recovers to the stored socialSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 210
  has: return ecrecover(d, v, r, s);
  says: the attestation is recovered with the ecrecover precompile, with no other way to ask a signer with code
  for:
  - evidence-1
  - justification
  - what
- id: sweep
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  lines:
  - 150
  - 151
  has: uint256 n = _sweep(handleId, wallet, MAX_SWEEP);
  says: a valid claim sweeps the handle's fees and NFTs to the attested wallet and binds it
  for:
  - what
  - whose
- id: setter
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 95
  has: function setSocialSigner(address s) external onlyOwner { socialSigner = s;
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 67
  has: modifier onlyOwner() { if (msg.sender != owner) revert NotOwner(); _; }
  says: owner functions check only the caller
  for:
  - evidence-1
  - justification
- id: forcebind
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  lines:
  - 106
  - 108
  has: boundWallet[handleId] = wallet;
  says: the owner binds a handle to a wallet without a signature
  for:
  - what
- id: platform
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 33
  has: address public socialSigner;    // platform key attesting handle -> wallet
  says: the signer is the platform's own key
  for:
  - action
- id: owner
  call: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  fn: owner()(address)
  is: '0x569d590b7f3ce6ed9073ca7abc8a9c475a7a2fb2'
  says: the owner that can replace the signer
  for:
  - action
  - justification
- id: owner-code
  code: '0x569d590b7f3ce6ed9073ca7abc8a9c475a7a2fb2'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, able to call
  for:
  - action
  - justification
- id: signer
  call: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  fn: socialSigner()(address)
  is: '0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a'
  says: the signer key is set
  for:
  - what
- id: signer-code
  code: '0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a'
  is: empty
  says: the signer key has no code today, so its signatures recover
  for:
  - justification
- id: nftbal
  call: '0xf4a74363f82025d2134320b4dd138278c96a7e7c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  is: 7
  says: the registry holds 7 creator-fee NFTs waiting for their handles' owners
  for:
  - what
  - whose
- id: nftaddr
  call: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  fn: nft()(address)
  is: '0xf4a74363f82025d2134320b4dd138278c96a7e7c'
  says: the creator-fee NFT contract this registry holds
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-331f75d8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): claim checks the platform attestation by ecrecover against
    socialSigner, which the owner replaces with setSocialSigner; forceBind is a signature-free path. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: claim (SocialFeeRegistry.sol:149,210) accepts only ecrecover == stored socialSigner; setSocialSigner (line 95, onlyOwner) rotates it. Signer is set, with no code and nonce 0; the owner is live; no duplicate."
  claims: "b6c2e33b0f6f49c23c37a7fe9a171e6d39c46385a92ad60ce7caeef3a656eeee"
related: []
---

## What happens

This registry holds creator-fee NFTs for X handles and hands them, with their fees, to a wallet when a stored platform key signs that the handle belongs to it. If that key's account takes real code, claims are refused; an EIP-7702 delegation keeps working. The owner can still bind a handle directly.

## Evidence

- [claim](https://etherscan.io/address/0x331f75d8858ba31105182626eb2d0cb4612a3ca0#code) recovers the attestation with ecrecover and requires the stored socialSigner; setSocialSigner (owner only) replaces it.

## Reviewer notes

### Mechanism

claim (lines 142-154) builds an EIP-712 digest of (handleId, wallet, deadline), recovers it with _recover (lines 197-211, plain ecrecover after low-s and v checks) and reverts BadAttestation unless the result equals the stored socialSigner. It then sweeps up to 64 of the handle's pools to the attested wallet (claimCreatorFees and the NFT transfer) and binds the wallet. setSocialSigner (line 95, onlyOwner) replaces the key. forceBind (lines 106-111, onlyOwner) binds a handle to a wallet without any signature, after which the bound wallet sweeps by direct call (sweepBound, sweepBoundPools). At block 26,438,999 the signer is 0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a (no code, nonce 0, signs off chain), the owner is 0x569d590b7f3ce6ed9073ca7abc8a9c475a7a2fb2 (an EOA with an EIP-7702 delegation, nonce 460), no pending owner, and the registry holds 7 CreatorFeeNFTs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: _recover (lines 197-211) only calls ecrecover.
- Ruled out: a closed path: socialSigner is set and the owner is a live account at the block (call and code checks).
- Ruled out: a direct path: forceBind lets the owner bind a handle without a signature (lines 106-111); the card says so.
- Ruled out: a fault from the change by itself: the recovery forwards all gas (no fixed gas amount in _recover), so nothing breaks unless the signer moves to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
