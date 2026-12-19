---
id: nft721a-ca90a81a-rotate-signer-before-migrating
format: 2
title: Bzuki NFT mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints break only if the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0xca90a81a6957414c0e55f7911d015de98757ec01#code
  copies: 2
  family: dc5ec999d65138633084481515c0a399
  upgradeable: 'no'
  admin: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Replace the signer with setSigner before its account moves to real code, if minting is reopened.
evidence_level: executed
checks:
- id: mintok
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0xc19fe20700000000000000000000000000000000000000000000000000000000000000013e7390df4df31ffa4b9294fdf0a15d03fa38c8f418754adfa220d9bea207395700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000de9f9500000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041a50548cb97ed090187a91db5a51280f8a6de2ab082ed5a9cf4bd33263d3a740a6355da19d6f9cf01ce2c6c19a1e0ea1091c10d0b61c888c566470e3f48a2a7991b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000146b71357161356e396675333679707568756e3578000000000000000000000000'
  from: '0xa22b719368a5faf3686f4d526a02269af6cf568e'
  at: 14589816
  is: 0x
  says: just before the real mint of block 14,589,817, its calldata with the signer's signature mints
  for:
  - evidence-1
  - what
- id: mintbad
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0xc19fe20700000000000000000000000000000000000000000000000000000000000000013e7390df4df31ffa4b9294fdf0a15d03fa38c8f418754adfa220d9bea207395700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000de9f9500000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041a50548cb97ed090187a91db5a51280f8a6de2ab082ed5a9cf4bd33263d3a740a6355da19d6f9cf01ce2c6c19a1e0ea1091c10d0b61c888c566470e3f48a2a7991c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000146b71357161356e396675333679707568756e3578000000000000000000000000'
  from: '0xa22b719368a5faf3686f4d526a02269af6cf568e'
  at: 14589816
  reverts_with: Invalid signature!
  says: the same mint with the signature's v changed, which recovers another address, is refused
  for:
  - evidence-1
  - what
- id: recovers
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3e7390df4df31ffa4b9294fdf0a15d03fa38c8f418754adfa220d9bea2073957000000000000000000000000000000000000000000000000000000000000001ba50548cb97ed090187a91db5a51280f8a6de2ab082ed5a9cf4bd33263d3a740a6355da19d6f9cf01ce2c6c19a1e0ea1091c10d0b61c888c566470e3f48a2a799'
  is: '0x000000000000000000000000956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: ecrecover of that mint's hash and signature gives the stored signer
  for:
  - evidence-1
  - what
- id: realtx
  tx: '0x9f5da3c9bfd0419b9955f637385658b473a2019ab9d2ca03b55b318ff5fcf0df'
  to: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  ok: true
  says: a real signed mint that succeeded
  for:
  - evidence-1
- id: signer
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  fn: owner()(address)
  is: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ownerlive
  nonce: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  min: 11
  says: the owner is a key that has sent transactions
  for:
  - justification
  - what
- id: ownercode
  code: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: setsigner
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsignerother
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa22b719368a5faf3686f4d526a02269af6cf568e'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else cannot
  for:
  - justification
  - what
- id: setmax
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0xa35e617f0000000000000000000000000000000000000000000000000000000000000fa0'
  from: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  is: 0x
  says: the owner can raise the cap with setMaxCount at the block
  for:
  - evidence-2
  - what
- id: soldout
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  data: '0xc19fe20700000000000000000000000000000000000000000000000000000000000000013e7390df4df31ffa4b9294fdf0a15d03fa38c8f418754adfa220d9bea207395700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000de9f9500000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041a50548cb97ed090187a91db5a51280f8a6de2ab082ed5a9cf4bd33263d3a740a6355da19d6f9cf01ce2c6c19a1e0ea1091c10d0b61c888c566470e3f48a2a7991b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000146b71357161356e396675333679707568756e3578000000000000000000000000'
  from: '0xa22b719368a5faf3686f4d526a02269af6cf568e'
  reverts_with: The quantity exceeds the stock!
  says: at the block a signed mint stops at the cap before the signature is checked
  for:
  - evidence-2
  - what
- id: airdrop
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  fn: airdrop(address,uint256)()
  args:
  - '0xa22b719368a5faf3686f4d526a02269af6cf568e'
  - 1
  from: '0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223'
  reverts_with: The quantity exceeds the stock!
  says: the owner's airdrop, which takes no signature, passes the owner check and stops at the same cap
  for:
  - what
- id: maxcount
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  fn: maxCount()(uint256)
  is: '3333'
  says: the cap is 3,333
  for:
  - evidence-2
  - what
- id: supply
  call: '0xca90a81a6957414c0e55f7911d015de98757ec01'
  fn: totalSupply()(uint256)
  is: '3333'
  says: 3,333 tokens are minted
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca90a81a6957414c0e55f7911d015de98757ec01'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca90a81a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bzuki (NFT721A): mints need one stored ECDSA signer; dormant (3,333 of 3,333 minted), the owner
    can raise the cap with setMaxCount, replace the signer or airdrop. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bzuki NFT721A: mints need one stored ECDSA signer; dormant (sold out), owner can raise the cap, replace the signer or airdrop. Call checks back each part. PQ-17 INFORMATIONAL."
  claims: "d665819cc2cb1910a3fe07465ffdae493165281fe962afbf118efe4e458432e0"
related: []
---

## What happens

Users mint Bzuki NFTs with an ECDSA signature from one stored signer key; the owner can replace that key or airdrop without it. All 3,333 tokens are minted, so signed mints are dormant until the owner raises the cap. A signer moved to real code would stop them; an EIP-7702 delegation keeps working.

## Evidence

- A [real mint](https://etherscan.io/tx/0x9f5da3c9bfd0419b9955f637385658b473a2019ab9d2ca03b55b318ff5fcf0df) carries a signature that recovers the stored signer; the same mint with another signature is refused.
- The [owner](https://etherscan.io/address/0xf0a89c5eeb9452d9e9ef3743b60d559c2b6b0223) can call setSigner and setMaxCount; the cap of 3,333 is reached.

## Reviewer notes

### Mechanism

In the verified source, mint (lines 43-61) checks the quantity, the cap (_currentIndex + quantity <= maxCount), an unused nonce, that the hash is the sender's own mint hash, then matchAddressSigner (line 93), which compares the stored signer with ecrecover of the hash (line 101). setSigner, setMaxCount and airdrop are onlyOwner; airdrop mints without a signature under the same cap. At block 26,438,999 the supply and maxCount are both 3,333, so mint reverts at the cap; the owner, an account with nonce 11, can raise maxCount and replace the signer. Simulated at block 14,589,816, the real mint's calldata succeeds and the same calldata with v changed reverts Invalid signature!; ecrecover of its hash and signature gives the stored signer 0x956e...ecc8, an account with no code. Mint is not payable and the contract holds no ETH; withdraw is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: matchAddressSigner only compares the ecrecover result (verified source, lines 88-94).
- Ruled out: path closed for good: the cap is reached, but the live owner can raise it with setMaxCount (simulated from the owner at the block).
- Ruled out: a fixed gas amount on the recovery: the source uses the Solidity ecrecover built-in, which forwards all gas.
- Ruled out: source checks: the verifier cannot name contracts/ERC721A.sol because erc721a/contracts/ERC721A.sol also ends with it, so the card rests on calls and simulations; the name NFT721A is the scaffold's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
