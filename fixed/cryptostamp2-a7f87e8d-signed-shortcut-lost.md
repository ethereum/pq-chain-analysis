---
id: cryptostamp2-a7f87e8d-signed-shortcut-lost
format: 2
title: Crypto stamp 2 holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still transfer the stamp directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  name: Cryptostamp2
  code: verified
  code_url: https://etherscan.io/address/0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Tell stamp holders to move stamps with safeTransferFrom, not signed transfers, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 1955
  has: ERC721SimpleMapsURI("Crypto stamp Edition 2", "CS2",
  says: the token's name is Crypto stamp Edition 2
  for:
  - what
- id: owner
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 2290
  has: address currentOwner = ownerOf(_tokenId);
  says: signedTransfer takes the stamp's current owner as the expected signer
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 2312
  has: address signer = ECDSA.recover(hash, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 2313
  has: require(signer == _currentOwner, "Signature needs to match parameters, nonce, and current owner.");
  says: the recovered signer must be the stamp's current owner, else the transfer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: move
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  lines:
  - 2316
  - 2317
  has: _safeTransfer(_currentOwner, _to, _tokenId, "");
  says: after the match the owner's nonce goes up and the stamp moves to the recipient
  for:
  - what
- id: nohook
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 1539
  has: function _beforeTokenTransfer(address from, address to, uint256 tokenId) internal virtual { }
  says: the transfer hook is empty, so no pause or window guards a transfer
  for:
  - what
- id: direct
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 1316
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: safeTransferFrom moves a stamp on the caller's own authority, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 1356
  has: return (spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender));
  says: the caller is authorised when it is the owner, the approved address or an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintgate
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 2093
  has: require(publicMintingAllowed(), "Public minting needs to be allowed.");
  says: the mint-and-transfer variants need public minting to be allowed
  for:
  - what
- id: mintflag
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  line: 2227
  has: return (!mintingFinished() && allowPublicMinting);
  says: public minting is allowed while minting is unfinished and the flag is set
  for:
  - what
- id: minted
  call: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  fn: mintedSupply()(uint256)
  is: 23971
  says: 23,971 stamps exist at the block, so signedTransfer can run
  for:
  - what
- id: final
  call: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  fn: totalSupply()(uint256)
  is: 240000
  says: the final supply the minting stops at
  for:
  - what
- id: public
  call: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  fn: publicMintingAllowed()(bool)
  is: false
  says: public minting is off at the block, so the mint-and-transfer variants cannot run
  for:
  - what
- id: creator
  call: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  fn: createControl()(address)
  is: '0x4ed803e557f5406218cac770fd8369819b0821ba'
  says: the account that can turn public minting on or off
  for:
  - what
- id: creatorcode
  code: '0x4ed803e557f5406218cac770fd8369819b0821ba'
  is: contract
  bytes: 4212
  says: the account that can switch public minting back on is a contract
  for:
  - what
- id: enable
  source: '0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b'
  file: Cryptostamp2.sol
  lines:
  - 2204
  - 2209
  has: allowPublicMinting = true;
  says: createControl can switch public minting back on with enablePublicMinting
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7f87e8d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Crypto stamp 2: signedTransfer and signedTransferWithOperator move a stamp on an ECDSA signature
    of its current owner, while safeTransferFrom does the same act directly, so a holder whose account takes real
    code loses the signed transfer and keeps the direct one; PQ-19 INFORMATIONAL. Live: 23,971 of 240,000 stamps
    minted; the mint-and-transfer variants are dormant while public minting is off, which createControl can switch
    on. Corrections after the card check: dropped the 2020 transaction bullet, since its log check did not tie the
    events to that transaction, and an unbacked note about dataRoot. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedTransfer recovers with ECDSA only and requires the current owner (Cryptostamp2.sol:2312-2313); safeTransferFrom stays open to the owner (1316, 1356); live/dormant state read at the block"
  claims: "016ac1c012a2d44c78ad286a53cecdfa125dc8690f84a3955379480253e6973e"
related: []
---

## What happens

Crypto stamp Edition 2 lets anyone move one of its 23,971 stamps with the holder's ECDSA signature; no pause guards it. A holder whose account takes real code loses that; an EIP-7702 delegation keeps working, and a direct transfer still works. Signed minting is switched off.

## Evidence

- [signedTransfer](https://etherscan.io/address/0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b#code) recovers the signer with ECDSA and requires it to be the stamp's current owner.
- [safeTransferFrom](https://etherscan.io/address/0xa7f87e8d193e29bf1ed050fdd511b79fe0264d8b#code) lets the owner or an approved account move a stamp without a signature.

## Reviewer notes

### Mechanism

signedTransfer (lines 2287-2294) reads the stamp's current owner and hashes this contract, the selector, owner, recipient, token id and the owner's signedTransferNonce. signedTransferWithOperator (2298-2305) signs msg.sender as operator instead of the recipient. Both call _signedTransferInternal (2308-2318): EIP-191 hash, OpenZeppelin 3.x ECDSA.recover (raw ecrecover, line 1841, all gas forwarded), require signer == current owner (2313), bump the nonce, _safeTransfer. No ERC-1271 branch, no SignatureChecker. The two MintProof variants (2322-2336) first call createWithProof, which needs publicMintingAllowed() (2093): minting not finished and allowPublicMinting set; createControl can set it again with enablePublicMinting (2204-2211). _beforeTokenTransfer is empty (1539), so no pause guards signedTransfer; it needs only an existing stamp. Direct twin: transferFrom and safeTransferFrom (1281-1318) for the owner, the approved address or an operator (1353-1357). At block 26,438,999: 23,971 stamps minted of a final supply of 240,000, so signedTransfer and signedTransferWithOperator are live; publicMintingAllowed() is false, so the two mint-and-transfer variants are dormant. createControl (0x4ed8...21ba, a contract of 4,212 bytes) can switch public minting back on with enablePublicMinting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _signedTransferInternal recovers with ECDSA only (lines 2311-2313) and the source has no isValidSignature.
- Ruled out: a stored signer key (PQ-17): the recovered address is compared with the stamp's current owner (lines 2290, 2313), not with createControl or tokenAssignmentControl.
- Ruled out: a failure with nobody migrating (PQ-14, PQ-18): the recovery is Solidity's ecrecover with all gas forwarded (line 1841) and the dossier lists no replay.
- Ruled out: a locked stamp (PQ-16): the holder, an approved address or an operator can call transferFrom or safeTransferFrom directly (lines 1281-1318).
- Ruled out: an implementation used only through proxies: the dossier lists no proxy of this code and no copies; the address itself holds the stamps and is called directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
