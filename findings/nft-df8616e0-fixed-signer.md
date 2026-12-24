---
id: nft-df8616e0-fixed-signer
format: 2
title: NFT signed mint stops if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xdf8616e0e20192e82379ff27279f1da01b70d83c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15bdeb0cd277a8001627215362f1e695fb0ea610'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, let minters in with setWhitelist or setPublicMintTime instead
  of signed mints.
evidence_level: source
checks:
- id: recover
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: wooonen721a.sol
  lines:
  - 237
  - 244
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid signer");
  says: publicMint mints only when the recovered address is cSigner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: immutable
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: wooonen721a.sol
  line: 224
  has: address public immutable cSigner;
  says: cSigner is immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: wooonen721a.sol
  line: 229
  has: cSigner = 0x32715879DD1fFBFa99F0A54F802E163FBA4fDE29;
  says: the constructor fixes the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  fn: cSigner()(address)
  is: '0x32715879DD1fFBFa99F0A54F802E163FBA4fDE29'
  says: the signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x32715879dd1ffbfa99f0a54f802e163fba4fde29'
  is: empty
  says: the signer has no code
  for:
  - what
- id: setwl
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: wooonen721a.sol
  lines:
  - 246
  - 267
  has: function setWhitelist(uint256 num,address user) public onlyOwner {
  says: the owner can allot mints that whiteMint gives without a signature
  for:
  - action
- id: setflag
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: wooonen721a.sol
  lines:
  - 254
  - 262
  has: function setPublicMintTime(bool flag) public onlyOwner {
  says: the owner can open mint, which needs no signature
  for:
  - action
- id: owner
  call: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  fn: owner()(address)
  is: '0x15bdEb0Cd277a8001627215362F1E695fb0EA610'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  nonce: '0x15bdeb0cd277a8001627215362f1e695fb0ea610'
  is: 7
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: supply
  call: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  fn: totalSupply()(uint256)
  is: '2'
  says: two tokens are minted
  for:
  - what
- id: flag
  call: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  fn: publicMintflag()(bool)
  is: 'false'
  says: the unsigned public mint is off
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: '0xdf8616e0e20192e82379ff27279f1da01b70d83c'
  file: 'wooonen721a.sol'
  line: 240
  has: 'bytes32 digest = sha256(abi.encodePacked(msg.sender, num.toString()));'
  says: 'the signed data names the caller, so the user sends the call'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-df8616e0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT (verified): publicMint mints only with an ECDSA signature from cSigner, fixed in the code
    with no setter. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account to
    code). whiteMint (owner-set amounts) and mint (owner-switched) need no signature but are different acts on other
    terms (#591). Barely used: 2 minted, public mint off, holds no ETH. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint requires ecrecover to equal immutable cSigner fixed in constructor (wooonen721a.sol:224,229,237-244); signer has no code"
  claims: "fad23f6fa8cfad64267c91ec77635d9a830ddbae294bcb0adf4b022b203da6c2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "366518d158d3b475ec9e9c0eee8113faf97d7e3f60b44123cab6f17e3215c810"
related: []
---

## What happens

publicMint mints to a caller only with an ECDSA signature of a signer fixed at deployment. The signer is a plain account today; if it takes real code, signed mints stop. Two tokens exist; public minting is off and the contract holds no ETH. Minters can't make the key vouch.

## Evidence

- [publicMint](https://etherscan.io/address/0xdf8616e0e20192e82379ff27279f1da01b70d83c#code) requires ecrecover of the caller's digest to equal the immutable cSigner.

## Reviewer notes

### Mechanism

publicMint (lines 237-244) hashes msg.sender and num with sha256, requires ecrecover(digest, v, r, s) == cSigner, marks the caller claimed and mints num tokens. cSigner is immutable (line 224) and set to a constant in the constructor (line 229); no function writes it and the contract is not a proxy. Two other mint paths need no signature: whiteMint (246-251) for amounts the owner sets with setWhitelist (264-267), and mint (254-258) when the owner turns on publicMintflag with setPublicMintTime (260-262). The owner is a plain account. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: publicMint compares the recovered address with cSigner only (line 241).
- Ruled out: locked funds: the contract holds no ETH, and withdraw (296-299) needs only the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
