---
id: superboonji-3c0f2e22-signed-shortcut-lost
format: 2
title: Super Boonji holders lose signed relayed calls once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost, and only for an account that moves to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  name: SuperBoonji
  code: verified
  code_url: https://etherscan.io/address/0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders and the owner to call this NFT directly, not through signed relayed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify rejects a zero user and compares the user named in the call with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call runs only if the signature recovers to the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signer's address appended
  for:
  - evidence-2
  - justification
  - what
- id: mixin
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/common/ContextMixin.sol
  line: 10
  has: if (msg.sender == address(this)) {
  says: msgSender returns the appended signer when the contract calls itself
  for:
  - evidence-2
  - what
- id: tradable
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/common/ERC721Tradable.sol
  line: 70
  has: return ContextMixin.msgSender();
  says: ERC721Tradable routes _msgSender to ContextMixin
  for:
  - evidence-2
  - what
- id: jupiter
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/jupiter/JupiterNFT.sol
  line: 104
  has: return ERC721Tradable._msgSender();
  says: the final _msgSender is ERC721Tradable's
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: 'transferFrom acts for _msgSender: the relayed signer or the direct caller'
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-all
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the relayed signer or the direct caller
  for:
  - action
  - justification
  - what
- id: burn
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol'
  line: 23
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: burn acts for the relayed signer or the direct caller
  for:
  - what
- id: burn-mint
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: contracts/SuperBoonji.sol
  line: 43
  has: _safeMint(_msgSender(), currentTokenId);
  says: burnAndMint mints to the relayed signer or the direct caller
  for:
  - what
- id: only-owner
  source: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions accept the owner relayed or calling directly
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  fn: owner()(address)
  is: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
  says: the owner is 0xf55d8644
  for:
  - action
- id: owner-eoa
  code: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
  is: empty
  says: the owner account has no code today, so its signatures still recover
  for:
  - action
- id: owner-meta-nonce
  call: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  fn: getNonce(address)(uint256)
  args:
  - '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
  is: 0
  says: the owner has never used the signed relay
  for:
  - notes
- id: not-paused
  call: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  fn: totalSupply()(uint256)
  is: 319
  says: 319 tokens exist, held by their owners
  for:
  - whose
- id: no-1271
  bytecode: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-3c0f2e22, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Super Boonji relay is ECDSA only, direct calls stay open; not paused,
    319 tokens. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction ECDSA vs user, relayed _msgSender covers transfers, approvals, owner functions; direct calls open; not paused"
  claims: "62e79cd3b4a5424cac070b4fc856383173e907a3a4eaddab94b944161f5c81a9"
related: []
---

## What happens

This NFT runs relayed calls as the named user when an ECDSA signature recovers to that user: transfers, approvals, burns and owner settings. A signer whose account takes real code loses that relay; direct calls still work, as does an EIP-7702 delegation. The contract is not paused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e#code) recovers the signer with ECDSA and requires it to equal the user named in the call.
- [The relayed call](https://etherscan.io/address/0x3c0f2e22de221b80b38a8bbe8dd367b5a436753e#code) appends that user, and _msgSender returns it for transfers, approvals and owner-only functions.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the EIP-712 digest of the user's nonce, address and calldata, requires verify (lines 89-105) to return true, where verify rejects a zero user and compares the user with ecrecover, bumps the nonce, and calls the contract itself with the user appended (lines 61-63). ContextMixin.msgSender (line 10) returns the appended address when the caller is the contract itself; ERC721Tradable (line 70) and JupiterNFT (line 104) route _msgSender to it. OpenZeppelin ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom, ERC721Burnable burn, SuperBoonji burnAndMint and Ownable onlyOwner (updateBaseURI, updateOperator, transferOwnership) all use _msgSender, so each can be relayed for its signer. Operator functions (mint, mintBatch, pause, unpause, withdraw, setMintPrice) check msg.sender and cannot be relayed. Each of these acts stays open by a direct call from the user's own account. At the block the contract is not paused, 319 tokens exist, the owner 0xf55d8644 has no code and its meta-transaction nonce is 0. Under EIP-8151 ecrecover returns no address for a signer with real code, so the comparison fails and the relay reverts for that signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 89-105); the code holds neither the ERC-1271 nor the legacy isValidSignature selector.
- Ruled out: a rated issue: no gas amount is given to the recovery, and no signature a third party acted on is checked later; the dossier lists no replays and no recoveries.
- Ruled out: an implementation behind proxies: the address has its own state (319 tokens, an owner) and the dossier lists no proxies, copies or dependents.
- Ruled out: a closed path: the contract is not paused and the meta-transaction function has no guard besides the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
