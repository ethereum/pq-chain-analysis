---
id: flumeerc721-06ed8991-rotate-signer-before-migrating
format: 2
title: NFT collection's signed mints stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06ed89914208cb6794ceed8ebfd15ef6b438dd3b'
  name: FlumeERC721
  code: verified
  code_url: https://etherscan.io/address/0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1#code
  proxy_of: '0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1'
  copies: 5
  family: 5e8ae91e4c8a7a033ae21dc012a4a063
  upgradeable: 'no'
  admin: '0xfc5e208188defa9616742bdce93a48a83eb3f695'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that will stay a plain account before moving the owner's account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x06ed89914208cb6794ceed8ebfd15ef6b438dd3b'
  has: 363d3d373d3d3d363d73a4f0d656ae9c7775b441a8209d1e824f1e9341f15af4
  says: the address is an EIP-1167 clone of the FlumeERC721 code at 0xa4f0...41f1
  for:
  - notes
- id: recover
  source: '0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1'
  file: FlumeERC721.sol
  lines:
  - 1887
  - 1894
  has: address signer = ECDSA.recover(
  says: mintWithSignature recovers the voucher's signer with ECDSA
  for:
  - evidence-1
  - what
- id: require
  source: '0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1'
  file: FlumeERC721.sol
  line: 1896
  has: require(signer == owner() || signer == whiteListSignerAddress, "The signature provided does not match");
  says: the recovered signer must be the owner or the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1'
  file: FlumeERC721.sol
  lines:
  - 1744
  - 1747
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the current owner can hand ownership to a new non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x06ed89914208cb6794ceed8ebfd15ef6b438dd3b'
  fn: owner()(address)
  is: '0xfc5e208188defa9616742bdce93a48a83eb3f695'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x06ed89914208cb6794ceed8ebfd15ef6b438dd3b'
  slot: '0xd0'
  is: '0x000000000000000000000000fc5e208188defa9616742bdce93a48a83eb3f695'
  says: the stored whitelist signer (slot 208) is the owner's address
  for:
  - what
- id: ownercode
  code: '0xfc5e208188defa9616742bdce93a48a83eb3f695'
  is: empty
  says: the owner is a plain account at the block, so its vouchers count today
  for:
  - what
- id: random
  call: '0x06ed89914208cb6794ceed8ebfd15ef6b438dd3b'
  fn: isPublicMintingEnabled()(bool)
  is: 'true'
  says: public random minting without a signature is enabled at the block
  for:
  - what
- id: withdraw
  source: '0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1'
  file: FlumeERC721.sol
  line: 2006
  has: function transferBalance(address payable to, uint256 ammount) onlyOwner() public{
  says: mint fees paid to the contract are withdrawn by the owner, so the money is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-06ed8991, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlumeERC721 clone (ApaxAlienz): mintWithSignature accepts a voucher signed by the owner or the
    stored whitelist signer (the same EOA); the owner can transferOwnership first, and the new owner''s vouchers
    count. INFORMATIONAL PQ-17 notice, not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature requires the ECDSA signer to be owner() or whiteListSignerAddress (line 1896), both the same plain account; transferOwnership (1744-1747) rotates the voucher key"
  claims: "66d252ece8d484647b9e8a7a396f1f5931aebfbecc2e618cdb643cc3a0247d40"
related: []
---

## What happens

This NFT collection mints a token to anyone holding a voucher signed with ECDSA by its owner or a stored signer, which is the same address. If that account takes real code, its vouchers stop counting; an EIP-7702 delegation keeps working. Public random minting stays open.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1#code) accepts a voucher only when the recovered signer is the owner or the stored signer.
- [transferOwnership](https://etherscan.io/address/0xa4f0d656ae9c7775b441a8209d1e824f1e9341f1#code) lets the current owner hand the contract, and with it the voucher key, to a new address.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of FlumeERC721 1.0.5. mintWithSignature (lines 1887-1923) recovers the signer of keccak256(isFree, to, tokenID, isRandom, customFee) as an eth_sign message with OpenZeppelin ECDSA and requires signer == owner() or signer == whiteListSignerAddress (line 1896), then mints to `to` for free, at mintFee or at customFee. whiteListSignerAddress (storage slot 208) is written only in initialize and has no setter; at the block it equals the owner 0xfc5e...f695, a plain account with nonce 9. The owner key is replaceable: transferOwnership (lines 1744-1747) is onlyOwner. After a rotation the new owner signs vouchers; the old address stays as the stored signer but cannot sign once it has real code. At the block random public minting is enabled at 0.01 ETH, 10,000 tokens remain, and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mintWithSignature has none, it only compares the ECDSA-recovered address (lines 1892-1896).
- Ruled out: a direct path for the same act: the owner can mint free tokens to any address with mintToAccount (line 1925), but a voucher that lets a buyer mint at a custom fee or a random token has no direct equivalent, so this is not a signed shortcut only.
- Ruled out: a gas effect with nobody migrating: the recovery is OpenZeppelin ECDSA through the Solidity ecrecover builtin, which forwards all gas; no fixed gas amount.
- Ruled out: a signature held and acted on by another party: the voucher is checked in the same call that mints, so this is not a rechecked signature.
- Ruled out: four other addresses run this code (row lead); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
