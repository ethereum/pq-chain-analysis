---
id: dollfacenft-d80242ce-rotate-signer-before-migrating
format: 2
title: DollFace NFT signed mints stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can replace both signing
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  name: DollFaceNFT
  code: verified
  code_url: https://etherscan.io/address/0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner account takes real code, move the whitelist validator and ownership to keys that stay plain
  accounts.
evidence_level: source
checks:
- id: ecdsa-owner
  source: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  file: DollFaceNFT.sol
  line: 1779
  has: return owner() == ecrecover(keccak256(abi.encodePacked(prefix, hash)),_v,_r,_s);
  says: free-mint signatures must recover to owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-validator
  source: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  file: DollFaceNFT.sol
  line: 1786
  has: return PUBLICWHITELISTVALIDATOR == ecrecover(keccak256(abi.encodePacked(prefix, hash)),_v,_r,_s);
  says: whitelist signatures must recover to the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: set-validator
  source: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  file: DollFaceNFT.sol
  lines:
  - 1733
  - 1735
  has: PUBLICWHITELISTVALIDATOR = _newWallet;
  says: the owner replaces the whitelist validator
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  file: DollFaceNFT.sol
  lines:
  - 431
  - 434
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the free-mint key, to another account
  for:
  - action
  - evidence-2
  - justification
- id: set-pause
  source: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  file: DollFaceNFT.sol
  lines:
  - 1705
  - 1711
  has: function setPauseFree(bool _newPause) public onlyOwner {
  says: the owner sets the whitelist and free pause flags
  for:
  - what
- id: validator
  storage: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  slot: '0x11'
  is: '0x000000000000000000000000254a338013cdc3d691bfbe00c5674581a746fa45'
  says: the stored whitelist validator is the owner's address
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  fn: owner()(address)
  is: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  says: the owner, whose key signs free mints
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  is: 75
  says: the owner key has sent 75 transactions
  for:
  - notes
- id: pauses
  storage: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  slot: '0x16'
  is: '0x0000000000000000000000000000000000000000000000000000000000010101'
  says: the main, whitelist and free pause flags are all set
  for:
  - what
- id: wl-off
  call: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  fn: isWhitelistSaleActive()(bool)
  is: false
  says: the whitelist sale is not active
  for:
  - what
- id: free-off
  call: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  fn: isFreeSaleActive()(bool)
  is: false
  says: the free sale is not active
  for:
  - what
- id: supply
  call: '0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b'
  fn: totalSupply()(uint256)
  is: 400
  says: 400 tokens are minted, below both caps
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
- who: r-d80242ce, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: DollFaceNFT whitelist and free mints check the owner''s key; the owner can setPublicWhitelistValidator
    and transferOwnership; sales paused but can reopen. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "339a543f3f311832dae517ffd818723da818ef3cfdf226f8fe18fcf73b9e37bc"
related: []
---

## What happens

DollFaceNFT lets buyers mint at a whitelist or free price with a signature that ECDSA must recover to its owner's key. All three sales are paused; the owner can reopen them. If the owner's account takes real code, these signatures stop matching; an EIP-7702 delegation keeps working.

## Evidence

- [isValidAccessMessage and isValidAccessMessagePublicSale](https://etherscan.io/address/0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b#code) compare the ECDSA signer with owner() and with the stored validator.
- The [stored validator](https://etherscan.io/address/0xd80242ce8fe4b9ffcfcd417b6919f0e972b14f7b#code) is the owner's address; setPublicWhitelistValidator and transferOwnership replace them.

## Reviewer notes

### Mechanism

whitelistMint (line 1626) runs onlyValidAccessPublic, which requires isValidAccessMessagePublicSale (lines 1782-1787): ecrecover over the prefixed hash of this contract and msg.sender must equal PUBLICWHITELISTVALIDATOR (storage slot 17). freeMint (line 1651) runs onlyValidAccess, which requires isValidAccessMessage (lines 1775-1780): the recovered address must equal owner(). At the block slot 17 and owner() are both 0x254a338013cdc3d691bfbe00c5674581a746fa45, an account without code (nonce 75). The owner can replace the validator with setPublicWhitelistValidator (lines 1733-1735) and itself with transferOwnership (lines 431-434); both check msg.sender only, so they stay callable after the owner's account takes real code. The three pause flags (slot 22, 0x010101) are all set; setPauseWhiteList and setPauseFree (onlyOwner) lift them. 400 tokens are minted, below MAX_SERIES 4500 and MAX_FREE 1000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: lines 1775-1787 compare the ecrecover result only.
- Ruled out: path closed for good: the sales are paused, but the owner is an account without code with nonce 75, and owner-only setters lift each pause (lines 1701-1711); supply is 400, below both caps.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards the available gas; no constant gas amount.
- Ruled out: a direct path: mint() (lines 1608-1624) sells at the main price without a signature, but it is a different price and is paused too; it does not replace the whitelist or free price.
- Ruled out: value: the tool reads 0 ETH and 0 priced tokens; withdrawAll sends ETH to the payable wallet; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
