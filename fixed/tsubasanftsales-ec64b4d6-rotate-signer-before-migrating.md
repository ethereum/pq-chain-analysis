---
id: tsubasanftsales-ec64b4d6-rotate-signer-before-migrating
format: 2
title: Tsubasa NFT sale refuses private mints if its validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves to real code; the owner can replace the validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  name: TsubasaNFTSales
  code: verified
  code_url: https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x034ce369305bea51a39e8ebf455d0bd81110c78f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with setValidator before moving the validator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  file: src/sales/TsubasaNFTSales.sol
  lines:
  - 222
  - 231
  has: validator ==
  says: the signer recovered with ECDSA must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: mod
  source: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  file: src/sales/TsubasaNFTSales.sol
  line: 127
  has: verified(_mintAmount, _signature)
  says: privateMint requires the validator's signature
  for:
  - what
- id: setvalidator
  source: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  file: src/sales/TsubasaNFTSales.sol
  lines:
  - 197
  - 199
  has: function setValidator(address _validator) external onlyOwner
  says: the owner can replace the validator
  for:
  - action
  - evidence-1
  - justification
- id: settime
  source: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  file: src/sales/TsubasaNFTSales.sol
  lines:
  - 156
  - 161
  has: privateSaleStartAt = _startAt;
  says: setPrivateSaleTime (onlyOwner) sets new private sale times
  for:
  - evidence-2
  - what
- id: validator
  storage: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  slot: '0xa'
  is: '0x0000000000000000000000002e3c464d581374643e945c7a4c2915f975aea347'
  says: the stored validator key is set
  for:
  - what
- id: privend
  call: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  fn: privateSaleEndAt()(uint256)
  is: 1677758400
  says: the private sale ended on 2023-03-02
  for:
  - what
- id: pubend
  call: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  fn: publicSaleEndAt()(uint256)
  is: 1678849200
  says: the public sale ended on 2023-03-15
  for:
  - what
- id: owner
  call: '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  fn: owner()(address)
  is: '0x034ce369305bea51a39e8ebf455d0bd81110c78f'
  says: the owner that can call setValidator and setPrivateSaleTime
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x034ce369305bea51a39e8ebf455d0bd81110c78f'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x034ce369305bea51a39e8ebf455d0bd81110c78f'
  is: 264
  says: the owner has sent 264 transactions
  for:
  - evidence-2
  - justification
  - what
- id: minter
  call: '0xd28530884947ac0d2f9ea77cfb90fe826286253f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63'
  is: true
  says: the sale still holds the NFT's MINTER_ROLE
  for:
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
- who: r-ec64b4d6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TsubasaNFTSales: private mints need an ECDSA signature recovered to one stored validator key,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the validator''s
    account takes real code, and the owner (live, 264 transactions) can replace it with setValidator. Dormant at
    the block: both rounds ended in March 2023; the owner can reopen the private round, and the sale still holds
    the NFT''s minter role. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (src/sales/TsubasaNFTSales.sol:222-231) needs ECDSA from the stored validator; owner-only setValidator (197-199) and setPrivateSaleTime; node reads match at the block"
  claims: "e25a1c23f72be9eacf5000465a987763b1aedcbc22d3934e87919f90d93c99b8"
related: []
---

## What happens

This sale mints Tsubasa NFTs in a private round only for buyers who hold an ECDSA signature from one stored validator key. If that key's account takes real code, private mints fail; an EIP-7702 delegation keeps working. Both sales ended in March 2023; the owner can open them again.

## Evidence

- The [verified source](https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code) compares the recovered signer with the stored validator; setValidator lets the owner replace it.
- The [owner](https://etherscan.io/address/0x034ce369305bea51a39e8ebf455d0bd81110c78f) is an account without code that has sent 264 transactions and can set new sale times.

## Reviewer notes

### Mechanism

privateMint (lines 119-132) runs the verified modifier, which calls _verifySignature (lines 218-232): it recovers the signer of the eth-signed hash of (this contract, msg.sender, amount) with OpenZeppelin ECDSA.recover and requires it to equal the private validator in storage slot 10 (0x2e3c...a347, an account with no code and nonce 0). The modifiers before it require a first private mint for the caller and an open private sale window. On a match, _mint calls the NFT 0xd285...253f mint(msg.sender, id); this sale holds the NFT's MINTER_ROLE and the NFT is not paused at the block. setValidator (lines 197-199, onlyOwner) replaces the key; setPrivateSaleTime (lines 156-162, onlyOwner) reopens the window. The owner 0x034c...c78f is an account without code with nonce 264, and it is also the NFT's admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: _verifySignature only compares the ECDSA result (lines 218-232).
- Ruled out: path closed for good: the private sale ended 2023-03-02 and the public sale 2023-03-15 (slots 7 and 9), but the owner is a live account without code that can call setPrivateSaleTime, and the sale still holds the NFT's MINTER_ROLE.
- Ruled out: a direct path for the same act: publicMint (lines 137-141) needs no signature but is a separate round at another price, also closed at the block; it does not replace the validator's approval of private mints.
- Ruled out: a proxy or copies: not a proxy (dossier facts); the dossier lists no copies or dependents.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; sale proceeds go to the owner by withdraw. Other tokens were not listed, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
