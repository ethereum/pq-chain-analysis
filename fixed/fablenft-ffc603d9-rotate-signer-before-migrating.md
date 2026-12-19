---
id: fablenft-ffc603d9-rotate-signer-before-migrating
format: 2
title: Fable NFT whitelist signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace the key, and the sale
  is sold out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  name: FableNFT
  code: verified
  code_url: https://etherscan.io/address/0xffc603d99e349a104c72571fb61a06a3ec93323e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb9d51324e5766505b1078532c17cd31ecc1aa24'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the whitelist signer with setSignerPublicKey before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: contracts/FableNFT.sol
  line: 93
  has: _recoverAddress(msg.sender, signature) == _signerPublicKey
  says: whitelistMint requires the recovered address to equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: contracts/FableNFT.sol
  line: 218
  has: return ECDSA.recover(_hash(account), signature);
  says: the signature is recovered with ECDSA, with no ERC-1271 path
  for:
  - what
- id: setter
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: contracts/FableNFT.sol
  lines:
  - 159
  - 161
  has: function setSignerPublicKey(address signerPublicKey_) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reopen
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: contracts/FableNFT.sol
  lines:
  - 163
  - 165
  has: function setMaxSupply(uint256 maxSupply_) external onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: soldguard
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: contracts/FableNFT.sol
  line: 90
  has: require(totalSupply() < maxSupply, "Sold out");
  says: whitelistMint reverts once totalSupply reaches maxSupply
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  fn: owner()(address)
  is: '0xeb9d51324e5766505b1078532c17cd31ecc1aa24'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0xeb9d51324e5766505b1078532c17cd31ecc1aa24'
  min: 32
  says: the owner account has sent transactions
  for:
  - action
- id: signer
  storage: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  slot: 20
  is: '0x0000000000000000000000001a5a66617a44ffe03f64cf7ebdbf2c5be023e5e4'
  says: the stored signer key is 0x1a5a…e5e4
  for:
  - what
- id: signercode
  code: '0x1a5a66617a44ffe03f64cf7ebdbf2c5be023e5e4'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: soldout
  call: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  fn: totalSupply()(uint256)
  is: '999'
  says: 999 tokens are in circulation
  for:
  - evidence-2
  - justification
  - what
- id: maxsupply
  call: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  fn: maxSupply()(uint256)
  is: '999'
  says: the supply cap is 999
  for:
  - evidence-2
  - justification
  - what
- id: c-burncounter
  storage: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'ERC721A _burnCounter is 0: no token burned yet'
  for:
  - what
- id: c-burn-sel
  selector: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  fn: burn(uint256)
  says: the public burn function is in the runtime code
  for:
  - what
- id: c-burn-src
  source: '0xffc603d99e349a104c72571fb61a06a3ec93323e'
  file: erc721a/contracts/extensions/ERC721ABurnable.sol
  lines:
  - 23
  - 24
  has: _burn(tokenId, true);
  says: burn is public to the token's owner or approved operator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffc603d9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: FableNFT whitelist mint needs one stored signer key; dormant (sold out),
    reopens if the owner raises the cap or a holder burns (added after the refuter''s objection); owner can setSignerPublicKey;
    refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fable NFT whitelist signer must rotate before moving to real code: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this"
  claims: "ef501fde329c2a04d1f37f37434c0d138610c42f2d808638768d4e7ac9fbfeca"
related: []
---

## What happens

FableNFT lets whitelisted buyers mint with a signature from one stored key, checked with ECDSA. All 999 tokens are minted, so the sale is sold out until the owner raises the cap or a holder burns a token. If the key's account takes real code, whitelist mints fail until the owner replaces the key.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xffc603d99e349a104c72571fb61a06a3ec93323e#code) requires the recovered address to equal the stored signer, which the owner replaces with setSignerPublicKey.
- [totalSupply](https://etherscan.io/address/0xffc603d99e349a104c72571fb61a06a3ec93323e#readContract) equals maxSupply, 999, so whitelist mints revert as sold out.

## Reviewer notes

### Mechanism

whitelistMint (FableNFT.sol 85-107) checks, in order: whitelistSalesTimestamp <= now (set to 1676026800, passed), totalSupply() < maxSupply and totalSupply()+amount <= maxSupply (lines 90-91), then ECDSA.recover of the EIP-712 hash of msg.sender (lines 213-219) == _signerPublicKey (line 93), then a per-account cap. Stored signer (slot 20) is 0x1a5a66617a44ffe03f64cf7ebdbf2c5be023e5e4, which has no code and nonce 0. totalSupply is 999 = maxSupply, so the path is dormant. Reopening conditions: the owner (0xeb9d51324e5766505b1078532c17cd31ecc1aa24, an EOA with nonce 32) can call setMaxSupply (lines 163-165), or any holder can burn a token (ERC721ABurnable.burn), which lowers totalSupply (ERC721A line 174). setSignerPublicKey (lines 159-161, onlyOwner) replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverAddress uses ECDSA.recover only (lines 213-219).
- Ruled out: path closed for good: the owner is a live EOA (nonce 32) and setMaxSupply can raise the cap; burns also reopen room.
- Ruled out: a direct path without signature: public mint (lines 52-69) and owner batchMint (lines 71-83) mint without a signature, but neither is the whitelist mint at its price and per-account cap.
- Ruled out: a gas issue: no replays are listed for this code, and ECDSA.recover forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
