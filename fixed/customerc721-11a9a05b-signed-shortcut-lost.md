---
id: customerc721-11a9a05b-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code can no longer sign permits
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approving and transferring by direct call
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11a9a05b340385d788f407177755eabd325e66af'
  name: CustomERC721
  code: verified
  code_url: https://etherscan.io/address/0x11a9a05b340385d788f407177755eabd325e66af#code
  copies: 23
  family: b7d3b558fbdf2c37140a9066549848af
  upgradeable: 'no'
  admin: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have holders who move their accounts to real code approve or transfer by direct call; their signed permits
  stop counting.
evidence_level: source
checks:
- id: recover
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: ERC721NoEnumNoCustomURI.sol
  line: 57
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: ERC721NoEnumNoCustomURI.sol
  lines:
  - 58
  - 61
  has: signer == owner || isApprovedForAll(owner, signer)
  says: the recovered signer must be the token's holder or an operator of the holder
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: ERC721NoEnumNoCustomURI.sol
  line: 44
  has: 'require(block.timestamp <= deadline, "ERC721Permit: expired");'
  says: each permit carries its own deadline
  for:
  - what
- id: nonce
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: ERC721NoEnumNoCustomURI.sol
  lines:
  - 63
  - 64
  has: _tokenNonces[tokenId]++;
  says: a used permit bumps the token's nonce and then sets the approval
  for:
  - what
- id: batch
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: ERC721NoEnumNoCustomURI.sol
  lines:
  - 79
  - 82
  has: permit(msg.sender, tokenIds[i], deadlines[i], signatures[i]);
  says: batchPermitAndTransfer runs a permit for the caller and then transfers each token
  for:
  - evidence-2
  - what
- id: no-pause
  selector: '0x11a9a05b340385d788f407177755eabd325e66af'
  fn: paused()
  absent: true
  says: the contract has no pause switch
  for:
  - what
- id: approve-direct
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 93
  - 94
  has: _approve(to, tokenId, _msgSender());
  says: the holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x11a9a05b340385d788f407177755eabd325e66af'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 167
  has: (owner == spender || isApprovedForAll(owner, spender) || _getApproved(tokenId) == spender);
  says: the holder, an operator or the approved address can transfer by direct call
  for:
  - action
  - justification
  - what
- id: batch-tx
  tx: '0xa0c9cfd6008dec86feb08f2d0c5dbb48197396d4025d1bf08b28b4c2adf39356'
  to: '0x11a9a05b340385d788f407177755eabd325e66af'
  ok: true
  says: a batchPermitAndTransfer call to this contract succeeded on 2026-08-11
  for:
  - evidence-2
  - what
- id: holder-bal
  call: '0x11a9a05b340385d788f407177755eabd325e66af'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1702eD8cD090DeC6EF63FDc33c0b9bEd8769ED23'
  is: '39'
  says: a user account holds 39 of the collection's tokens
  for:
  - whose
- id: holder-0
  call: '0x11a9a05b340385d788f407177755eabd325e66af'
  fn: ownerOf(uint256)(address)
  args:
  - '0'
  is: '0x1702eD8cD090DeC6EF63FDc33c0b9bEd8769ED23'
  says: token 0 belongs to that user account
  for:
  - whose
- id: minted
  call: '0x11a9a05b340385d788f407177755eabd325e66af'
  fn: nextTokenId()(uint256)
  is: '42'
  says: 42 tokens have been minted
  for:
  - notes
- id: owner
  call: '0x11a9a05b340385d788f407177755eabd325e66af'
  fn: owner()(address)
  is: '0x46382b95147fFCB6BC534BB7520CC5A0bCFB4bFe'
  says: the collection's owner is 0x4638…4bFe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11a9a05b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CustomERC721 collection (''Test User 14 Collection''): permit accepts only an ECDSA signature from
    the holder or an operator, with no ERC-1271 path and no pause; approve and transfer still work directly. Confirmed
    INFORMATIONAL PQ-19, live. The main holder has used its tokens only through permits. The refuter agreed; it
    found no permit or transfer in the 90 days to the block, against the row''s 84 calls, which likely count all
    23 copies.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA only and must match holder or operator (lines 57-61); approve and transferFrom stay direct; live, no pause; tx 0xa0c9 from owner moves tokens 19, 18 of 0x1702"
  claims: "207c2f48e7185f41c574b0fd4b53e8c71c9ceef74c1aa0991adecf23c24eb595"
related: []
---

## What happens

Holders or operators of this NFT collection approve spenders by ECDSA permit, which its batch transfer also uses. It is live: no pause, only per-permit deadline and nonce. A holder moving to real code loses permits but can still approve or transfer directly; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x11a9a05b340385d788f407177755eabd325e66af#code) recovers the signer with ECDSA and requires the token's holder or an operator of the holder.
- The owner [moved two tokens](https://etherscan.io/tx/0xa0c9cfd6008dec86feb08f2d0c5dbb48197396d4025d1bf08b28b4c2adf39356) with the holder's signed permits in one batch call.

## Reviewer notes

### Mechanism

permit (lines 38-65) rejects an expired deadline, hashes Permit(spender, tokenId, nonce, deadline) under EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, all gas forwarded) and requires it to be ownerOf(tokenId) or an operator approved for all by that holder; it then bumps the token's nonce and sets the approval. batchPermitAndTransfer (lines 67-83) calls permit with msg.sender as spender for each token, then safeTransferFrom(from, to). The token's nonce also rises on every transfer (_update, lines 131-141). The same acts are open by direct call through OpenZeppelin ERC721: approve (lines 93-94) and setApprovalForAll by the holder or operator, transferFrom/safeTransferFrom by the holder, an operator or the approved address (_isAuthorized, line 167). At block 26,438,999 nextTokenId is 42; 0x1702…ED23 (no code, nonce 0, so it has only signed) holds 39 tokens and token 0; the owner is EOA 0x4638…4bFe. Tx 0xa0c9…9356 (2026-08-11) is batchPermitAndTransfer from the owner moving tokens 19 and 18 from 0x1702…ED23 with its signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: An ERC-1271 path for a holder with code: permit and ECDSA.recover have none (lines 57-61).
- Ruled out: Breaking by itself under the change: ECDSA.recover calls ecrecover with all gas forwarded (ECDSA.sol line 148), and the dossier lists no replay of this code.
- Ruled out: A pause or other switch on the signed path: the contract has no paused() and permit reads only the deadline, the owner, the operator flag and the nonce (lines 44-63).
- Ruled out: Other copies: the family has 23 addresses with the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
