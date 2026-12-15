---
id: upgradeablenft-230152b8-signed-shortcut-lost
format: 2
title: Ecoin NFT holders lose signed transfers when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed transfers stop for a holder whose account takes real code; direct ERC-721 transfers still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  name: UpgradeableNFT
  code: verified
  code_url: https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code
  proxy_of: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe632ba715a8b6f394691aaa8a9f88192faf425f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use direct ERC-721 transfers, or add an ERC-1271 check to transferWithSig, before they move
  to real code.
evidence_level: source
checks:
- id: sigfn
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: src/UpgradeableNFT.sol
  lines:
  - 172
  - 183
  has: _consumeTransferAuth(owner, to, tokenId, timestamp, nonce, signature);
  says: transferWithSig checks the holder's signature and then transfers the token
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: src/UpgradeableNFT.sol
  lines:
  - 240
  - 241
  has: require(recovered == owner, "invalid signature");
  says: the transfer signature is recovered with ECDSA and must equal the token's holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transferfrom
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC721/ERC721Upgradeable.sol
  lines:
  - 138
  - 144
  has: address previousOwner = _update(to, tokenId, _msgSender());
  says: transferFrom moves a token authorised by the caller, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC721/ERC721Upgradeable.sol
  lines:
  - 189
  - 193
  has: (owner == spender || isApprovedForAll(owner, spender) || _getApproved(tokenId) == spender);
  says: the holder itself or an approved operator may transfer directly
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: src/UpgradeableNFT.sol
  line: 269
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - action
- id: owner
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: owner()(address)
  is: '0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4'
  is: 14
  says: the owner has sent 14 transactions, a live key
  for:
  - action
- id: nextid
  storage: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: '_nextId is 11: ten tokens have been minted'
  for:
  - what
- id: token10
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: ownerOf(uint256)(address)
  args:
  - 10
  is: '0x8cb4991b1d2e1aab906682e0706a5ba4c533afe3'
  says: token 10 exists
  for:
  - what
- id: token11
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: ownerOf(uint256)(address)
  args:
  - 11
  reverts: true
  says: token 11 does not exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-230152b8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agrees: Ecoin proxy transferWithSig accepts only an ECDSA signature from the token holder,
    no ERC-1271; the holder keeps the direct transferFrom, so a signed-shortcut notice, INFORMATIONAL'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithSig requires ECDSA.recover to equal ownerOf (UpgradeableNFT.sol:240-241) with no ERC-1271 branch, and the inherited transferFrom lets the holder move the token directly."
  claims: "0e19eb379bb30e50719fe21b71494862e458712aa4220884df90b9822a0e9356"
related: []
---

## What happens

This NFT contract lets anyone move a token with an EIP-712 signature that recovers with ECDSA to the token's holder; ten tokens exist. A holder whose account takes real code loses this signed transfer and keeps the direct ERC-721 transfer; an EIP-7702 delegation keeps working.

## Evidence

- [transferWithSig](https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code) recovers the signature with ECDSA and requires it to equal the token's holder.
- [transferFrom](https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code) lets the holder or an approved operator move the token without a signature.

## Reviewer notes

### Mechanism

transferWithSig (UpgradeableNFT.sol lines 172-183) reads ownerOf(tokenId) and calls _consumeTransferAuth (lines 218-245): it requires an unused nonce for the holder and a timestamp within 30 minutes, builds the EIP-712 Transfer struct hash, recovers the signer with ECDSA.recover (line 240) and requires it to equal the holder (line 241), then _safeTransfer moves the token. There is no ERC-1271 or code-size branch. The inherited ERC-721 transferFrom (ERC721Upgradeable.sol lines 138-148) calls _update with _msgSender() as auth, and _isAuthorized (lines 189-193) accepts the holder itself, an operator approved for all, or the token's approved address; so a holder with real code moves its token by a direct call from its own code. At the block _nextId (slot 0) is 11: tokens 1 to 10 exist (ownerOf(10) answers, ownerOf(11) reverts). The owner 0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4 (no code, nonce 14) can upgrade the implementation through _authorizeUpgrade (line 269, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: _consumeTransferAuth uses ECDSA.recover only (lines 239-241).
- Ruled out: breaks by itself under EIP-8151: ECDSA.recover forwards all gas to the precompile, and the dossier lists no replays.
- Ruled out: an unused implementation: this address is the proxy in use with ten tokens minted; no other proxy of this code is listed in copies_at_block.tsv.gz or runs.tsv.gz.
- Ruled out: the signed mint path (lines 185-216) trusts the stored signer: a separate notice already filed for this address, not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
