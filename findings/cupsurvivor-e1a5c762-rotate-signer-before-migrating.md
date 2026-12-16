---
id: cupsurvivor-e1a5c762-rotate-signer-before-migrating
format: 2
title: Closed NFT mint refuses vouchers if its keeper moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the keeper moves to real code; the mint is closed and the owner can replace the keeper.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1a5c7629447eec839eb02044be2acb5cdd3b6b3'
  name: CupSurvivor
  code: verified
  code_url: https://etherscan.io/address/0x245188665d08fc1336fff6007b2ec1878d9bac2d#code
  proxy_of: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the keeper with setKeeper before its account moves to real code, if an upgrade ever reopens the
  mint.
evidence_level: source
checks:
- id: ecdsa
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  line: 290
  has: ECDSA.tryRecover(digest, signature);
  says: mint recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  line: 291
  has: signer != keeper
  says: the recovered signer must equal the stored keeper
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: setkeeper
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  lines:
  - 692
  - 698
  has: function setKeeper(address keeper_) external onlyOwner {
  says: the owner can replace the keeper
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe1a5c7629447eec839eb02044be2acb5cdd3b6b3'
  fn: owner()(address)
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  min: 828
  says: the owner has sent transactions and is live
  for:
  - justification
- id: keeper
  call: '0xe1a5c7629447eec839eb02044be2acb5cdd3b6b3'
  fn: keeper()(address)
  is: '0x1932a0000643b79ee998da129daf73c2d999c944'
  says: the keeper whose vouchers mint accepts
  for:
  - justification
- id: keepercode
  code: '0x1932a0000643b79ee998da129daf73c2d999c944'
  is: empty
  says: the keeper is an account without code
  for:
  - justification
- id: keepernonce
  nonce: '0x1932a0000643b79ee998da129daf73c2d999c944'
  min: 463
  says: the keeper has sent transactions and is live
  for:
  - justification
- id: status
  call: '0xe1a5c7629447eec839eb02044be2acb5cdd3b6b3'
  fn: status()(uint8)
  is: 1
  says: the sale status is Closed at the block
  for:
  - justification
  - what
- id: enum
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  lines:
  - 68
  - 71
  has: Closed
  says: status 1 is Closed
  for:
  - what
- id: openmint
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  lines:
  - 312
  - 317
  has: if (status == SaleStatus.Closed) {
  says: openMint reverts once the sale is closed
  for:
  - evidence-2
  - what
- id: upgrade
  source: '0x245188665d08fc1336fff6007b2ec1878d9bac2d'
  file: src/CupSurvivor.sol
  line: 1011
  has: function _authorizeUpgrade(address) internal override onlyOwner { }
  says: the owner can upgrade the proxy
  for:
  - action
  - what
- id: minted
  call: '0xe1a5c7629447eec839eb02044be2acb5cdd3b6b3'
  fn: totalMinted()(uint256)
  is: 42
  says: 42 tokens were minted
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
- who: r-e1a5c762, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CupSurvivor EIP-1967 proxy (added for implementation 0x24518866): mint accepts only vouchers
    signed with ECDSA by the stored keeper (no ERC-1271 path); the live owner (EIP-7702-delegated account) replaces
    the keeper with setKeeper and alone can upgrade. Mint dormant: status Closed, only an owner upgrade reopens
    it. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA voucher must equal keeper, owner setKeeper, status Closed and openMint cannot reopen; dormant notice, PQ-17 INFORMATIONAL fits."
  claims: "49ba3ecc9a3ef0a7dae06877b7174aadefc53fcec7c94dedfa4e8f8adcce1d90"
related: []
---

## What happens

CupSurvivor mints NFTs only against a voucher its keeper key signs with ECDSA; 42 were minted. The sale is closed, and only an owner upgrade can reopen it. A keeper account with real code would sign no valid voucher; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x245188665d08fc1336fff6007b2ec1878d9bac2d#code) recovers the voucher signer with ECDSA and accepts it only if it equals the keeper.
- [setKeeper](https://etherscan.io/address/0x245188665d08fc1336fff6007b2ec1878d9bac2d#code) lets the owner replace the keeper; openMint cannot reopen a closed sale.

## Reviewer notes

### Mechanism

The proxy delegates to CupSurvivor. mint (lines 264-310) is whenNotPaused, requires status Open, qty within maxPerTx, the per-wallet cap of 50, supply below 9,600 and an unexpired deadline, then recovers an EIP-712 MintVoucher(minter, priceWei, deadline) with ECDSA.tryRecover and requires the signer to equal the stored keeper. It is the only path that mints. setKeeper (lines 692-698, onlyOwner) replaces the keeper. status reads 1 (Closed) at the block; openMint and closeMint both revert when status is Closed, and status is otherwise written only in initialize, which cannot run again. So the signed mint is dormant: only an upgrade, which _authorizeUpgrade lets the owner make, can reopen it. The keeper's other duties (reveal request, eliminate, sweep, finalizePlacements) check msg.sender and keep working if its account takes real code. Owner 0xfe93...b1be is an EIP-7702 delegated account with nonce 828; keeper 0x1932...c944 is a plain account with nonce 463; both are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a keeper with code: mint compares the recovered address with the keeper only (line 291), and the implementation has no isValidSignature selector.
- Ruled out: a closed path: the sale is closed, but the live owner can upgrade the proxy (line 1011) and so reopen the mint.
- Ruled out: signer-upgrade-only: setKeeper (lines 692-698) replaces the keeper without an upgrade.
- Ruled out: a rated issue: the recovery goes through the library with all gas, and no voucher held by a buyer is rechecked later; a voucher only lets its minter pay to mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
