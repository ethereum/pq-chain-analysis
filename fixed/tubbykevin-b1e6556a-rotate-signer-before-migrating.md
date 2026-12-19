---
id: tubbykevin-b1e6556a-rotate-signer-before-migrating
format: 2
title: TubbyKevin claim signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the shareholders can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  name: TubbyKevin
  code: verified
  code_url: https://etherscan.io/address/0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: claim-sig
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 624
  - 638
  has: require(matchSignerAdmin(signTransaction(hash), _signature), "SIGNATURE_MISMATCH");
  says: tubbyClaim checks the signature with matchSignerAdmin before minting to the caller
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  line: 750
  has: return signer == _payload.recover(_signature);
  says: matchSignerAdmin compares the stored signer with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  line: 263
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the address with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: enum
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 575
  - 579
  has: enum SaleState
  says: the sale states are CLOSED, CLAIM and MINT in that order
  for:
  - evidence-3
  - what
- id: sale-state
  call: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  fn: saleState()(uint8)
  is: 0
  says: the sale state reads 0 (CLOSED) at the block
  for:
  - evidence-3
  - what
- id: claim-gate
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  line: 629
  has: require(saleState == SaleState.CLAIM, "CLAIM_INACTIVE");
  says: tubbyClaim requires the sale to be in the CLAIM state
  for:
  - evidence-3
  - what
- id: reopen
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 662
  - 666
  has: public onlyShareholder { saleState = code; }
  says: updateSaleState, onlyShareholder, sets the sale state
  for:
  - evidence-3
  - what
- id: shareholder
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 601
  - 604
  has: require(sharePercs[msg.sender] > 0,"MUST_BE_SHAREHOLDER");
  says: onlyShareholder admits accounts whose sharePercs is above zero
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: constructor-shares
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 606
  - 622
  has: sharePercs[_mktng] = 60;
  says: the constructor assigns shares to dev1, dev2 and mktng
  for:
  - evidence-2
  - what
- id: didnt-work
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 668
  - 677
  has: sharePercs[dev1] = 33;
  says: didntWorkOut rewrites shares for the same three accounts
  for:
  - what
- id: dev1-slot
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xb'
  is: '0x00000000000000000000000044f6498d1403321890f3f2917e00f22dbde3577a'
  says: slot 11 holds dev1, 0x44f6498d1403321890f3f2917e00f22dbde3577a
  for:
  - evidence-2
  - what
- id: dev1-share
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xf7137e6b20042130e72f79bc16a7c53673d351412c4f4f39dea1e7c21d7ad9c8'
  is: 20
  says: dev1 has a share of 20
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: dev1-code
  code: '0x44f6498d1403321890f3f2917e00f22dbde3577a'
  is: delegation
  says: dev1 is an account with an EIP-7702 delegation, not a contract
  for:
  - what
- id: dev1-nonce
  nonce: '0x44f6498d1403321890f3f2917e00f22dbde3577a'
  min: 1
  says: dev1 has sent transactions
  for:
  - evidence-2
  - what
- id: dev2-slot
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xc'
  is: '0x0000000000000000000000000644ba9a8bd4ef8cf11a93886e17d5a5279adff2'
  says: slot 12 holds dev2, 0x0644ba9a8bd4ef8cf11a93886e17d5a5279adff2
  for:
  - evidence-2
  - what
- id: dev2-share
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xdf04051950b398941286acbe829bccd469e390c172c819651792f34ea7b3a1de'
  is: 20
  says: dev2 has a share of 20
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: dev2-nonce
  nonce: '0x0644ba9a8bd4ef8cf11a93886e17d5a5279adff2'
  min: 1
  says: dev2 has sent transactions
  for:
  - evidence-2
  - what
- id: mktng-slot
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xd'
  is: '0x00000000000000000000000043ba92091718b94c6afd5bebc8fd462ef51a5aca'
  says: slot 13 holds mktng, 0x43ba92091718b94c6afd5bebc8fd462ef51a5aca
  for:
  - evidence-2
  - what
- id: mktng-share
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0x80a003bc10008453dfd25405563a8fea240e65abaf4e2f550bb23f7b4726f6f2'
  is: 60
  says: mktng has a share of 60
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: mktng-nonce
  nonce: '0x43ba92091718b94c6afd5bebc8fd462ef51a5aca'
  min: 1
  says: mktng has sent transactions
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  slot: '0xe'
  is: '0x0000000000000000000000004806a568d5c87ce5337a1fc1e6a7d13565235b59'
  says: the stored signer is 0x4806a568d5c87ce5337a1fc1e6a7d13565235b59
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x4806a568d5c87ce5337a1fc1e6a7d13565235b59'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-nonce
  nonce: '0x4806a568d5c87ce5337a1fc1e6a7d13565235b59'
  is: 18
  says: the signer account has nonce 18 at the block
  for:
  - notes
