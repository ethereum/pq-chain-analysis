---
id: thebezelclub-0accf9ad-fixed-signer
format: 2
title: Bezel Club vouchers fail if the fixed minter account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter account takes real code; the minter is fixed at deployment and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  name: TheBezelClub
  code: verified
  code_url: https://etherscan.io/address/0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x082d359973c746c1ce1ff0d6a7b5190c4210096e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Mint for voucher holders with adminMint, or deploy a new contract with a new minter, if the minter account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  line: 2227
  has: address signer = ECDSA.recover(digest, lazyData_.signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  lines:
  - 2250
  - 2252
  has: if(signer != minter) {
  says: lazyMint reverts unless the recovered signer equals minter
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  line: 2171
  has: address public immutable minter;
  says: minter is an immutable
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  line: 2194
  has: minter = minter_;
  says: minter is set in the constructor
  for:
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  line: 2260
  has: _safeMint( _lazyData.buyer, 1);
  says: a valid voucher mints one token to its buyer
  for:
  - what
- id: lazymint-open
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  lines:
  - 2231
  - 2233
  has: external
  says: lazyMint is external with no owner or caller modifier
  for:
  - what
- id: adminmint
  source: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  file: TheBezelClub.sol
  lines:
  - 2198
  - 2200
  has: onlyOwner
  says: adminMint(quantity, wallet) is owner-only and takes no voucher
  for:
  - action
  - evidence-2
  - what
- id: minter
  call: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  fn: minter()(address)
  is: '0x394270b81ad200984b92c76d7a3431b6601be550'
  says: the minter at the block
  for:
  - justification
- id: minter-code
  code: '0x394270b81ad200984b92c76d7a3431b6601be550'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the minter holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-eoa
  code: '0x082d359973c746c1ce1ff0d6a7b5190c4210096e'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: adminmint-call
  call: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  data: '0x0dc28efe0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000082d359973c746c1ce1ff0d6a7b5190c4210096e'
  from: '0x082d359973c746c1ce1ff0d6a7b5190c4210096e'
  is: 0x
  says: the owner can mint one more token at the block, so the cap is not reached
  for:
  - action
  - what
- id: supply
  call: '0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f'
  fn: totalSupply()(uint256)
  is: '29'
  says: 29 tokens are minted at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0accf9ad, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TheBezelClub: lazyMint mints only when the voucher recovers to the immutable minter; no ERC-1271.
    Buyers who submit vouchers lose if that key takes real code and cannot make it vouch (unfixed: third-party).
    The minter holds an EIP-7702 delegation, which still recovers; the owner can mint by hand. PQ-17, INFORMATIONAL,
    liveness. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minter is immutable (TheBezelClub.sol:2171, set :2194); lazyMint takes any sender (:2231) and is live (adminMint eth_call passes); buyers submit vouchers, so third-party holds"
  claims: "bea33b357e414e85c1f115583ca67998c63da4625deb7c8ce4ccc17dedb57242"
related: []
---

## What happens

The Bezel Club mints an NFT to a voucher's buyer when its signature recovers to the minter fixed at deployment; anyone may submit it. If the minter account takes real code, vouchers fail and buyers who submit them cannot make it vouch. Its EIP-7702 delegation still works; the owner can mint by hand.

## Evidence

- [lazyMint](https://etherscan.io/address/0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f#code) recovers the voucher signer with ECDSA and reverts unless it equals the immutable minter.
- [The contract](https://etherscan.io/address/0x0accf9ad8483d8d6b50f8edbf00fd5906da3c58f#code) sets minter only in its constructor; adminMint lets the owner mint to any wallet without a voucher.

## Reviewer notes

### Mechanism

lazyMint (lines 2231-2262) is external with no caller check. It rejects seller equal to buyer and a reached collection size, then _verifyExternalNFTLazyMint (lines 2214-2229) hashes the voucher with EIP-712 and recovers the signer with ECDSA.recover (line 2227). lazyMint reverts InvalidSignature unless the signer equals minter (line 2250), marks the digest claimed and mints one token to the voucher's buyer (line 2260). minter is an immutable (line 2171) written only in the constructor (line 2194); the contract is not a proxy and has no setter, so only a new deployment changes it. At the block minter() is 0x394270b81ad200984b92c76d7a3431b6601be550, an account with an EIP-7702 delegation (23 bytes, 0xef0100...) and nonce 211, which EIP-8151 still recovers. totalSupply() is 29 and an adminMint of one token from the owner succeeds in eth_call, so the collection cap is not reached and the voucher path is open. The owner, 0x082d359973c746c1ce1ff0d6a7b5190c4210096e, is an account without code with nonce 3, and can mint to any wallet through adminMint (lines 2198-2211) without a voucher. Under the amended EIP-8151 the minter's code could vouch only in a transaction where it runs first; buyers who submit vouchers cannot make it run, so the vouch does not cover them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a minter with code: lazyMint has none; the source has no isValidSignature call (lines 2214-2262).
- Ruled out: a setter or upgrade for minter: it is immutable (line 2171), set in the constructor (line 2194); the contract is not a proxy (tool facts: upgradeable no).
- Ruled out: a minter that already has real code: minter() holds an EIP-7702 delegation, not real code, so its signatures still recover under EIP-8151.
- Ruled out: a path closed by the supply cap: totalSupply() is 29 and an owner adminMint of one more token succeeds in eth_call at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, a plain staticcall to the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a holdings claim: the card says nothing about what the contract holds; the tool counts $0 in ETH and priced tokens, and the token list was not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
