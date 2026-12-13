---
id: feralfileexhibitionv4-1-393f21c6-rotate-signer-before-migrating
format: 2
title: Feral File artwork sale refuses its signer if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code (an EIP-7702 delegation works); the owner can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x393f21c615314a346c383cce4d708a8ee270a312'
  name: FeralfileExhibitionV4_1
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x393f21c615314a346c383cce4d708a8ee270a312#code
  copies: 19
  family: af8e3aadb88f31bef1d95178418b011d
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the sale signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/FeralfileArtworkV4_1.sol
  line: 6
  has: contract FeralfileExhibitionV4_1 is FeralfileExhibitionV4 {
  says: the verified contract is FeralfileExhibitionV4_1
  for:
  - name
  - what
- id: team
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/FeralfileArtworkV4.sol
  line: 35
  has: string public constant codeVersion = "FeralfileExhibitionV4";
  says: the verified source names Feral File's exhibition contract
  for:
  - project
- id: ecdsa
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/ECDSASigner.sol
  lines:
  - 27
  - 33
  has: return reqSigner == _signer;
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/FeralfileArtworkV4_1.sol
  line: 113
  has: if (!isValidSignature(message, r_, s_, v_)) {
  says: buyArtworks reverts unless the sale data is signed by the stored signer
  for:
  - evidence-1
  - what
- id: buy-selling
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/FeralfileArtworkV4_1.sol
  line: 98
  has: 'require(_selling, "FeralfileExhibitionV4: sale is not started");'
  says: buyArtworks needs the sale to be open
  for:
  - evidence-1
- id: setter
  source: '0x393f21c615314a346c383cce4d708a8ee270a312'
  file: contracts/ECDSASigner.sol
  lines:
  - 38
  - 40
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 576
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored sale signer
  for:
  - what
- id: signer-code
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: selling
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: selling()(bool)
  is: false
  says: the sale is not open
  for:
  - what
- id: mintable
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: mintable()(bool)
  is: true
  says: startSale was never called (it sets mintable to false)
  for:
  - what
- id: held
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: balanceOf(address)(uint256)
  args:
  - '0x393f21c615314a346c383cce4d708a8ee270a312'
  is: 0
  says: the contract holds no artwork to sell
  for:
  - evidence-3
  - what
- id: series-max
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: seriesMaxSupply(uint256)(uint256)
  args:
  - 1
  is: 1
  says: series 1 has a cap of one artwork
  for:
  - evidence-3
  - what
- id: series-total
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: seriesTotalSupply(uint256)(uint256)
  args:
  - 1
  is: 1
  says: series 1 is fully minted
  for:
  - evidence-3
  - what
- id: holder
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xc9da6ea160a3cef38f38ea65a6b682eff44f7154'
  says: token 0 is held by a collector, not the contract
  for:
  - what
- id: mint-log
  logs: '0x393f21c615314a346c383cce4d708a8ee270a312'
  topic: '0x407d7da1d3b2b1871fbfa2b5b1c4657a3cc5711d3023c552798551c7ee301eea'
  from: 21077512
  to: 21079511
  count: 1
  says: one NewArtwork event in the 2,000 blocks from deployment
  for:
  - evidence-3
- id: mint-tx
  tx: '0x7a01f77f61529e31ea4024815827e519546aabf523734065e73704989e945584'
  to: '0x393f21c615314a346c383cce4d708a8ee270a312'
  ok: true
  says: the mint of token 0 to a collector
  for:
  - evidence-3
- id: deploy-tx
  tx: '0x4a2112869c072f97f42e7d4aa49f70b83df0d7ae05fafe84eaac1362ed1dfe7e'
  ok: true
  says: the deployment, whose input sets one series, id 1, with a cap of 1
  for:
  - notes
- id: burnable
  call: '0x393f21c615314a346c383cce4d708a8ee270a312'
  fn: burnable()(bool)
  is: true
  says: the holder can burn the artwork, which frees the series slot
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x393f21c615314a346c383cce4d708a8ee270a312'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-393f21c6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Feral File artwork sale: sales need one stored ECDSA key; dormant (never started; its one artwork
    is held by a collector, and a burn would let the owner mint and sell); the owner can replace the key. PQ-17
    INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Feral File sale: sales need one stored ECDSA key; dormant (never started, series cap 1 held by a collector; a burn frees it and the owner can mint and start); owner can replace key. PQ-17 INFORMATIONAL."
  claims: "395c0f0a97f6b3c31e221ab580201ec93bedffa921f8b66ea2c7e9202178e817"
related: []
---

## What happens

This Feral File contract sells its artworks only with sale data signed by one stored ECDSA key; if that key's account takes real code, sales fail. The sale is dormant: it never started and its one artwork belongs to a collector. The owner can replace the key.

## Evidence

- [buyArtworks](https://etherscan.io/address/0x393f21c615314a346c383cce4d708a8ee270a312#code) requires an open sale and a signature that recovers to the stored signer.
- The [owner](https://etherscan.io/address/0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6), an account in use, can replace the signer with setSigner.
- The [only mint](https://etherscan.io/tx/0x7a01f77f61529e31ea4024815827e519546aabf523734065e73704989e945584) sent token 0 of series 1, whose cap is 1, to a collector; the contract holds no token, so nothing is for sale.

## Reviewer notes

### Mechanism

buyArtworks (FeralfileArtworkV4_1.sol 92-183) requires _selling (98) and a token held by the contract (99), then recovers the signature over (chainid, this, saleData) with ECDSA and compares it with the stored _signer (ECDSASigner.sol 27-33; 113). setSigner (ECDSASigner.sol 38) is onlyOwner. At block 26,438,999 selling() is false and mintable() is true, so the sale never started; balanceOf(this) is 0. startSale/resumeSale (V4 220-238) need a token held by the contract. Only mintArtworks (owner or trustees, V4 539-549, while mintable) can put one there, and it needs a series with room (V4 567). The deployment input sets one series, id 1, max 1; seriesMaxSupply(1) and seriesTotalSupply(1) are both 1: token 0 was minted to 0xcd8b07fb… at block 21,077,880 and is now held by 0xc9da6ea1…, an account without code. The path reopens only if that holder burns token 0 (burnable is true) and the owner then mints to the contract and starts a sale; the signer must then sign the sale data. With payByVaultContract the vault 0x455464f0… also checks a signature of its own; that is the vault's own code.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: isValidSignature compares the ECDSA result with _signer only (ECDSASigner.sol 27-33).
- Ruled out: a direct way to buy without a signature: buyArtworks is the only function that sells a token held by the contract; the owner's mint path bypasses it but the only series is full.
- Ruled out: closed for good: not shown; token 0's holder can burn it, freeing the series slot, and the live owner can then mint to the contract and start a sale.
- Ruled out: a gas fault: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; the dossier lists no replay of this address.
- Ruled out: the 18 other addresses that run this code have their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
