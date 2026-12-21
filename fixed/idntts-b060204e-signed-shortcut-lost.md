---
id: idntts-b060204e-signed-shortcut-lost
format: 2
title: IDNTTS NFT holders whose accounts take real code can lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still approve or set an operator by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  name: IDNTTS
  code: verified
  code_url: https://etherscan.io/address/0xb060204e66bfc61e428d42a5aa58715051f3409c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb5ae615b9d90030d75a239372c818fa80395a60c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Approve marketplaces by calling approve or setApprovalForAll directly, or have the new code answer ERC-1271,
  before moving to real code.
evidence_level: source
checks:
- id: permit-signer
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: contracts/ERC721S/ERC721SLockablePermittable.sol
  lines:
  - 81
  - 86
  has: require(signer == ownerOfToken || isApprovedForAll(ownerOfToken, signer), "INVALID_SIGNER");
  says: permit accepts the signature through SignatureChecker and requires the signer to be the token's owner or
    operator
  for:
  - evidence-1
  - what
  - whose
- id: permitall
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: contracts/ERC721S/ERC721SLockablePermittable.sol
  lines:
  - 122
  - 130
  has: _operatorApprovals[signer][operator] = true;
  says: permitAll sets an operator for the signer once its signature is accepted
  for:
  - evidence-1
  - what
- id: checker-ecdsa
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: the signature is first recovered with ECDSA and accepted when it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: checker-1271
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 38
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer is asked through ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: contracts/ERC721S/ERC721S.sol
  lines:
  - 59
  - 62
  has: 'require(msg.sender == owner || _operatorApprovals[owner][msg.sender], "ERC721S: Not authorized to approve");'
  says: the owner or an operator can approve a token by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approveall
  source: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  file: contracts/ERC721S/ERC721S.sol
  lines:
  - 66
  - 67
  has: _operatorApprovals[msg.sender][operator] = approved;
  says: a holder can set an operator by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb060204e66bfc61e428d42a5aa58715051f3409c'
  fn: totalSupply()(uint256)
  is: '10000'
  says: 10,000 tokens are held by their owners at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b060204e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDNTTS (verified): permit and permitAll use OpenZeppelin 4.5 SignatureChecker, ECDSA first, then
    ERC-1271 only if that fails, so a migrated holder keeps them only if its new code answers ERC-1271 (LESSONS
    2026-12-09, reader-27). approve and setApprovalForAll stay direct; a locked token moves only by its unlocker
    anyway. 10,000 minted, no proxy, no fixed gas. Migration notice under PQ-19, INFORMATIONAL (re-rated from the
    study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ 4.5 SignatureChecker (30-38) tries ECDSA before ERC-1271; permit/permitAll (81-86, 122-130) need it; direct approve/setApprovalForAll (ERC721S.sol 59-67); only a deadline guard."
  claims: "67a01a7960d1177974d193208953ce52e6eb13748bd46ebc7a82694eb6dc6c29"
related: []
---

## What happens

This IDNTTS NFT collection lets holders approve a spender or an operator by a signed permit, checked with ECDSA first. A holder whose account takes real code then counts only if its new code answers ERC-1271; an EIP-7702 delegation keeps working, and direct approvals stay open.

## Evidence

- [permit and permitAll](https://etherscan.io/address/0xb060204e66bfc61e428d42a5aa58715051f3409c#code) check the holder's signature with ECDSA first and fall back to ERC-1271; approve and setApprovalForAll need none.

## Reviewer notes

### Mechanism

permit (ERC721SLockablePermittable.sol lines 59-92) builds an EIP-712 digest and requires SignatureChecker.isValidSignatureNow(signer, digest, sig) (line 81), then that signer is the token's owner or its operator (line 86), and sets the token approval. permitAll (lines 103-133) does the same and sets _operatorApprovals[signer][operator] (line 130). SignatureChecker is OpenZeppelin 4.5: it calls ECDSA.tryRecover (line 30) and accepts when the recovered address equals the signer; otherwise it staticcalls isValidSignature on the signer (lines 35-38). Under EIP-8151 a signer with real code no longer recovers, so it counts only if its code answers ERC-1271. ERC721S approve (lines 59-64) lets the owner or an operator approve directly, and setApprovalForAll (lines 66-69) sets an operator for msg.sender. All 10,000 tokens are minted; revealState is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through ERC-1271: OpenZeppelin 4.5 tries ECDSA first and asks ERC-1271 only when the recovery does not match, so a holder whose new code does not answer ERC-1271 loses the permit; the 1626ba7e selector is in the code (the fallback).
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover with all remaining gas, no fixed amount; no replay is listed for this code.
- Ruled out: a locked token: ERC721SLockable.approve refuses a locked token while permit does not check the lock, but a transfer of a locked token still needs its unlocker, so permit adds nothing a holder needs there.
- Ruled out: copies: the dossier lists no other address running this code; the address is not a proxy and holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
