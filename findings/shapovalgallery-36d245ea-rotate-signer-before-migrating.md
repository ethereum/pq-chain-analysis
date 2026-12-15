---
id: shapovalgallery-36d245ea-rotate-signer-before-migrating
format: 2
title: Gallery mints stop if the mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if the signer moves to real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  name: ShapovalGallery
  code: verified
  code_url: https://etherscan.io/address/0x36d245ead8af65f57a88b19b1a334fa8629f4821#code
  copies: 1
  upgradeable: 'no'
  admin: '0x044b031ace17674cbbba6893506d76c6ff1f112e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSystemAddress before the current signing key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  file: contracts/ShapovalGallery.sol
  line: 55
  has: return signedHash.recover(signature) == _systemAddress;
  says: the signature is recovered with ECDSA and must equal the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  file: contracts/ShapovalGallery.sol
  lines:
  - 26
  - 28
  has: require(_isValidSignature(keccak256(abi.encodePacked(id, price)),
  says: mint requires a valid system signature over the token id and price before it mints
  for:
  - evidence-1
  - what
- id: setter
  source: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  file: contracts/ShapovalGallery.sol
  lines:
  - 45
  - 47
  has: function setSystemAddress(address systemAddress) external onlyOwner {
  says: the owner can replace the system address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: max
  source: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  file: contracts/ShapovalGallery.sol
  line: 14
  has: uint256 maxTokenNum = 200;
  says: the collection is capped at 200 tokens
  for:
  - what
- id: syskey
  call: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  fn: _systemAddress()(address)
  is: '0x1692d2fc28d561f4bc68202171062f0e445f8ff0'
  says: the system key is set at the block
  for:
  - what
- id: syscode
  code: '0x1692d2fc28d561f4bc68202171062f0e445f8ff0'
  is: empty
  says: the system key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  fn: owner()(address)
  is: '0x044b031ace17674cbbba6893506d76c6ff1f112e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x044b031ace17674cbbba6893506d76c6ff1f112e'
  min: 2
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36d245ead8af65f57a88b19b1a334fa8629f4821'
  is: '0'
  says: the contract holds no ETH at the block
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
- who: r-36d245ea, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShapovalGallery: mint needs an ECDSA signature from one stored system key (no ERC-1271 path,
    no unsigned mint); the owner, a live account without code, can replace it with setSystemAddress. A migration
    notice: LOW re-rated INFORMATIONAL, impact liveness. The signer key has never sent a transaction, so it is presumed
    live; nothing is minted yet (0 of 200) and the contract holds 0 ETH. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source and node agree: mint (ShapovalGallery.sol:26-28) needs a recovery equal to the stored _systemAddress (:55), with no ERC-1271 or other mint path. Only the onlyOwner setter at :45 can replace it."
  claims: "d57e16505863ecb8f7ffdd2f315cb15bbb3a4e968729e306ae40963052a76f3e"
related: []
---

## What happens

This NFT gallery mints a token only with an ECDSA signature from one stored system key. If that key's account moves to real code, minting stops until the owner sets a new key; an EIP-7702 delegation keeps working. No token of its 200 has been minted yet.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x36d245ead8af65f57a88b19b1a334fa8629f4821#code) accepts a mint only when the recovered address equals the stored system address.
- [setSystemAddress](https://etherscan.io/address/0x36d245ead8af65f57a88b19b1a334fa8629f4821#code) lets the owner replace that system address.

## Reviewer notes

### Mechanism

mint (lines 22-29) requires id below maxTokenNum (200), an unminted id, msg.value at least the signed price, and _isValidSignature over keccak256(id, price). _isValidSignature (lines 51-56) requires a non-zero _systemAddress, recovers the eth-signed hash with OpenZeppelin ECDSA and compares it with _systemAddress. No ERC-1271 path. setSystemAddress (lines 45-47) is onlyOwner. At the block: _systemAddress 0x1692d2fc28d561f4bc68202171062f0e445f8ff0 (no code, nonce 0, never sent a transaction, presumed live); owner 0x044b031ace17674cbbba6893506d76c6ff1f112e is an EOA with nonce 2; totalSupply 0; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct mint without a signature: mint is the only function that calls _safeMint, and the owner has no mint function (lines 22-68).
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature only recovers and compares (lines 51-56).
- Ruled out: a closed path: totalSupply is 0 of 200, the system key is set, and the owner is a live EOA that can replace it.
- Ruled out: an upgrade path: the contract is not a proxy; the setter is the only way to replace the key.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; withdraw pays out sale proceeds to two fixed addresses and the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
