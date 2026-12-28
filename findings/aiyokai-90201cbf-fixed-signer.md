---
id: aiyokai-90201cbf-fixed-signer
format: 2
title: AI Yokai's fixed mint signer cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  name: aiyokai
  code: verified
  code_url: https://etherscan.io/address/0x90201cbf94a81fb145899a0c5ac606d8b0ab515f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the mint signer's account takes real code, end the sale with setIsOnSale; note mints already revert
  at the block.
evidence_level: source
checks:
- id: verify
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: contracts/aiyokai.sol
  lines:
  - 67
  - 68
  has: return signer == _verifyAddress;
  says: verifyParams recovers the signer with ECDSA and accepts only the stored signer address
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: contracts/aiyokai.sol
  line: 45
  has: _verifyAddress = verifyAddress;
  says: the constructor stores the signer address; it is the only write to it in the source
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: contracts/aiyokai.sol
  lines:
  - 90
  - 92
  has: 'require(verifyParams(params, signature), "AI Yokai: Invalid signature");'
  says: mint requires the sale to be on, a valid signature and the price
  for:
  - what
- id: price
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: contracts/aiyokai.sol
  line: 23
  has: uint256 public constant PRICE = 0.05 ether;
  says: the mint price is 0.05 ETH
  for:
  - what
- id: ecrecover
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: onsale-fn
  source: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  file: contracts/aiyokai.sol
  lines:
  - 114
  - 116
  has: function setIsOnSale(bool _isOnSale) external onlyOwner {
  says: the owner can turn the paid sale off
  for:
  - action
- id: slot
  storage: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  slot: '0xb'
  is: '0x0000000000000000000000000f0a7b3346dd84739701d597e035f38be6c85b7b'
  says: the stored mint signer is 0x0f0a7b3346dd84739701d597e035f38be6c85b7b
  for:
  - justification
  - what
- id: signer-code
  code: '0x0f0a7b3346dd84739701d597e035f38be6c85b7b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: onsale
  call: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  fn: isOnSale()(bool)
  args: []
  is: 'true'
  says: the paid sale is open at the block
  for:
  - notes
- id: owner
  call: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  fn: owner()(address)
  args: []
  is: '0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32'
  says: the owner is a live address
  for:
  - action
- id: owner-nonce
  nonce: '0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32'
  min: 191
  says: the owner has sent transactions
  for:
  - action
- id: artist
  call: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  fn: artist()(address)
  args: []
  is: '0xd046c0b2bb977b4443b2dad0575b0aff2487db1c'
  says: every mint first safe-mints to this artist account
  for:
  - what
- id: artist-code
  code: '0xd046c0b2bb977b4443b2dad0575b0aff2487db1c'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: the artist account is an EIP-7702 delegation
  for:
  - what
- id: no-receiver
  selector: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  fn: onERC721Received(address,address,uint256,bytes)(bytes4)
  absent: true
  says: the artist's delegate code has no onERC721Received
  for:
  - what
- id: free-reverts
  call: '0x90201cbf94a81fb145899a0c5ac606d8b0ab515f'
  fn: mintForFree(address,uint256[],string[])()
  args:
  - '0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32'
  - - 999999
  - - x
  from: '0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32'
  reverts_with: 'ERC721: transfer to non ERC721Receiver implementer'
  says: a free mint by the owner reverts at the block
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x90201cbf94a81fb145899a0c5ac606d8b0ab515f"
  file: "contracts/aiyokai.sol"
  line: 94
  has: "_mintAndTransfer(_msgSender(), params.tokenId, params.metadataUrl);"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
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
- who: r-90201cbf, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17 (fixed-signer): AI Yokai paid mint checks plain ECDSA against one signer
    key fixed at deployment (line 45), with no setter; the sale is dormant now (every mint reverts to an EIP-7702-delegated
    artist lacking onERC721Received). One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyAddress is written only in the constructor (aiyokai.sol:45) and compared at :68; slot 11 holds a codeless signer; mints revert at the artist's safeMint"
  claims: "cc928410f55b715c6ea0519db79fc4f87a2a913a2378b0d805144b8b85c48d5a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the signed 0.05 ETH mint is lost (and it already reverts); nothing is held behind the signature; signer is constructor-fixed with no setter, so third-party holds."
  claims: "1628ddd66b4309ba51cd1669410c848db565dc96d8a5cdf78cb892128959182c"
related: []
---

## What happens

AI Yokai's 0.05 ETH mint needs an ECDSA signature from one key fixed at deployment. If its account takes real code, minters are refused and can't make it vouch; an EIP-7702 delegation still signs. No mint passes today: each hands the token to an artist account that can't receive it.

## Evidence

- [verifyParams](https://etherscan.io/address/0x90201cbf94a81fb145899a0c5ac606d8b0ab515f#code) recovers the signer with ECDSA and compares it with the key the constructor stored.

## Reviewer notes

### Mechanism

mint (aiyokai.sol lines 85-95) requires isOnSale, verifyParams and 0.05 ETH. verifyParams (lines 57-69) hashes the tokenId and metadata URL as EIP-712 typed data, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 157) and compares it with _verifyAddress. _verifyAddress is private and written only in the constructor (line 45); no function writes it, and the contract is not upgradeable. At the block storage slot 11 holds 0x0f0a7b3346dd84739701d597e035f38be6c85b7b, an account with no code and nonce 0, so presumed live. isOnSale is true, so the paid sale is open. mintForFree (lines 97-112) lets the owner (0xdd8a0cc8280b30e811a217deb9d66cda0b9c7e32) or the artist (0xd046c0b2bb977b4443b2dad0575b0aff2487db1c) mint any token without a signature; setIsOnSale (line 114) is owner-only. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer key: _verifyAddress appears only at its declaration (line 39), the constructor (line 45) and the comparison (line 68); the row's old reading took the owner for the signer, but the stored signer is a different address.
- Ruled out: an ERC-1271 path for a signer with code: verifyParams uses ECDSA.recover only (lines 67-68).
- Ruled out: a break with nobody migrating: recover forwards all gas to the precompile; no fixed gas amount.
- Ruled out: mintForFree as a live path for the signer key: it reverts at the block too, because it also safe-mints to the EIP-7702-delegated artist, which has no onERC721Received.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
