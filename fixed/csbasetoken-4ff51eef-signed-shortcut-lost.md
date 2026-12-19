---
id: csbasetoken-4ff51eef-signed-shortcut-lost
format: 2
title: Stamp holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still transfer the stamp directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  name: CSBaseToken
  code: verified
  code_url: https://etherscan.io/address/0x4ff51eefec7d17aa64d4295760c940ec364d5ad0#code
  copies: 2
  family: 9a98db8096ba518b05caf0fb21c6bbd9
  upgradeable: 'no'
  admin: '0xcb8f4e71125373a6f22e3104511331e921d880a0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell stamp holders to move stamps with transferFrom, not signedTransfer, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  file: CSBaseToken.sol
  lines:
  - 5218
  - 5222
  has: ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(data), _signature) ==
  says: signedTransfer recovers the signer with ECDSA and requires it to equal the current owner, else reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ownerread
  source: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  file: CSBaseToken.sol
  line: 5207
  has: address currentOwner = ownerOf(_tokenId);
  says: the address compared with the signer is the stamp's current owner
  for:
  - evidence-1
- id: direct
  source: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  file: CSBaseToken.sol
  lines:
  - 3736
  - 3745
  has: address previousOwner = _update(to, tokenId, _msgSender());
  says: transferFrom moves a stamp on the caller's own authority, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  file: CSBaseToken.sol
  lines:
  - 3785
  - 3789
  has: (owner == spender || isApprovedForAll(owner, spender) || _getApproved(tokenId) == spender);
  says: the caller is authorised when it is the owner, an operator or the approved address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x568dcf6d0d86de0da541c07ba25979daaf7d186b9708fef6bf01d34da9ad411a'
  to: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  ok: true
  says: a signedTransfer call to this contract succeeded at block 26,334,056
  for:
  - evidence-3
  - what
- id: owner190
  call: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  fn: ownerOf(uint256)(address)
  args:
  - 190
  is: '0x5d786f0d894c898bc66e7422aadc3816a92e269a'
  says: stamp 190 belongs at the block to the account that received it in that transfer
  for:
  - evidence-3
  - whose
- id: holdercode
  code: '0x5d786f0d894c898bc66e7422aadc3816a92e269a'
  is: empty
  says: that holder is an account without code
  for:
  - whose
- id: nonce
  call: '0x4ff51eefec7d17aa64d4295760c940ec364d5ad0'
  fn: signedTransferNonce(address)(uint256)
  args:
  - '0xd1fc2c637a1d11bbb42ff7ba8d4ed48531b3071c'
  is: 1
  says: the earlier holder whose signature that transfer carried has used one signed transfer
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-4ff51eef, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to signed-shortcut-lost (PQ-19): CSBaseToken signedTransfer checks
    ECDSA against the stamp''s current owner; config is a role registry, not a signer key. transferFrom stays open.
    Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedTransfer recovers and requires ownerOf(tokenId); transferFrom direct; live: signed transfer of stamp 190 cited"
  claims: "331c1ec50307e142e28a5a153e1610856cf12e5adfaec20291b4e36052f9136f"
related: []
---

## What happens

This crypto stamp NFT lets anyone move a stamp with its holder's ECDSA signature, and holders use it. A holder whose account takes real code loses that signed transfer; an EIP-7702 delegation keeps working, and a direct transfer still works.

## Evidence

- [signedTransfer](https://etherscan.io/address/0x4ff51eefec7d17aa64d4295760c940ec364d5ad0#code) recovers the signer with ECDSA and requires it to be the stamp's current owner.
- [transferFrom](https://etherscan.io/address/0x4ff51eefec7d17aa64d4295760c940ec364d5ad0#code) lets the owner or an approved account move a stamp without a signature.
- [A signed transfer](https://etherscan.io/tx/0x568dcf6d0d86de0da541c07ba25979daaf7d186b9708fef6bf01d34da9ad411a) of stamp 190, signed by its earlier holder.

## Reviewer notes

### Mechanism

signedTransfer (lines 5201-5225) reads the stamp's current owner, hashes this contract, the chain id, the recipient, the token id, the owner's signedTransferNonce and the transfer data, recovers the signer with OpenZeppelin ECDSA.recover over the EIP-191 hash (lines 5218-5222) and requires it to equal the current owner, then bumps the nonce and calls _safeTransfer. No pause, window or role guards the path, so it is live at the block. There is no ERC-1271 branch. The direct path is ERC721 transferFrom and safeTransferFrom (lines 3736-3757), which call _update with msg.sender as auth; _isAuthorized (lines 3785-3789) accepts the owner, an operator or the approved address. CSBaseToken overrides nothing in the transfer path besides ERC721Enumerable's bookkeeping. The recent transaction 0x568d...a11a was sent by 0x5d78...269a, the recipient, carrying the signature of 0xd1fc...071c; at the block 0x5d78 owns stamp 190 and 0xd1fc's nonce is 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's old root issue (a stored signer that setConfig replaces): the recovered address is compared with the stamp's own owner (line 5220), not with any stored key; setConfig only changes the config contract that answers role checks and token URIs.
- Ruled out: an ERC-1271 path for holders with code: signedTransfer recovers with ECDSA only.
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover through OpenZeppelin ECDSA with all gas forwarded, and the dossier lists no replay.
- Ruled out: a locked stamp: the holder, or an approved operator, can still call transferFrom directly.
- Ruled out: the second address running this code is not named in the dossier and is not covered here; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