- id: rotate
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 726
  - 730
  has: public onlyShareholder { signer = _signer; }
  says: updateSigner, onlyShareholder, writes the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens are minted at the block
  for:
  - what
- id: cap
  call: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  fn: maxTubbyClaim()(uint256)
  is: 4000
  says: the claim cap is 4,000 tokens
  for:
  - notes
- id: admin-mint
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 640
  - 647
  has: public onlyShareholder
  says: adminMint lets a shareholder mint tokens without a signature
  for:
  - notes
- id: mint-gate
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 649
  - 660
  has: require(saleState == SaleState.MINT, "MINT_INACTIVE");
  says: mint requires the MINT state and payment
  for:
  - notes
- id: claimed-loop
  source: '0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6'
  file: TubbyKevin.sol
  lines:
  - 632
  - 637
  has: require(!claimed[_nftIds[i]], "ALREADY_CLAIMED");
  says: each claimed token id is recorded once
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b1e6556a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): TubbyKevin mints NFTs to a caller with an ECDSA
    signature from its stored signer, checked by matchSignerAdmin (ecrecover) with no ERC-1271 path. At block 26,438,999
    the claim sale is closed with two tokens minted (saleState 0), but any of its three shareholders can reopen
    it; the signer 0x4806a568... has no code (nonce 18), and updateSigner is onlyShareholder so a shareholder can
    replace the key. The contract holds 0 ETH. A signer account taking real code stops claims until replaced; an
    EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show tubbyClaim recovers ECDSA signer compared with stored signer; shareholders can updateSigner and reopen sale; no ERC-1271."
  claims: "cb8700ba402baa2b3a46d724b4b87ae88829fa3a1e181a510c142db6302c6d93"
related: []
---

## What happens

This NFT contract mints Tubby Kevins to a caller with an ECDSA signature from its stored signer. The claim sale is closed at the block with two tokens minted, but any of its three shareholders can reopen it. If that signer's account takes real code, claims fail; an EIP-7702 delegation still works.

## Evidence

- [tubbyClaim](https://etherscan.io/address/0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6#code) recovers the signer with ECDSA and compares it with the stored address; no ERC-1271 function is in the code.
- [updateSigner](https://etherscan.io/address/0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6#code) lets the three shareholders replace the stored signer.
- [saleState](https://etherscan.io/address/0xb1e6556a1b8a59f1651c185fc0a1cd98c676ebe6#readContract) reads CLOSED at the block, and a shareholder can reopen the claim sale with updateSaleState.

## Reviewer notes

### Mechanism

tubbyClaim (TubbyKevin.sol, lines 624-638) requires saleState == CLAIM (line 629), hashes msg.sender, _nftIds and _nonce (lines 740-743), wraps the hash with toEthSignedMessageHash (line 746) and requires matchSignerAdmin (line 631). matchSignerAdmin (lines 749-751) returns signer == _payload.recover(_signature), and ECDSA.tryRecover calls ecrecover (line 263). signer is storage slot 14: 0x4806a568d5c87ce5337a1fc1e6a7d13565235b59, an account with no code at the block (nonce 18). updateSigner (lines 726-730, onlyShareholder) writes signer; onlyShareholder (lines 601-604) admits accounts with sharePercs > 0. Storage slots 11, 12 and 13 hold dev1 0x44f6498d1403321890f3f2917e00f22dbde3577a, dev2 0x0644ba9a8bd4ef8cf11a93886e17d5a5279adff2 and mktng 0x43ba92091718b94c6afd5bebc8fd462ef51a5aca, whose sharePercs are 20, 20 and 60. updateSaleState (lines 662-666, onlyShareholder) sets saleState; at the block saleState is 0 (CLOSED), totalSupply is 2 and maxTubbyClaim is 4,000, so the signed path is dormant but a shareholder can reopen it. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts with invalid signature and tubbyClaim fails; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector (0x1626ba7e), and matchSignerAdmin compares the ECDSA-recovered address with the stored signer (line 750).
- Ruled out: a closed path: saleState is 0 (CLOSED) at the block, but updateSaleState is onlyShareholder and the three shareholders (sharePercs 20, 20 and 60) are live accounts, so it can be reopened; totalSupply is 2 against a cap of 4,000.
- Ruled out: a direct path for the same claim: adminMint is onlyShareholder (lines 640-647) and mint needs the MINT state and payment (lines 649-660); neither lets a caller claim without the signer's signature.
- Ruled out: a break with nobody migrating: the ECDSA library calls the ecrecover precompile with default gas and the dossier lists no replays or recoveries for this address; nothing in the code fixes the gas.
- Ruled out: the signer's key: its account has no code at the block (nonce 18), so its signatures recover today.
- Ruled out: the three shareholder accounts: dev1 is an account with an EIP-7702 delegation, dev2 and mktng have no code; all have sent transactions.
- Ruled out: what it holds: the tool reads 0 ETH and 0 priced tokens at the block, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
