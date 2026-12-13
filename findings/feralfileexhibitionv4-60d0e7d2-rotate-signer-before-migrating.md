---
id: feralfileexhibitionv4-60d0e7d2-rotate-signer-before-migrating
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
  address: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  name: FeralfileExhibitionV4
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x60d0e7d2ce6558d0a993693c4612ff9a642c5433#code
  copies: 3
  family: 1ac307e47f8a754ba795907d4899e751
  upgradeable: 'no'
  admin: '0x8f3db771cf012e2a81b1a8915c287a5e7a30056b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the sale signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  line: 2055
  has: string public constant codeVersion = "FeralfileExhibitionV4";
  says: the verified source names Feral File's exhibition contract
  for:
  - project
- id: ecdsa
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  lines:
  - 911
  - 917
  has: return reqSigner == _signer;
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  lines:
  - 2439
  - 2442
  has: isValidSignature(message, r_, s_, v_),
  says: buyArtworks reverts unless the sale data is signed by the stored signer
  for:
  - evidence-1
  - what
- id: buy-selling
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  line: 2424
  has: 'require(_selling, "FeralfileExhibitionV4: sale is not started");'
  says: buyArtworks needs the sale to be open
  for:
  - evidence-1
- id: setter
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  lines:
  - 922
  - 925
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stop-transfer
  source: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  file: FeralfileExhibitionV4.sol
  lines:
  - 2286
  - 2289
  has: ) external onlyOwner {
  says: only the owner can stop the sale and move the held artworks out
  for:
  - whose
- id: owner
  call: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  fn: owner()(address)
  is: '0x8f3db771cf012e2a81b1a8915c287a5e7a30056b'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0x8f3db771cf012e2a81b1a8915c287a5e7a30056b'
  min: 8
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-3
  - justification
- id: signer
  call: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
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
  call: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  fn: selling()(bool)
  is: true
  says: the sale is open
  for:
  - what
- id: held
  call: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  is: 2
  says: the contract holds two artworks for sale
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: buy-tx
  tx: '0x5f8c84b830269abfa59e6cf5436af2793862eda0bcebbb34b01ee3cbb886effb'
  to: '0x60d0e7d2ce6558d0a993693c4612ff9a642c5433'
  ok: true
  says: a buyArtworks call that succeeded, so its sale data recovered to the stored signer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60d0e7d2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Feral File exhibition buyArtworks needs one stored signer; sale live; owner
    can setSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Feral File artwork sale refuses its signer if that key moves to real code: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "13bf31858b568dc2716f5be08ef569f1d951233d4b46a61758c537ed64d1d803"
related: []
---

## What happens

This Feral File contract sells artworks it holds only with sale data signed by one stored ECDSA key; if that key's account takes real code, purchases fail. The sale is open and the contract holds two artworks. The owner can replace the key.

## Evidence

- [buyArtworks](https://etherscan.io/address/0x60d0e7d2ce6558d0a993693c4612ff9a642c5433#code) requires an open sale and a signature that recovers to the stored signer.
- A [purchase](https://etherscan.io/tx/0x5f8c84b830269abfa59e6cf5436af2793862eda0bcebbb34b01ee3cbb886effb) went through this signed path.
- The [owner](https://etherscan.io/address/0x8f3db771cf012e2a81b1a8915c287a5e7a30056b), an account in use, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

buyArtworks (lines 2418-2496) requires _selling (2424) and a token held by the contract (2425, 2232-2237), validates the sale data's expiry, then hashes (chainid, this, saleData) and requires isValidSignature (2439-2442), which recovers with OpenZeppelin ECDSA over the eth-signed hash and compares the result with the stored _signer only (911-917). setSigner (922-925) is onlyOwner and rejects the zero address. At block 26,438,999: selling() is true, mintable() is false, balanceOf(this) is 2, so the path is live; signer() is 0xbeb9f810..., an account with no code and nonce 25,740; owner() is 0x8f3db771..., an account with no code and nonce 8. The contract holds no ETH: buyArtworks forwards the payment to revenue recipients and costReceiver within the call. The two artworks it holds can be moved out only by the owner (stopSaleAndTransfer 2286-2321, stopSaleAndBurn 2275-2283) or sold through buyArtworks. With payByVaultContract the vault 0x455464f0... checks a signature of its own; that is the vault's own code and row.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: isValidSignature compares the ECDSA result with _signer only (lines 911-917).
- Ruled out: a direct way to buy without a signature: buyArtworks is the only function that sends a held artwork to a buyer; the owner's stopSaleAndTransfer moves them without a signature, but that is the operator's exit, not a sale.
- Ruled out: closed for good: not the case; the sale is open at the block and holds two artworks.
- Ruled out: a gas fault: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; the dossier lists no replay for this code.
- Ruled out: the two other addresses that run this code have their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
