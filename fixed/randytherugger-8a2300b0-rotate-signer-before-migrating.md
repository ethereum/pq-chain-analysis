---
id: randytherugger-8a2300b0-rotate-signer-before-migrating
format: 2
title: Whitelist minting stops if the signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist signer's account takes real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  name: RandyTheRugger
  code: verified
  code_url: https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signing key with setWhitelistSigningAddress before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 599
  has: address recoveredAddress = digest.recover(signature);
  says: each randyMint signature is recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 600
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist signing key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 1757
  has: function randyMint(uint _tokenId, bytes calldata _signature) public payable randyWatch requiresWhitelist(_signature){
  says: randyMint is the public mint and requires the whitelist signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 271
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  lines:
  - 579
  - 580
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner
  says: only the owner can replace the stored whitelist signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-decl
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 545
  has: address whitelistSigningKey = address(0);
  says: the whitelist signing key is kept in contract storage
  for:
  - notes
- id: adminmint
  source: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  file: RandyTheRugger.sol
  line: 1748
  has: function adminMint(address[] calldata _receivers, uint _tokenId) public onlyOwner {
  says: the only other mint function is owner-only
  for:
  - notes
- id: no-1271
  bytecode: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: owner
  call: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  fn: owner()(address)
  is: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  says: the owner at the block is 0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  is: 50
  says: the owner account has sent 50 transactions
  for:
  - evidence-2
- id: owner-slot
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0x3'
  is: '0x0000000000000000000000002621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  says: storage slot 3 holds the owner, fixing the layout before slot 4
  for:
  - notes
- id: domain
  call: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8'
  says: DOMAIN_SEPARATOR returns the value stored at slot 5
  for:
  - notes
- id: domain-slot
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0x5'
  is: '0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8'
  says: storage slot 5 holds DOMAIN_SEPARATOR, fixing the layout after slot 4
  for:
  - notes
- id: key
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0x4'
  is: '0x00000000000000000000000057e288f3d3d4d91bd428b64f9b9917e60f2d2fc3'
  says: the stored whitelist signing key at the block is 0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3'
  is: empty
  says: the whitelist signing key's account has no code
  for:
  - evidence-3
  - what
- id: tokens-len
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xc'
  is: 4
  says: randyTokens holds four token ids
  for:
  - evidence-3
  - what
- id: token-id-1
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c7'
  is: 1
  says: randyTokens holds token id 1 at index 0
  for:
  - evidence-3
  - what
- id: token-id-2
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c8'
  is: 2
  says: randyTokens holds token id 2 at index 1
  for:
  - evidence-3
  - what
- id: token-id-3
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c9'
  is: 3
  says: randyTokens holds token id 3 at index 2
  for:
  - evidence-3
  - what
- id: token-id-4
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8ca'
  is: 4
  says: randyTokens holds token id 4 at index 3
  for:
  - evidence-3
  - what
- id: token-flags-1
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c7'
  is: 1
  says: token 1 is validated and not paused (low bytes 0x01)
  for:
  - evidence-3
  - what
- id: token-flags-2
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc24b'
  is: 1
  says: token 2 is validated and not paused (low bytes 0x01)
  for:
  - evidence-3
  - what
- id: token-flags-3
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0x26b4a10d0f0b04925c23bd4480ee147c916e5e87a7d68206a533dad160ac81e4'
  is: 1
  says: token 3 is validated and not paused (low bytes 0x01)
  for:
  - evidence-3
  - what
- id: token-flags-4
  storage: '0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0'
  slot: '0xafafe8948a4ed9d478b1e9a5780b119b5edd00ea7d07bc35bef7c814824eb94d'
  is: 1
  says: token 4 is validated and not paused (low bytes 0x01)
  for:
  - evidence-3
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
- who: r-8a2300b0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RandyTheRugger 0x8a2300b0: randyMint (RandyTheRugger.sol line 1757) requires requiresWhitelist (lines
    583-601), which recovers with ECDSA (line 599) and requires the recovered address to equal the stored whitelistSigningKey
    (line 600); setWhitelistSigningAddress (lines 579-580) is onlyOwner and the owner 0x2621fea5 is a codeless EOA
    (nonce 50). The stored key 0x57e288f3 has no code; four tokens exist and none is paused; no ERC-1271 path. PQ-17
    INFORMATIONAL migration notice (candidate, source). Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: randyMint requires the whitelist signature recovering with ECDSA to the stored whitelistSigningKey; setWhitelistSigningAddress is onlyOwner and the owner is a codeless EOA; the key has no code; four tokens exist and none is paused; no ERC-1271 path; checks all re-ran green at block 26,438,999. PQ-17 INFORMATIONAL migration notice."
  claims: "cc14858deb2f133af316e5b034e682b7f76eaab29a05e8ba04b91aaccb9590cb"
related: []
---

## What happens

RandyTheRugger's randyMint requires an ECDSA signature recovering to the stored whitelist key. The key is set and minting is open; the owner can replace it with setWhitelistSigningAddress. If the key's account takes real code, randyMint reverts until a new key is set; a 7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) recovers each randyMint signature with ECDSA and requires the result to equal the stored whitelist key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) replaces the key and only the [owner](https://etherscan.io/address/0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4) can call it; the owner is an account with no code.
- The stored key is [0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3](https://etherscan.io/address/0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3), an account with no code; four tokens exist and none is paused.

## Reviewer notes

### Mechanism

randyMint (line 1757) carries the requiresWhitelist modifier (lines 583-601): it requires whitelistSigningKey != 0, builds the EIP-712 digest over msg.sender, calls digest.recover(signature) (OpenZeppelin ECDSA, which calls ecrecover at line 271) and requires the recovered address to equal whitelistSigningKey (line 600). setWhitelistSigningAddress (lines 579-580, onlyOwner) replaces the key. Storage layout: ERC1155 takes slots 0-2, Ownable _owner is slot 3 (matches owner()), whitelistSigningKey is slot 4, DOMAIN_SEPARATOR is slot 5 (matches DOMAIN_SEPARATOR()). At the block the owner is an account with no code and nonce 50; the whitelist signing key account has no code; randyTokens holds ids 1 to 4, each validation true and isPaused false. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and randyMint fails for every minter until the owner sets a new key. There is no ERC-1271 path; the only other mint, adminMint, is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e and its shifted form are absent from the runtime code, and the source has no isValidSignature call.
- Ruled out: a direct mint open to users without a signature: adminMint (line 1748) is onlyOwner and mints to receivers the owner names.
- Ruled out: a fixed gas amount below the new price: the path uses the ECDSA library's ecrecover (line 271), which forwards all gas.
- Ruled out: the path closed or dormant: the whitelist key is set at slot 4, tokens 1 to 4 exist and are unpaused, and the owner is a live account (nonce 50, no code) that can call the setter.
- Ruled out: another party holding a signature checked later (signature-rechecked): randyMint checks and uses the signature in the same call, so migrating adds only this notice.
- Ruled out: an EIP-7702 delegation at the key's account: it still recovers under EIP-8151; only real code stops the recovery.
- Ruled out: a proxy or a copy in use elsewhere: the tool's facts show no proxy and one address; this address itself holds the live state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
