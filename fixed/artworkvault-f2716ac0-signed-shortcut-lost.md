---
id: artworkvault-f2716ac0-signed-shortcut-lost
format: 2
title: Artwork holders whose accounts take real code lose signed custody requests
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses the signed request; the direct call stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  name: ArtworkVault
  code: verified
  code_url: https://etherscan.io/address/0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell future holders to call authorizePickup or requestRedemption directly, not sign, once their account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  file: contracts/ArtworkVault.sol
  lines:
  - 203
  - 204
  has: if (signer != holder) revert InvalidHolderSignature();
  says: the consent signature is recovered with ECDSA and must come from the token's holder
  for:
  - evidence-1
  - justification
  - what
- id: sig-pickup
  source: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  file: contracts/ArtworkVault.sol
  lines:
  - 117
  - 122
  has: _consumeHolderConsent(tokenId, Custody.PickupAuthorized, deadline, holderSig);
  says: the custody key freezes a token for pickup only with the holder's signed consent
  for:
  - what
- id: direct-pickup
  source: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  file: contracts/ArtworkVault.sol
  lines:
  - 102
  - 105
  has: _transition(tokenId, Custody.Vaulted, Custody.PickupAuthorized);
  says: authorizePickup makes the same transition when the holder calls it, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-redeem
  source: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  file: contracts/ArtworkVault.sol
  lines:
  - 108
  - 111
  has: _transition(tokenId, Custody.Vaulted, Custody.RedeemRequested);
  says: requestRedemption makes the shipping transition when the holder calls it, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self-service
  source: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  file: contracts/ArtworkVault.sol
  line: 103
  has: if (ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
  says: the requests belong to each token's holder
  for:
  - whose
- id: next-id
  call: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  fn: nextTokenId()(uint256)
  is: 3
  says: two tokens have been minted
  for:
  - what
- id: holder-1
  call: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xC2A8EfEC89B6cb39bF6fc30000F16ce998844395'
  says: token 1 is held by 0xc2a8…4395
  for:
  - what
  - whose
- id: holder-2
  call: '0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x309144d1595c3Ad2651EEB935ce177A232C217F2'
  says: token 2 is held by 0x3091…17f2
  for:
  - what
- id: code-1
  code: '0xc2a8efec89b6cb39bf6fc30000f16ce998844395'
  is: contract
  says: token 1's holder has real code
  for:
  - what
- id: code-2
  code: '0x309144d1595c3ad2651eeb935ce177a232c217f2'
  is: contract
  says: token 2's holder has real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2716ac0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: both current holders are contracts with no call to authorizePickup/requestRedemption
    or generic execute; the card should say they must first transfer the token to an account that can call, or address
    only future holders; what-3/key-state: both current holders already have code and never could sign, so nothing
    changes for them; the card should say the notice concerns only future EOA holders (the card was edited after
    this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ArtworkVault: the custody key can freeze an artwork NFT for pickup or shipping when its holder signs
    consent with ECDSA; the recovered address is compared with the token''s holder, not a stored key, and the holder
    can make the same request directly with authorizePickup or requestRedemption. Moved to signed-shortcut-lost:
    PQ-19, INFORMATIONAL. The old claim that grantRole/revokeRole replaces a signer was wrong: roles only gate who
    submits. The refuter objected that both current holders are contracts that never sign and cannot make the direct
    calls, so the action did not fit them: I reworded the holder sentence and the action to address future holders;
    no other change.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _consumeHolderConsent recovers with ECDSA and requires the token's holder (ArtworkVault.sol:203-204), no ERC-1271; authorizePickup and requestRedemption are the holder's direct twins; both holders have code"
  claims: "0f475e41268fe98587cb22fb12211b57a87b66df8f65296c06b04041f8ed3093"
related: []
---

## What happens

The custody key can freeze an artwork NFT for pickup or shipping if its holder signs consent with ECDSA. A holder whose account takes real code cannot sign but can make the request directly; an EIP-7702 delegation still signs. Both current holders already have real code: this is for future holders.

## Evidence

- [_consumeHolderConsent](https://etherscan.io/address/0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba#code) recovers the signer with ECDSA and requires it to be the token's holder.
- [authorizePickup and requestRedemption](https://etherscan.io/address/0xf2716ac0d7c58574b8f0e61025ef0cf678e4adba#code) let the holder make the same transitions by calling directly.

## Reviewer notes

### Mechanism

authorizePickupWithSig and requestRedemptionWithSig (lines 117-132, CUSTODY_ROLE only) call _consumeHolderConsent (lines 195-205): it checks the deadline, builds the EIP-712 CustodyAction hash with the per-token nonce, recovers the signer with OpenZeppelin ECDSA.recover and reverts unless it equals ownerOf(tokenId). Then _transition moves Vaulted to PickupAuthorized or RedeemRequested. authorizePickup (102-105) and requestRedemption (108-111) do the same transitions when msg.sender is the holder, with no signature. The recovered address is the token holder, not a stored key: the earlier claim of a rotatable signer (grantRole/revokeRole) is wrong; roles only gate who submits the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored, rotatable signer: the recovered address is compared with ownerOf(tokenId) (line 204), not with a role holder; roles only gate the submitter.
- Ruled out: an ERC-1271 path for holders with code: _consumeHolderConsent has none (lines 195-205); the direct calls cover them.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through Solidity's ecrecover, which forwards all gas.
- Ruled out: funds at stake: the address holds no ETH or priced tokens; it is the NFT contract itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
