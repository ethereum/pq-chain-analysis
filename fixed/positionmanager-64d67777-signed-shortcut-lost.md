---
id: positionmanager-64d67777-signed-shortcut-lost
format: 2
title: Ajna position operators with real code lose their signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only operators and approved addresses with real code lose signed permits; operators keep approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  name: PositionManager
  project: ajna
  code: verified
  code_url: https://etherscan.io/address/0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4#code
  copies: 2
  family: a594d8da478c69b262bc9fd44d8a6014
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell position operators to approve by direct call, not signed permits, before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/base/PermitERC721.sol
  line: 161
  has: (address recoveredAddress, ) = ECDSA.tryRecover(digest, signature_);
  says: permit recovers the signer of its digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: set-approval
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/base/PermitERC721.sol
  line: 165
  has: _approve(spender_, tokenId_);
  says: an accepted permit approves the spender for the token
  for:
  - what
- id: owner-or-approved
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/base/PermitERC721.sol
  line: 259
  has: (recoveredAddress_ != address(0) && _isApprovedOrOwner(recoveredAddress_, tokenId_));
  says: the recovered address passes when it is the owner or is approved for the token
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isapproved
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol
  line: 241
  has: return (spender == owner || isApprovedForAll(owner, spender) || getApproved(tokenId) == spender);
  says: approved means the owner, an operator for all the owner's tokens, or the token's approved address
  for:
  - what
- id: sc-owner
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/base/PermitERC721.sol
  lines:
  - 264
  - 265
  has: ownerOf(tokenId_),
  says: the second check asks SignatureChecker about the token's owner only
  for:
  - evidence-1
  - justification
  - what
- id: sc-1271
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 35
  - 37
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: when ECDSA does not return the owner, SignatureChecker asks the owner's account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: direct-approve
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol
  lines:
  - 116
  - 118
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve lets the owner or an operator approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: project
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/PositionManager.sol
  line: 118
  has: PermitERC721("Ajna Positions NFT-V1", "AJNA-V1-POS", "1")
  says: the constructor names the token Ajna Positions NFT-V1
  for:
  - project
  - what
- id: mint-open
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/PositionManager.sol
  line: 256
  has: if (!_isAjnaPool(pool_, poolSubsetHash_)) revert NotAjnaPool();
  says: 'mint has no caller check: anyone can mint a position for a pool its factories deployed'
  for:
  - what
- id: next-id
  source: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  file: src/PositionManager.sol
  line: 52
  has: uint176 private _nextId = 1;
  says: _nextId starts at 1 and grows with each mint
  for:
  - what
- id: minted
  storage: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  slot: '0x9'
  is: 1
  says: '_nextId is still 1: no position has ever been minted here'
  for:
  - what
- id: factory-in-code
  bytecode: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  has: 7f00000000000000000000000003907900d4120956ba3e253e7580b29e618091a4
  says: the code holds factory 0x03907900d4120956ba3e253e7580b29e618091a4 as an immutable
  for:
  - what
- id: factory-pools
  call: '0x03907900d4120956ba3e253e7580b29e618091a4'
  fn: getNumberOfDeployedPools()(uint256)
  is: 3
  says: that factory has deployed 3 pools, so a position can be minted
  for:
  - what
- id: has-1271
  bytecode: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  has: 1626ba7e
  says: the code holds the ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: sel-approve
  selector: '0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-64d67777, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Ajna''s PositionManager asks ERC-1271 only
    of a position''s owner; operators and approved addresses are checked by ECDSA only and lose permit with real
    code, while operators keep approve. Dormant: no position was ever minted; anyone can reopen it by minting. The
    refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PermitERC721.sol:161,259,264) recovers via ECDSA, 1271 only for owner; approve (ERC721.sol:116) is the direct twin; _nextId slot 9 = 1 shows the dormant path"
  claims: "3e11d7349345c03b88966209717ad87d39066fdb77e4da596ef12b19e649afdf"
related: []
---

## What happens

Ajna's position NFT takes permits that ECDSA recovers as the owner, an operator or the approved address; the owner is also asked via ERC-1271. No position exists yet; anyone can mint one for its factory's pools. Operators with real code lose permit but keep approve; EIP-7702 delegations still work.

## Evidence

- [permit](https://etherscan.io/address/0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4#code) recovers the signer with ECDSA; only the token's owner is also asked through ERC-1271.
- [approve](https://etherscan.io/address/0x64d67777ca15d445cd29fe8c25b6eb31cbe853a4#code) lets the owner or an operator approve a spender by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (PermitERC721.sol, lines 142-166) checks the deadline (line 149), builds an EIP-712 digest over the token's nonce, recovers it with ECDSA.tryRecover (line 161) and calls _checkSignature (lines 250-271): it passes when the recovered address is the owner, an operator or the token's approved address (line 259, ERC721.sol line 241), or when SignatureChecker.isValidSignatureNow accepts it for ownerOf(tokenId) (lines 264-265). SignatureChecker tries ECDSA first (line 30), then asks the owner's account through ERC-1271 (lines 35-37). Under EIP-8151 an account with real code recovers as nothing: the owner is still asked through ERC-1271, an operator or approved address with real code is never asked. approve (ERC721.sol, lines 112-122) lets the owner or an operator do the same act directly; a per-token approved address has no such twin for re-approving. At the block _nextId (slot 9) is 1, so no position was ever minted and permit cannot run on any token: the path is dormant. mint (PositionManager.sol, line 256) is open to anyone for a pool of the factories fixed in its code, and factory 0x03907900d4120956ba3e253e7580b29e618091a4 has deployed 3 pools, so anyone can reopen it. The contract has no owner, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a removal as unused code: the address is a standalone contract, not an implementation behind a proxy, and anyone can still mint a position on it for a deployed pool, so it stays a dormant notice.
- Ruled out: a path closed for good: permit has no pause, owner or phase; its guards are the deadline, the token's nonce and a token existing, and mint is open to anyone.
- Ruled out: an owner whose account takes real code: it is still asked through ERC-1271 by SignatureChecker (lines 35-37).
- Ruled out: another signed function at this address: no other function in the position manager recovers a signature.
- Ruled out: a separate exposure issue beside this notice: SignatureChecker tries ECDSA before ERC-1271 for the owner; that is a different pattern, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
