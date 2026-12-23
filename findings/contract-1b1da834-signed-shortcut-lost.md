---
id: contract-1b1da834-signed-shortcut-lost
format: 2
title: NFT owner's ECDSA signatures for this token-bound account stop with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's ECDSA signatures stop once its account has real code; it can still call or sign
  via ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b1da834a4eb9fece00e8c02422957d980030471'
  name: "ScrollerAccount"
  code: verified
  code_url: https://etherscan.io/address/0x1b1da834a4eb9fece00e8c02422957d980030471#code
  copies: 9
  family: 7dbdf33f56ec04b0a6cb5f14ad2633cc
  admin: '0x894d8502aa32714b2ec0ea6956f26fae3dd2a551'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before the NFT's owner moves its account to real code, have it sign in the ERC-1271 format (v = 0) or call
  execute directly.
evidence_level: source
checks:
- id: proxy
  bytecode: '0x1b1da834a4eb9fece00e8c02422957d980030471'
  has: 73f9cacfb6638b5548c362d2867d0cfade16819a595af4
  says: the account delegates every call to the ScrollerAccount implementation
  for:
  - notes
- id: bound
  call: '0x1b1da834a4eb9fece00e8c02422957d980030471'
  fn: token()(uint256,address,uint256)
  args: []
  is:
  - '1'
  - '0xe1a4766c745d5daac415edc5d383977e50018d16'
  - '4'
  says: the account is bound to token 4 of the NFT contract on chain 1
  for:
  - what
  - whose
- id: owner
  call: '0x1b1da834a4eb9fece00e8c02422957d980030471'
  fn: owner()(address)
  args: []
  is: '0x894d8502aa32714b2ec0ea6956f26fae3dd2a551'
  says: the account's owner is the holder of that NFT
  for:
  - action
  - what
  - whose
- id: nftname
  call: '0xe1a4766c745d5daac415edc5d383977e50018d16'
  fn: name()(string)
  args: []
  is: ScrollerNft
  says: the NFT contract is ScrollerNft
  for:
  - what
- id: ownercode
  code: '0x894d8502aa32714b2ec0ea6956f26fae3dd2a551'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - what
- id: ecdsa
  source: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  file: contracts/AccountV3.sol
  lines:
  - 240
  - 244
  has: signer = ECDSA.recover(hash, signature);
  says: a signature not marked v = 0 is recovered with ECDSA and must come from a valid signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  file: contracts/AccountV3.sol
  lines:
  - 188
  - 189
  has: if (signer == _owner) return true;
  says: the NFT's owner is a valid signer
  for:
  - evidence-1
  - what
- id: v0
  source: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  file: contracts/AccountV3.sol
  lines:
  - 217
  - 236
  has: SignatureChecker.isValidERC1271SignatureNow(
  says: a signature marked v = 0 is checked through ERC-1271 on a valid signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  file: contracts/abstract/execution/ERC6551Executor.sol
  line: 37
  has: if (!_isValidExecutor(_msgSender())) revert NotAuthorized();
  says: execute runs for a valid executor calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directowner
  source: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  file: contracts/AccountV3.sol
  line: 282
  has: if (executor == _owner) return true;
  says: the NFT's owner is a valid executor
  for:
  - evidence-2
- id: unlocked
  call: '0x1b1da834a4eb9fece00e8c02422957d980030471'
  fn: isLocked()(bool)
  args: []
  is: false
  says: the account is not locked at the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b1da834a4eb9fece00e8c02422957d980030471'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: validate-sel
  bytecode: '0xf9cacfb6638b5548c362d2867d0cfade16819a59'
  has: '3a871cdd'
  says: the implementation's runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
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
- who: r-1b1da834, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-6551 account (AccountV3, OZ 5.0): only the owner''s ECDSA shortcut is lost, ERC-1271 v=0 signatures
    and execute stay open; moved to signed-shortcut-lost, PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 173-byte ERC-6551 account delegates to verified AccountV3; a non-v0 signature goes through OZ ECDSA.recover to the NFT owner, v0 goes through ERC-1271, and execute stays open to the owner; the account is unlocked. Only the ECDSA shortcut is lost, so PQ-19 INFORMATIONAL fits."
  claims: "baa693c30b667faf315e4031ccbac79553495a6d2c5013ee3358b90441bf287d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the NFT-owner ECDSA path, the v=0 ERC-1271 alternative, the direct execute path and the unlocked state are all checked at the block"
  claims: "af3d94f9a4beb09e039f470550c2f0476744dd1e77f84072332567d0a667357d"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the NFT owner by ECDSA in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "6e74a8cf1da598d491cde1feb9bd4dd4ffe66f9926b95ee63a813520fe78da12"
related: []
---

## What happens

This account belongs to whoever owns NFT 4 of ScrollerNft; it accepts that owner's ECDSA signatures, or ERC-1271 ones marked v = 0. If the owner's account takes real code, its ECDSA signatures stop counting; direct calls still work, and no vouch can be set in the bundler's validation.

## Evidence

- [_isValidSignature](https://repo.sourcify.dev/1/0xf9cacfb6638b5548c362d2867d0cfade16819a59) recovers an ECDSA signature and accepts the NFT's owner; a v = 0 signature is asked through ERC-1271.
- [execute](https://repo.sourcify.dev/1/0xf9cacfb6638b5548c362d2867d0cfade16819a59) lets the NFT's owner act on the account by a direct call; the account is not locked at the block.

## Reviewer notes

### Mechanism

The address is an ERC-6551 account: 173 bytes that delegate every call to the ScrollerAccount implementation (Tokenbound AccountV3, verified on Sourcify) and carry chain 1, ScrollerNft and token 4. isValidSignature and ERC-4337 validateUserOp both go through _isValidSignature (AccountV3 lines 209-245): when the signature's v byte is 0 it reads the signer from r, requires it to be a valid signer and asks it with OpenZeppelin 5.0 SignatureChecker.isValidERC1271SignatureNow; otherwise it recovers with OpenZeppelin 5.0 ECDSA.recover and requires _isValidSigner: the NFT's owner, the root owner of a chain of token-bound accounts, or an address the root owner granted permission. The signer picks the scheme; the code does not ask an account with code first. execute (ERC6551Executor line 37) lets the owner act directly, guarded only by the lock, which is not set at the block. The owner at the block is an EOA with an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: A code-first check: the dispatch is on the signature's v byte (line 217), not on the signer's code, so an ECDSA signature of an owner with real code is recovered and fails.
- Ruled out: A closed path: the account is not locked at the block, and its owner is set and holds a delegation, not real code.
- Ruled out: A rated issue: the code forwards all gas to the recovery through ECDSA.recover, and no other party's held signature is rechecked later; the dossier lists no replays.
- Ruled out: bridgeEthBalance (ScrollerAccount lines 42-75) is called only by the NFT contract and checks no signature.
- Ruled out: Copies of this code at other addresses were not read; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
