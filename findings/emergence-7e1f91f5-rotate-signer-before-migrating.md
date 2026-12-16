---
id: emergence-7e1f91f5-rotate-signer-before-migrating
format: 2
title: Emergence NFT owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves to real code, and it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  name: Emergence
  code: verified
  code_url: https://etherscan.io/address/0x7e1f91f51bbe492e13a4460c7e611566045f3764#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b7533a5ae62de98c3e8953683a12808c85912ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that will sign mints and purchases before moving the owner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: project/contracts/Emergence.sol
  line: 56
  has: return signedHash.recover(signature) == owner();
  says: the signature is recovered with ECDSA and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: project/contracts/Emergence.sol
  lines:
  - 77
  - 80
  has: isSignedByOwner(paramsHash, signature),
  says: minting through mint or mintWithToken requires the owner's signature
  for:
  - evidence-1
  - what
- id: buysig
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: project/contracts/Emergence.sol
  lines:
  - 171
  - 174
  has: isSignedByOwner(paramsHash, signature),
  says: buying an item through buy or buyWithToken requires the owner's signature
  for:
  - evidence-1
  - what
- id: ownermint
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: project/contracts/Emergence.sol
  line: 41
  has: function ownerMint(
  says: the owner can mint directly without a signature
  for:
  - what
- id: ownerbuy
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: project/contracts/Emergence.sol
  line: 112
  has: function ownerBuy(uint256 tokenId, uint256 itemId, uint itemNumber) public onlyOwner {
  says: the owner can record an item directly without a signature
  for:
  - what
- id: owner
  call: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  fn: owner()(address)
  is: '0x6b7533a5ae62de98c3e8953683a12808c85912ed'
  says: the owner whose signature counts
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0x6b7533a5ae62de98c3e8953683a12808c85912ed'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
- id: transfer
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: npm/@openzeppelin/contracts@5.4.0/access/Ownable2Step.sol
  lines:
  - 43
  - 44
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: the owner can name a new pending owner
  for:
  - action
  - evidence-2
  - justification
- id: accept
  source: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  file: npm/@openzeppelin/contracts@5.4.0/access/Ownable2Step.sol
  lines:
  - 60
  - 65
  has: _transferOwnership(sender);
  says: the pending owner accepts and becomes the owner
  for:
  - action
  - evidence-2
- id: transfercall
  call: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6b7533a5ae62de98c3e8953683a12808c85912ed'
  is: 0x
  says: a transferOwnership call from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: pending
  call: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: currency1
  call: '0x7e1f91f51bbe492e13a4460c7e611566045f3764'
  fn: getCurrency(uint8)(address)
  args:
  - 1
  reverts_with: Invalid currency index
  says: only the ETH currency is registered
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
- who: r-7e1f91f5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Emergence mints and sales need the owner''s ECDSA signature
    (line 56 compares with owner()); the owner (keyless, 2 txs) can transferOwnership, which passes at the block,
    and ownerMint/ownerBuy need no signature. whose empty. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "4cb360b7783555634f530b2e6b35ec04cc96d5594df9d1bde39f56b2b368b497"
related: []
---

## What happens

This NFT contract lets anyone mint a token or buy an item only with a signature from its owner, checked with ECDSA. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The owner's own direct functions keep working.

## Evidence

- [isSignedByOwner](https://etherscan.io/address/0x7e1f91f51bbe492e13a4460c7e611566045f3764#code) recovers the signature with ECDSA and compares it with the owner; mint and buy require it.
- The [owner](https://etherscan.io/address/0x6b7533a5ae62de98c3e8953683a12808c85912ed) is an account without code and can hand ownership to a new key in two steps.

## Reviewer notes

### Mechanism

mint and mintWithToken call mainMint, buy and buyWithToken call mainBuy (Emergence.sol). Each hashes the call's parameters with this address and the chain id and requires isSignedByOwner (lines 54-57): the hash is prefixed as an Ethereum signed message, recovered with OpenZeppelin ECDSA.recover, and compared with owner(). There is no ERC-1271 branch, so under EIP-8151 an owner account with real code recovers nothing and every signed mint and buy reverts with Invalid signature. The owner is set by Ownable2Step: transferOwnership (onlyOwner) names a pending owner and acceptOwnership by that account makes it the owner, which is then the key whose signatures count. Both are direct calls, so the owner can still hand over after migrating; ownerMint and ownerBuy (onlyOwner) also stay open but take no payment from a buyer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isSignedByOwner has none (lines 54-57).
- Ruled out: a rated issue (signature-rechecked): the signature is checked in the same call that mints or records the purchase, and the buyer pays in that call, so nobody has acted on it beforehand.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through Solidity's ecrecover, with no gas constant in this source.
- Ruled out: a pending ownership transfer: pendingOwner() is the zero address at the block.
- Ruled out: token currencies: getCurrency(1) reverts at the block, so only ETH (index 0) is registered and mintWithToken and buyWithToken with a token currency cannot run today; addCurrency (onlyOwner) can add one.
- Ruled out: the contract's use since its deployment at block 24,317,874 was not read (it needs a log scan); the card says nothing about activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
