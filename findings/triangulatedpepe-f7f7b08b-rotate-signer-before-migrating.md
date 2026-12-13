---
id: triangulatedpepe-f7f7b08b-rotate-signer-before-migrating
format: 2
title: NFT presale signer must rotate before moving its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code (an EIP-7702 delegation still works); the owner can
  set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  name: TriangulatedPepe
  code: verified
  code_url: https://etherscan.io/address/0xf7f7b08b8fe6e197c934216feb269aad5b045e16#code
  copies: 2
  family: c3ae918df071e4137d718de7a946b0b0
  upgradeable: 'no'
  admin: '0x33a34e27a81436ba9d79276406a285e89a8bd8a8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 341
  - 343
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: message
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 376
  has: keccak256(abi.encode(msg.sender, maximumAllowedMints)) ==
  says: the signed message is the buyer's address and allowance
  for:
  - what
- id: verify-call
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 381
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signer check
  for:
  - evidence-1
  - what
- id: active-req
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 355
  has: require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint runs only while the presale flag is set
  for:
  - what
- id: setter
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 325
  - 331
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner-only setPresaleSignerAddress replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 272
  - 277
  has: function setPresaleState(bool _saleActiveState) external onlyOwner {
  says: the owner can switch the presale on again
  for:
  - evidence-2
  - what
- id: nft
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 17
  - 18
  has: ERC721A,
  says: the contract is an ERC721A NFT collection
  for:
  - what
- id: ecdsa-lib
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 27
  has: using ECDSA for bytes32;
  says: recover is OpenZeppelin's ECDSA library
  for:
  - evidence-1
  - what
- id: pause-hook
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 455
  has: ) internal override(ERC721A) whenNotPaused {
  says: every mint and transfer hook requires the contract not to be paused
  for:
  - what
- id: public-flag
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  line: 248
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: the public mint is gated by its own flag
  for:
  - notes
- id: gift-owner
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 183
  - 186
  has: onlyOwner
  says: gift is the owner's act
  for:
  - notes
- id: no1271
  bytecode: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  has: 1626ba7e
  absent: true
  says: the code never calls the ERC-1271 selector
  for:
  - evidence-1
- id: no1271-shifted
  bytecode: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
- id: active
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is switched off at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens are minted
  for:
  - evidence-2
  - what
- id: cap
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: PRESALE_MAX_SUPPLY()(uint256)
  is: 69
  says: the presale cap is 69 tokens
  for:
  - evidence-2
  - what
- id: per-address
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: presaleMintsAllowedPerAddress()(uint256)
  is: 1
  says: each address may mint one presale token
  for:
  - what
- id: per-tx
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: presaleMintsAllowedPerTransaction()(uint256)
  is: 69
  says: a presale transaction may mint up to 69
  for:
  - what
- id: owner
  call: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  fn: owner()(address)
  is: '0x33a34e27a81436ba9d79276406a285e89a8bd8a8'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  slot: '0xe'
  is: '0x000000000000000000000000b2d1a1c0e893545141513c2a8b9890a4ab7878e7'
  says: presaleSignerAddress (slot 14) is 0xb2d1…78e7
  for:
  - what
- id: owner-code
  code: '0x33a34e27a81436ba9d79276406a285e89a8bd8a8'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: signer-code
  code: '0xb2d1a1c0e893545141513c2a8b9890a4ab7878e7'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: whose
  source: '0xf7f7b08b8fe6e197c934216feb269aad5b045e16'
  file: TriangulatedPepe.sol
  lines:
  - 374
  - 385
  has: require(msg.value == presalePrice * numTokens
  says: the presale minter pays the price and the token is minted to msg.sender
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7f7b08b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TriangulatedPepe NFT: presaleMint accepts only an ECDSA signature from the stored presale signer
    (no code), which the owner (no code) replaces with setPresaleSignerAddress; no ERC-1271 path: PQ-17 INFORMATIONAL.
    Dormant at block 26438999: the presale flag is off and the owner can turn it on; not paused, 7 of 69 presale
    tokens minted. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires ECDSA recover == presaleSignerAddress (TriangulatedPepe.sol 341-343, 381), no 1271 path; onlyOwner setPresaleSignerAddress (325-331) and setPresaleState (272) per node reads"
  claims: "9733abed628275d1e40f882722a69b41c6546ebeacbaaf2430b7376491df7156"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the presale minter pays the price and the token is minted to msg.sender, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0c2f8e9c2bb571935e1a2d0e246f704b9f185b62ba03668561805390e1799b40"
related: []
---

## What happens

This NFT collection's allowlist presale mints only when the stored presale signer has signed the buyer's address and allowance with ECDSA. The presale is off at the block; the owner can reopen it. If the signer's account moves to real code, presale mints fail until the owner sets a new signer.

## Evidence

- [presaleMint](https://etherscan.io/address/0xf7f7b08b8fe6e197c934216feb269aad5b045e16#code) checks an ECDSA signature against the stored presale signer, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x33a34e27a81436ba9d79276406a285e89a8bd8a8) can replace the signer and reopen the presale, now off, with 7 tokens minted of a presale cap of 69.

## Reviewer notes

### Mechanism

presaleMint (TriangulatedPepe.sol 349-390) requires isPresaleActive (355), the per-transaction and per-address caps, the signed maximumAllowedMints, totalSupply + n <= PRESALE_MAX_SUPPLY and the price; messageHash must equal keccak256(abi.encode(msg.sender, maximumAllowedMints)) (376); verifySignerAddress (336-344) compares presaleSignerAddress with ECDSA.recover of the eth-signed hash, required at 381. Minting runs _beforeTokenTransfers, which is whenNotPaused (455). setPresaleSignerAddress (325-331, onlyOwner) replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the ERC-1271 selector is absent from the code, in both forms.
- Ruled out: a direct twin: mint is a public sale gated by its own flag (248); gift is onlyOwner (183-186). Neither is the signed allowlist mint by the buyer.
- Ruled out: the path being closed for good: the presale flag is off but the owner (an account without code) can set it with setPresaleState; minting is not paused, totalSupply is below PRESALE_MAX_SUPPLY, both caps are above zero and the signer is set.
- Ruled out: an implementation used only through proxies: not a proxy, and 7 tokens exist at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the presale's own payment and mint-to-caller lines (task #2225).
