---
id: hyperminterc721a-2-0-0-5f93eff8-rotate-signer-before-migrating
format: 2
title: NFT sale approvals stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code (a delegation still works); the manager can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  name: HyperMintERC721A_2_0_0
  code: verified
  code_url: https://etherscan.io/address/0x5f93eff82825323cb8db096fda2abdb9d43c1720#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 137
impact: liveness
action: Replace the authorisation address with setAddresses before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/HyperMintERC721A_2_0_0.sol
  lines:
  - 280
  - 282
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress ) revert NotAuthorised();
  says: buyAuthorised reverts unless the ECDSA-recovered signer equals the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  fn: addresses()(address,address,address,address,address,address,address)
  is:
  - '0xa63e03d63c6a10cbd9b6dbe76016202a72ee67a8'
  - '0x0fead0775615f99f4dcba6661115d1412cdd2b13'
  - '0x2569f2bb973bf4eee7ec34e49af3e19d5c8fd44f'
  - '0x0000000000000000000000000000000000000000'
  - '0x62d516276381042016b38b65c89c05ea59ccb13b'
  - '0xa63e03d63c6a10cbd9b6dbe76016202a72ee67a8'
  - '0xa63e03d63c6a10cbd9b6dbe76016202a72ee67a8'
  says: the stored authorisation address (third field) is 0x2569...d44f
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x2569f2bb973bf4eee7ec34e49af3e19d5c8fd44f'
  is: empty
  says: the authorisation key's account has no code at the block
  for:
  - notes
- id: setaddr
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/HyperMintERC721A_2_0_0.sol
  lines:
  - 207
  - 221
  has: addresses = _addresses;
  says: setAddresses, guarded by onlyContractManager, overwrites the stored addresses including the authorisation
    address
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: setaddrguard
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/HyperMintERC721A_2_0_0.sol
  lines:
  - 207
  - 210
  has: onlyContractManager
  says: only the contract manager can call setAddresses
  for:
  - notes
- id: manager
  call: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  fn: contractManager()(address)
  is: '0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55'
  says: the contract manager at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: managernonce
  nonce: '0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55'
  is: 110
  says: the manager is an account that has sent 110 transactions, so it is live
  for:
  - what
- id: ownerfns
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/Ownable_1_0_0.sol
  lines:
  - 93
  - 98
  has: _msgSender() == _contractManager
  says: the settings are gated on the contract manager, not on owner()
  for:
  - admin
- id: closedate
  call: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  fn: saleCloseDate()(uint256)
  is: 1665532800
  says: the sale closed at 2022-10-12 00:00 UTC
  for:
  - what
- id: supply
  call: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens are in circulation
  for:
  - what
- id: cap
  call: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  fn: maxSupply()(uint256)
  is: 10000
  says: the cap is 10,000 tokens, reached
  for:
  - what
- id: setdates
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/HyperMintERC721A_2_0_0.sol
  lines:
  - 187
  - 193
  has: saleCloseDate = _saleClosed;
  says: the manager can set the sale dates again
  for:
  - what
- id: settokendata
  source: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  file: src/contracts/HyperMintERC721A_2_0_0.sol
  lines:
  - 195
  - 205
  has: maxSupply = _maxSupply;
  says: the manager can raise the supply cap
  for:
  - what
- id: buytx
  tx: '0xdaa40e434a25712a3dfca83ce9bb578a34ea4d90b5a66a66bf67a2bea217ad51'
  to: '0x5f93eff82825323cb8db096fda2abdb9d43c1720'
  ok: true
  says: a buyAuthorised purchase (selector 0x8bc3bdec) succeeded at block 15,717,861, 2022-10-10
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f93eff8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HyperMintERC721A: buyAuthorised needs the stored authorisation key''s ECDSA signature; the live contract
    manager (not owner()) replaces it with setAddresses and can reopen the dormant sale; INFORMATIONAL PQ-17. Refuter
    agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAuthorised requires the ECDSA-recovered signer to equal the stored authorisation address; setAddresses (onlyContractManager) replaces it and the manager is live; setDates and setTokenData can reopen the sale"
  claims: "351428f55652f87a2046281f0d8dff5c25d5a90089757b440d46a9bf94a03ab8"
related: []
---

## What happens

This NFT contract sells mints on an approval its stored authorisation key signs, checked with ECDSA. Its sale closed in October 2022 with its 10,000-token cap reached; the manager can reopen it. If that key's account takes real code, approvals fail until the manager sets a new key.

## Evidence

- [buyAuthorised](https://etherscan.io/address/0x5f93eff82825323cb8db096fda2abdb9d43c1720#code) recovers the signer with ECDSA and reverts unless it is the stored authorisation address.
- [setAddresses](https://etherscan.io/address/0x5f93eff82825323cb8db096fda2abdb9d43c1720#code) lets the [contract manager](https://etherscan.io/address/0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55) replace that address.
- Approved purchases ran in [October 2022](https://etherscan.io/tx/0xdaa40e434a25712a3dfca83ce9bb578a34ea4d90b5a66a66bf67a2bea217ad51).

## Reviewer notes

### Mechanism

buyAuthorised (lines 258-290) hashes this address, the caller, amount, price, per-address cap and expiry, recovers the signer with OpenZeppelin ECDSA.recover and reverts NotAuthorised unless it equals addresses.authorisationAddress (line 281); there is no ERC-1271 path. _buy then enforces saleCloseDate (line 301) and maxSupply (line 303). setAddresses (lines 207-222, onlyContractManager) rewrites authorisationAddress. setDates and setTokenData (onlyContractManager) can reopen the closed sale and raise the cap. The owner() the scaffold reads as admin only guards renounceOwnership and transferOwnership; every setting is onlyContractManager. recoverContract lets the stored recoveryAddress take the manager role back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: the sale is closed (saleCloseDate 1665532800, 2022-10-12) and totalSupply equals maxSupply (10,000), but the contract manager 0xcc30...7e55 is a live EOA (nonce 110) that can call setDates and setTokenData, so the path is dormant, not closed for good.
- Ruled out: key-state: the stored authorisationAddress 0x2569...d44f has no code and nonce 0 at the block; it is the address the study's table shows recovered 5,117 times in October 2022.
- Ruled out: erc1271: buyAuthorised calls ECDSA.recover only and compares the result; no isValidSignature call.
- Ruled out: direct-path: buy() sells without a signature when publicSaleDate is set and the sale is open, and the manager can mint with mintBatch; both are closed or manager-only at the block, so they do not replace the signed path for buyers.
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile; no gas constant, and the dossier lists no replays.
- Ruled out: The 2,300-gas transfer() to the royalty addresses in _buy is unrelated to the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
