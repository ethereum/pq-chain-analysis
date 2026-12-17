---
id: space-62cb4195-rotate-signer-before-migrating
format: 2
title: Space withdraw signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed path not active at the block; withdraw stops for a signer with real code until the owner replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  name: Space
  code: verified
  code_url: https://etherscan.io/address/0x62cb4195bbfe6467ac262b573479040c20c83733#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner add signers with addSigner and rotate them with removeSigner and addSigner before a signer's
  account takes real code.
evidence_level: source
checks:
- id: code
  code: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  is: contract
  bytes: 10034
  says: this address holds 10,034 bytes of contract code
  for:
  - notes
- id: withdraw-fn
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1392
  has: function withdraw(uint256 tokenId, uint256 expires, uint8 v, bytes32 r, bytes32 s) public whenNotPaused returns
    (bool) {
  says: withdraw takes a signature and is blocked while paused
  for:
  - evidence-1
  - what
- id: withdraw-expiry
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1393
  has: require(expires > now);
  says: an expired signature is refused
  for:
  - what
- id: withdraw-hash
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1394
  has: bytes32 h = keccak256(abi.encodePacked(msg.sender, tokenId, expires));
  says: the signed hash binds the caller, token id and expiry
  for:
  - what
- id: withdraw-recover
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1395
  has: address signer = ecrecover(h, v, r, s);
  says: withdraw recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-require
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1396
  has: require(isSigner(signer));
  says: the recovered address must be a stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-mint
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 1397
  has: _mint(msg.sender, tokenId);
  says: a valid signature mints the token to the caller
  for:
  - evidence-1
  - what
- id: is-signer
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 213
  - 215
  has: return signers.has(account);
  says: isSigner reads the stored signer set
  for:
  - evidence-1
  - what
- id: roles-has
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 182
  - 189
  has: require(account != address(0)); return role.bearer[account];
  says: the signer lookup requires a non-null account and reads the signer mapping
  for:
  - justification
  - what
- id: add-signer
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 1421
  - 1423
  has: function addSigner(address account) public onlyOwner { super._addSigner(account); }
  says: addSigner adds a signer and only the owner may call it
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: remove-signer
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 1425
  - 1427
  has: function removeSigner(address account) public onlyOwner { super._removeSigner(account); }
  says: removeSigner removes a signer and only the owner may call it
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 107
  - 110
  has: modifier onlyOwner() { require(isOwner()); _; }
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: is-owner
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 115
  - 117
  has: return msg.sender == _owner;
  says: isOwner compares the caller with the stored owner
  for:
  - action
  - what
- id: owner-slot
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: owner()(address)
  override:
    '0x62cb4195bbfe6467ac262b573479040c20c83733':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000041b': '0x000000000000000000000000000000000000000000000000000000000000dead'
  is: '0x000000000000000000000000000000000000dEaD'
  says: 'slot 1051 is _owner: setting it makes owner() return that address'
  for:
  - notes
- id: gap-decl
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 11
  has: uint256[1000] private ______gap;
  says: Gap reserves the first 1,000 storage slots
  for:
  - notes
- id: init-decl
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  line: 33
  has: bool private initialized;
  says: Initializable's initialized flag follows in slot 1000
  for:
  - notes
- id: paused-false
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply-zero
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() is 0 at the block
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x62cb4195bbfe6467ac262b573479040c20c83733'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at its pinned commit: ecrecover rejects real code, 7702 delegations still recover'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: space-mint
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 1382
  - 1385
  has: function mint(address to, uint256 tokenId) public whenNotPaused returns (bool) { return super.mint(to, tokenId);
    }
  says: Space's mint forwards to the minter-only mint
  for:
  - notes
- id: minter-mint
  source: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  file: Space.sol
  lines:
  - 1165
  - 1175
  has: public onlyMinter returns (bool) { _mint(to, tokenId); return true; }
  says: mint is restricted to minters
  for:
  - notes
- id: signer-probe
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: isSigner(address)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  override:
    '0x62cb4195bbfe6467ac262b573479040c20c83733':
      stateDiff:
        '0xb3a82bba294d0a99aa1fbceee99602802cbacbc2849330f543f2a1cf4db7a678': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: with a test key's signer mapping slot set to 1, isSigner returns true
  for:
  - notes
- id: withdraw-positive
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: withdraw(uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - 1
  - 2000000000
  - 28
  - '0xaf13b5509c9bb6f6fb69327ae670b599a7f1db211799da2599199db2a91f6515'
  - '0x60a42217240615714162aeb0213a60e84dd56814088ddb29b69b7e0f71334774'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x62cb4195bbfe6467ac262b573479040c20c83733':
      stateDiff:
        '0xb3a82bba294d0a99aa1fbceee99602802cbacbc2849330f543f2a1cf4db7a678': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: with that test key in the signer set, its signature mints token 1 to the caller
  for:
  - evidence-2
  - what
- id: withdraw-unregistered
  call: '0x62cb4195bbfe6467ac262b573479040c20c83733'
  fn: withdraw(uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - 1
  - 2000000000
  - 28
  - '0xaf13b5509c9bb6f6fb69327ae670b599a7f1db211799da2599199db2a91f6515'
  - '0x60a42217240615714162aeb0213a60e84dd56814088ddb29b69b7e0f71334774'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: without that key in the signer set, the same signature reverts
  for:
  - evidence-2
  - justification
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
- who: r-62cb4195, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Space 0x62cb4195: withdraw mints an NFT on an ECDSA signature recovering to a stored signer; the
    path is not active at the block and the owner can add and remove signers with addSigner and removeSigner (onlyOwner).
    A signer with real code is refused; INFORMATIONAL PQ-17 migration notice. Correction: removed the setup-state
    and owner-slot wording and framed the path as not active; refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw's ecrecover\u2192isSigner\u2192_mint (Space.sol:1392-1397) and owner-only addSigner/removeSigner (1421-1427) match the card; every listed check re-ran ok at block 26438999."
  claims: "6bc1cb564a02647ad7e773953c155429470547c638314f5027b3f5a6154a4cbc"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw's ecrecover\u2192isSigner\u2192_mint (Space.sol:1392-1397) and owner-only addSigner/removeSigner (1421-1427) match the card; every listed check re-ran ok at block 26438999."
  claims: "6bc1cb564a02647ad7e773953c155429470547c638314f5027b3f5a6154a4cbc"
related: []
---

## What happens

Space's withdraw mints an NFT on an unexpired ECDSA signature from a stored signer. The path is not active at the block; the owner can add a signer with addSigner and remove one with removeSigner. A signer with real code is refused until its key is replaced; an EIP-7702 delegation still recovers.

## Evidence

- [withdraw](https://etherscan.io/address/0x62cb4195bbfe6467ac262b573479040c20c83733#code) recovers the signer with ecrecover, requires a stored signer and mints the token to the caller; addSigner and removeSigner are owner-only.
- [withdraw](https://etherscan.io/address/0x62cb4195bbfe6467ac262b573479040c20c83733#code) reverts at the block for a signature that is not in the signer set; the owner can add a signer with addSigner.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md): ecrecover returns nothing for accounts with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

Space is a non-upgradeable ERC721 (Space.sol lines 1369-1428). withdraw (lines 1392-1399) hashes keccak256(msg.sender, tokenId, expires), recovers the signer with ecrecover (line 1395), requires isSigner(signer) (line 1396) and mints tokenId to the caller (line 1397). isSigner (lines 213-215) calls Roles.has (lines 182-189): require(account != address(0)), then the signers mapping. Space's addSigner and removeSigner (lines 1421-1427) override SignerRole's and are onlyOwner (lines 107-110; isOwner line 116 compares msg.sender with _owner). The withdraw path is not active at the block: paused() is false, totalSupply() is 0, and withdraw reverts for a signature that is not in the signer set; with a signer in the set, the same signature mints. Under EIP-8151 ecrecover returns empty output for an account with real code; Solidity 0.4.24 clears the 32-byte output slot before the call, so signer is address(0) and isSigner(0) reverts at require(account != address(0)); withdraw fails for that signer until the owner adds a new key, while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: withdraw calls ecrecover directly (Space.sol line 1395) and neither isValidSignature selector is in the runtime code.
- Ruled out: A fixed gas amount that breaks on activation day: the source fixes no gas for the recovery and the dossier holds no replay for this row.
- Ruled out: A second recovery site: ecrecover appears only in withdraw (line 1395); no other function recovers a signature.
- Ruled out: A direct path without a signer: withdraw always requires isSigner(signer) (line 1396); mint and mintWithTokenURI are onlyMinter.
- Ruled out: A closed path: no; the withdraw path is not active at the block, and the owner can add a signer with addSigner.
- Ruled out: An address in use elsewhere: not a proxy (no proxy slots, no DELEGATECALL), no token minted, and the row lists one address for this code.
- Ruled out: A signature checked after another party relied on it: withdraw checks the signature in the same call that mints.
- Ruled out: A replay or real transaction: the dossier has no scan or replays and the row records no call in 90 days, so none is cited; evidence stays source.
- Ruled out: A team: no verified source line or chain answer names a team, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
