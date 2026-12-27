---
id: redeemableerc721-45cda89a-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed permit redemption
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder with real code; that holder still redeems or approves
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  name: RedeemableERC721
  code: verified
  code_url: https://etherscan.io/address/0x45cda89a8d9e8e5a1006b3314dc011d3213f5580#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to redeem with a direct call, not a signed permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/CustomERC721.sol
  line: 57
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/CustomERC721.sol
  lines:
  - 58
  - 60
  has: signer == owner || isApprovedForAll(owner, signer)
  says: the recovered address must be the token's holder or an operator the holder approved
  for:
  - evidence-1
  - justification
  - what
- id: redeem-permit
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/RedeemableERC721.sol
  lines:
  - 50
  - 53
  has: permit(msg.sender, tokenId, deadline, signature);
  says: redeemWithPermit approves the caller from the holder's permit, then burns the token
  for:
  - what
- id: batch-transfer
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/CustomERC721.sol
  lines:
  - 82
  - 85
  has: safeTransferFrom(from, to, tokenIds[i]);
  says: batchPermitAndTransfer moves tokens after a permit when the caller is not yet authorized
  for:
  - what
- id: redeem-direct
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/RedeemableERC721.sol
  lines:
  - 31
  - 33
  has: function redeem(uint256 tokenId) external {
  says: redeem burns a token by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/RedeemableERC721.sol
  lines:
  - 77
  - 81
  has: _isAuthorized(owner, msg.sender, tokenId)
  says: the direct redeem accepts the holder or an approved caller
  for:
  - action
  - evidence-2
  - what
- id: none-minted
  call: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  fn: nextTokenId()(uint256)
  is: 0
  says: no token has been minted at the block
  for:
  - what
- id: mint
  source: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  file: src/CustomERC721.sol
  line: 101
  has: function safeMint(address to) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  fn: owner()(address)
  is: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  nonce: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  min: 469
  says: the owner has sent transactions and is a live key
  for:
  - what
- id: window-open
  call: '0x45cda89a8d9e8e5a1006b3314dc011d3213f5580'
  fn: isRedemptionOpen()(bool)
  is: true
  says: the redemption window is open at the block
  for:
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
- who: r-45cda89a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RedeemableERC721 (QEST Founders Keys). Its permit accepts only the holder''s or an operator''s ECDSA
    signature; redeem, approve and transfer stay open by direct call. So the root issue is a lost signed shortcut
    (PQ-19), not a stored signer: moved, INFORMATIONAL. No token is minted yet, but the owner is a live key and
    the redemption window is open. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's or operator's ECDSA signature; redeem and approve stay open; nothing minted, owner live and window open, as the card says."
  claims: "739b8c054ffceb8da64b1dab802937234b96684bc09a7698d72ca5850ded1c06"
related: []
---

## What happens

This NFT lets anyone redeem or move a token with its holder's ECDSA permit. A holder whose account takes real code loses that permit and still redeems directly; an EIP-7702 delegation keeps working. No token is minted yet; the owner can still mint, and redemption is open.

## Evidence

- [permit](https://etherscan.io/address/0x45cda89a8d9e8e5a1006b3314dc011d3213f5580#code) recovers the signer with ECDSA and requires it to be the token's holder or its operator.
- [redeem](https://etherscan.io/address/0x45cda89a8d9e8e5a1006b3314dc011d3213f5580#code) burns a token for its holder or an approved caller, with no signature.

## Reviewer notes

### Mechanism

permit (CustomERC721, lines 38-65) hashes an EIP-712 Permit and calls ECDSA.recover (line 57); the recovered address must equal ownerOf(tokenId) or be an approved operator (lines 58-60), and then msg.sender's spender is approved. redeemWithPermit and redeemBatchWithPermit (RedeemableERC721, lines 45-71) call permit only when the caller is not already authorized, then burn through _redeem. batchPermitAndTransfer (CustomERC721, lines 67-87) does the same before safeTransferFrom. _redeem (lines 73-85) needs the redemption window open and the caller to be the holder or approved; redeem (lines 31-33) lets the holder call it directly. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed path is lost; the direct redeem, approve and transfer stay. At the block nextTokenId is 0, so no token exists; the owner, an EOA with nonce 469, can mint with safeMint or safeMintBatch. The redemption window is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses only ECDSA.recover (line 57), with no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin's ECDSA library, which forwards all gas; nothing fails with nobody migrating.
- Ruled out: a closed path: no token is minted yet, but the owner is a live EOA that can mint, and the redemption window is open.
- Ruled out: the old note's 'Referral ... SmartWalletOwner' description: it describes other code; this address runs a redeemable ERC-721 with a holder permit, not a stored signer that can be rotated.
- Ruled out: a signature another party holds and relies on later: the permit is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
