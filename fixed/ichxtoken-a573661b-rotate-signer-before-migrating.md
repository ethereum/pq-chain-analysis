---
id: ichxtoken-a573661b-rotate-signer-before-migrating
format: 2
title: IceChain token's signed selfDestruct fails if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code, and the owner can hand ownership to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  name: ICHXToken
  code: verified
  code_url: https://etherscan.io/address/0xa573661b5fb2063d7ab12336ee24589f7a79fdab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to another key with transferOwnership and claimOwnership before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: onlyowner
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  line: 332
  has: function selfDestruct(uint8 v, bytes32 r, bytes32 s) public onlyOwner {
  says: selfDestruct is callable only by the owner
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  line: 333
  has: if (ecrecover(prefixedHash(), v, r, s) != owner) {
  says: the signature is recovered with ecrecover and must equal the stored owner, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: sd
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  line: 336
  has: selfdestruct(owner);
  says: the call ends in selfdestruct paying the owner
  for:
  - what
- id: rotate
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  lines:
  - 111
  - 114
  has: pendingOwner = newOwner;
  says: the owner names a pending owner
  for:
  - action
  - evidence-2
  - justification
- id: claim
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  lines:
  - 119
  - 123
  has: owner = pendingOwner;
  says: the pending owner claims ownership
  for:
  - action
  - evidence-2
  - justification
- id: pending
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pending owner at the block
  for:
  - evidence-2
- id: owner
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: owner()(address)
  is: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  is: 617
  says: the owner has sent 617 transactions, so its key is live
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: withdraw
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  lines:
  - 370
  - 372
  has: owner.transfer(address(this).balance);
  says: withdraw, onlyOwner, pays the ETH balance to the owner with a 2,300-gas transfer and no signature
  for:
  - what
- id: selw
  selector: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: withdraw()
  says: withdraw is in the compiled code
  for:
  - what
- id: wtok
  source: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  file: ICHXToken.sol
  lines:
  - 375
  - 379
  has: someToken.transfer(owner, balance);
  says: withdrawTokens, onlyOwner, sends the contract's whole balance of a token to the owner
  for:
  - notes
- id: selwt
  selector: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: withdrawTokens(address)
  says: withdrawTokens is in the compiled code
  for:
  - notes
- id: ichx
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  is: 3244110000000000000000000
  says: the contract holds 3,244,110 of its own ICHX
  for:
  - notes
- id: bitox
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  is: 9990000000000000000000
  says: the contract holds 9,990 of the token at 0xbdda28
  for:
  - notes
- id: bitoxsym
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: symbol()(string)
  is: BITOX
  says: that token's symbol is BITOX
  for:
  - notes
- id: ichxsym
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: symbol()(string)
  is: ICHX
  says: this token's symbol is ICHX
  for:
  - notes
- id: no1271
  bytecode: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: selsd
  selector: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: selfDestruct(uint8,bytes32,bytes32)
  says: selfDestruct is in the compiled code
  for:
  - notes
- id: sym
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: symbol()(string)
  is: ICHX
  says: the token's symbol
  for:
  - notes
- id: slot0
  storage: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  slot: '0x0'
  is: '0x00000000000000000000000028adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  says: the owner is stored at slot 0 of this address
  for:
  - notes
- id: ownercode0
  code: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  is: empty
  says: the owner has no code and no delegation
  for:
  - notes
- id: locked
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  fn: locked()(bool)
  is: false
  says: the lock flag is off
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: sd-valid
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0xf75e5d85000000000000000000000000000000000000000000000000000000000000001b8a087c4fd3cf5882f2896c9a5afb0e73e479c6a034e4e2b54c5b0b2b84c57b533912aa4189ec7a7d761e951b028891143bed0592884ba6c8c7ffa8b24ece0e8a'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  override:
    '0xa573661b5fb2063d7ab12336ee24589f7a79fdab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'with the owner set to a test key, that key''s signature over the selfdestruct message passes: the path
    is live'
  for:
  - what
- id: sd-1271-bad
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0xf75e5d85000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  reverts: true
  override:
    '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the owner that answers the ERC-1271 magic value, selfDestruct from the owner with a non-ECDSA
    signature still reverts
  for:
  - what
- id: wd-heavy
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0x3ccfd60b'
  from: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  reverts: true
  override:
    '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1':
      code: '0x600160005500'
  says: withdraw reverts when the owner's code writes storage on receipt (more than the 2,300 gas transfer forwards)
  for:
  - what
- id: wd-light
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0x3ccfd60b'
  from: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  is: 0x
  override:
    '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1':
      code: '0x00'
  says: 'control: withdraw passes when the owner''s code does nothing'
  for:
  - what
- id: rot-code
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0xf2fde38b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1'
  is: 0x
  override:
    '0x28adfeaaa093b9abe7cb253a91dc344f525cd8c1':
      code: '0x600160005500'
  says: the owner, even with real code, can name a pending owner with no signature
  for:
  - what
- id: claim-sim
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0x4e71e0c8'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  override:
    '0xa573661b5fb2063d7ab12336ee24589f7a79fdab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: a named pending owner can claim ownership
  for:
  - what
- id: claim-none
  call: '0xa573661b5fb2063d7ab12336ee24589f7a79fdab'
  data: '0x4e71e0c8'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts: true
  says: claimOwnership reverts for a key that is not the pending owner (none is set at the block)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a573661b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: withdraw pays the owner through a 2,300-gas transfer, so it reverts for an owner whose
    code needs more gas. The card should say so and name handing ownership to another key as the way to keep both
    paths (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; refuter''s objection applied: withdraw''s 2,300-gas transfer fails for storage-writing
    owner code; owner can hand over ownership even with code; title no longer says must'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selfDestruct needs owner's ecrecover signature (ICHXToken.sol:332-336), live per sd-valid; rot-code/claim-sim show owner can rotate; withdraw 2,300-gas refusal shown by wd-heavy"
  claims: "6379bb2ced57fd02431223809dc540ca02af3b3f37dc3f37472d60bed25b29c3"
related: []
---

## What happens

selfDestruct, which sends its ETH (none now) to the owner, needs the owner's call and ECDSA signature. If the owner's account takes real code, that call fails. withdraw pays ETH unsigned by a 2,300-gas transfer that storage-writing code refuses; the live owner can hand over ownership.

## Evidence

- [selfDestruct](https://etherscan.io/address/0xa573661b5fb2063d7ab12336ee24589f7a79fdab#code) requires the caller to be the owner and the ECDSA signature to recover to the owner.
- [transferOwnership and claimOwnership](https://etherscan.io/address/0xa573661b5fb2063d7ab12336ee24589f7a79fdab#code) let the owner hand ownership to a new key.

## Reviewer notes

### Mechanism

selfDestruct (lines 332-337) is onlyOwner, recovers the signature over a prefixed hash of the contract and the caller with ecrecover, reverts unless it equals the stored owner, then runs selfdestruct(owner). The owner at the block is an account without code that has sent 617 transactions. transferOwnership (lines 111-114) sets a pending owner, which claimOwnership (lines 119-123) makes the owner; no pending owner is set at the block. withdraw (lines 370-372) and withdrawTokens (lines 375-379) are onlyOwner and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: selfDestruct has none (lines 332-337).
- Ruled out: the signed path being the only exit: withdrawTokens lets the owner move out the tokens the contract holds without a signature, including 3,244,110 of its own ICHX and 9,990 BITOX at the block.
- Ruled out: withdraw as a full replacement: it pays with a 2,300-gas transfer (line 371), which an owner's real code may refuse, so the card keeps the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
