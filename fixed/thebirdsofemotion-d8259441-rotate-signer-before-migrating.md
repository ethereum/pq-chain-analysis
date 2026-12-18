---
id: thebirdsofemotion-d8259441-rotate-signer-before-migrating
format: 2
title: NFT mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  name: TheBirdsOfEmotion
  code: verified
  code_url: https://etherscan.io/address/0xd8259441810b4fedddc56a987d0acb1417aaf388#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e1189e9b747c3bb7a305d1dfb1b9704cd2a6981'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code, if minting reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  lines:
  - 98
  - 105
  has: ).recover(signature_);
  says: the signature is recovered with ECDSA and compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  line: 85
  has: if (!verifySignature(signature_, "Public")) revert InvalidSignature();
  says: publicMint reverts without a valid signature of the signer
  for:
  - evidence-1
  - what
- id: onlymint
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  line: 90
  has: _mint(msg.sender, quantity_);
  says: the contract's only mint call, inside publicMint
  for:
  - what
- id: rotate
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  lines:
  - 146
  - 149
  has: signerAddress = signerAddress_;
  says: setSignerAddress lets the owner replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setcap
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  lines:
  - 325
  - 327
  has: collectionSize = size;
  says: the owner can change the collection size
  for:
  - what
- id: soldout
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  line: 88
  has: if (_totalMinted() + quantity_ > collectionSize) revert SoldOut();
  says: minting stops when the collection size is reached
  for:
  - what
- id: supply
  call: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  fn: totalSupply()(uint256)
  is: '365'
  says: 365 tokens are minted
  for:
  - what
- id: cap
  call: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  fn: collectionSize()(uint256)
  is: '365'
  says: the cap is 365
  for:
  - what
- id: owner
  call: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  fn: owner()(address)
  is: '0x8e1189e9b747c3bb7a305d1dfb1b9704cd2a6981'
  says: the owner who can replace the signer and raise the cap
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x8e1189e9b747c3bb7a305d1dfb1b9704cd2a6981'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x8e1189e9b747c3bb7a305d1dfb1b9704cd2a6981'
  is: 198
  says: the owner has sent 198 transactions
  for:
  - evidence-2
  - justification
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  is: '1972742319495088211'
  says: what the contract holds is LINK
  for:
  - whose
- id: vrf
  source: '0xd8259441810b4fedddc56a987d0acb1417aaf388'
  file: src/TheBirdsOfEmotion.sol
  lines:
  - 262
  - 265
  has: onlyOwner
  says: the LINK pays for the owner's own randomness request
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-d8259441, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Birds of Emotion: publicMint needs a signature from one stored signer key; the live owner
    can replace it and reopen the sold-out sale by raising the cap. PQ-17 migration notice, INFORMATIONAL from LOW.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint compares ecrecover with the stored signer; setSignerAddress and setCollectionSize owner-only; 365 of 365 minted; owner EOA with 198 txs"
  claims: "1921a595fc9d9e47ddf7efc6254a3690d7ab5dc0675cbf92b37164af151fb8e5"
related: []
---

## What happens

This NFT contract mints new tokens only to buyers who bring an ECDSA signature from one stored signer key. All 365 tokens are minted; the owner can raise the cap and replace the signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [publicMint](https://etherscan.io/address/0xd8259441810b4fedddc56a987d0acb1417aaf388#code) requires a signature that recovers to the stored signer; the owner can replace it with setSignerAddress.
- The [owner](https://etherscan.io/address/0x8e1189e9b747c3bb7a305d1dfb1b9704cd2a6981) is an account without code that has sent 198 transactions.

## Reviewer notes

### Mechanism

publicMint (lines 80-92) is the only path to _mint. It needs saleState Public (set by the owner, lines 129-134, read 1 at the block), msg.sender == tx.origin, and verifySignature (lines 94-106): the signed hash of the minter's address and "Public" is recovered with OpenZeppelin ECDSA.recover and compared with signerAddress (0x12367227..., an account without code and nonce 0, so presumed live). Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts and no one can mint. The owner (EOA, nonce 198) can replace the key with setSignerAddress (lines 146-149). At the block totalSupply equals collectionSize (365), so publicMint reverts SoldOut (line 88) until the owner raises the cap with setCollectionSize (lines 325-327).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (lines 94-106).
- Ruled out: a direct path: the only _mint call is in publicMint (line 90); there is no owner mint.
- Ruled out: path closed for good: the sale is sold out, but the owner is a live EOA (nonce 198) that can raise collectionSize and set the sale state.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA, which calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
