---
id: strategycefi-771d83be-rotate-signer-before-migrating
format: 2
title: Naturelab strategy stops Ethena orders if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can rotate the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x771d83be99c1593195c4c9c40781f1d6b7b3f504'
  name: StrategyCefi
  project: naturelab
  code: verified
  code_url: https://etherscan.io/address/0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb#code
  proxy_of: '0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb'
  copies: 3
  family: 0fa031b84a8e709de2ba222d637040e0
  upgradeable: 'yes'
  admin: '0x5c42cee25606b2a62defe3a4e563420ea1f4254e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Rotate orderSigner with updateOrderSigner to a fresh account without code before the signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb'
  file: src/main/strategies/cefi/StrategyCefi.sol
  lines:
  - 211
  - 213
  has: if (ECDSA.recover(_hash, _signature) == orderSigner) {
  says: isValidSignature approves only a signature that ECDSA recovers to the stored orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb'
  file: src/main/strategies/cefi/StrategyCefi.sol
  lines:
  - 116
  - 117
  has: if (_newOrderSigner == address(0) || _newOrderSigner.code.length > 0) revert Errors.InvalidOrderSigner();
  says: the owner replaces orderSigner, and only with an address that has no code
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb'
  file: src/main/strategies/cefi/StrategyCefi.sol
  line: 16
  has: '@author Naturelab'
  says: the verified source names Naturelab as its author
  for:
  - project
  - what
- id: signer
  call: '0x771d83be99c1593195c4c9c40781f1d6b7b3f504'
  fn: orderSigner()(address)
  is: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: the stored order signer
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the order signer has no code at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0x771d83be99c1593195c4c9c40781f1d6b7b3f504'
  fn: owner()(address)
  is: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  says: the owner that can call updateOrderSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  is: contract
  bytes: 171
  says: the owner is a deployed contract, not a zero or dead address
  for:
  - action
  - evidence-2
  - justification
- id: eth1271
  source: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  file: contracts/EthenaMinting.sol
  lines:
  - 509
  - 511
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes) != EIP1271_MAGICVALUE
  says: Ethena Minting asks the benefactor contract through ERC-1271 for an EIP-1271 order
  for:
  - evidence-3
  - what
- id: wlguard
  source: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  file: contracts/EthenaMinting.sol
  lines:
  - 518
  - 519
  has: revert BenefactorNotWhitelisted();
  says: an order whose benefactor is not whitelisted is refused
  for:
  - evidence-3
- id: wl
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x771d83be99c1593195c4c9c40781f1d6b7b3f504'
  is: true
  says: Ethena Minting lists this strategy as a whitelisted benefactor at the block
  for:
  - evidence-3
- id: global
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: globalConfig()(uint128,uint128)
  is:
  - 200000000000000000000000000
  - 20000000000000000000000000
  says: Ethena's global per-block mint and redeem caps are not zero, so minting and redeeming are enabled
  for:
  - evidence-3
- id: usdt-active
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: Ethena's per-asset guard is on for USDT
  for:
  - evidence-3
- id: asset-guard
  source: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  file: contracts/EthenaMinting.sol
  lines:
  - 392
  - 393
  has: return tokenConfig[asset].isActive;
  says: isSupportedAsset reads the per-asset isActive flag that mint and redeem require
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-771d83be, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ethena''s minting contract asks this strategy''s isValidSignature, which accepts only an ECDSA
    signature from the stored orderSigner; the owner (a 3-of-n Safe) can replace it with updateOrderSigner. PQ-17
    INFORMATIONAL candidate. Card check said unproven (per-asset isActive guard not shown); reader added the refuter''s
    isSupportedAsset(USDT) read and the source line showing it returns tokenConfig[asset].isActive, so the path
    is shown live. Allowances to Ethena stay an open question.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (StrategyCefi.sol:211-217) accepts only ECDSA to stored orderSigner; owner rotates it via updateOrderSigner (116-120); Ethena verifyOrder 509-519 and reads show the path live"
  claims: "9ca0df26b9643fc3d5723d088723d589551247d29992edb16ab2113145ed25ee"
related: []
---

## What happens

This Naturelab strategy approves Ethena mint and redeem orders for its funds through ERC-1271, and accepts a signature only when ECDSA recovers its stored order signer. If that signer's account takes real code, its orders stop validating; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xdea6d7e1337953ffb766fe9bd1d81bc51b5191bb#code) approves only when ECDSA recovers the stored orderSigner, an account without code here.
- The [owner](https://etherscan.io/address/0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1) can replace the signer with updateOrderSigner, which refuses any address that has code.
- Ethena's [minting contract](https://etherscan.io/address/0xe3490297a08d6fc8da46edb7b6142e4f461b62d3#code) asks it through ERC-1271, lists it as a benefactor, and has minting, redeeming and USDT on.

## Reviewer notes

### Mechanism

The address is a transparent proxy running StrategyCefi. isValidSignature (StrategyCefi.sol 211-217) returns 0x1626ba7e only when ECDSA.recover of the hash equals the stored orderSigner. Ethena Minting's verifyOrder (EthenaMinting.sol 509-514) calls the benefactor's isValidSignature for an EIP-1271 order, then requires the benefactor to be whitelisted (518-520); mint and redeem are called by Ethena's MINTER_ROLE and REDEEMER_ROLE holders and limited by per-block caps. updateOrderSigner (116-120, onlyOwner) replaces orderSigner and refuses an address with code (line 117), so a replacement must be a plain account; an EIP-7702 delegation set on the current signer after it was stored still recovers under EIP-8151. At block 26,438,999: orderSigner 0x994c...776b has no code; owner 0x53b3...75e1 is a 171-byte contract (a proxy); the strategy is a whitelisted benefactor of Ethena Minting; Ethena's global caps are 2e26 mint and 2e25 redeem per block, not zero. So the signed path is live on the guards read; the strategy holds about nothing at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a second signing path for this benefactor: Ethena's EIP-712 branch needs the signer to be the benefactor or a delegated signer, and setDelegatedSigner registers msg.sender (EthenaMinting.sol 348-349); StrategyCefi has no function that calls it.
- Ruled out: a dormant path: isWhitelistedBenefactor is true and globalConfig is not zero at the block (disableMintRedeem would zero it, lines 342-345).
- Ruled out: the other 2 addresses that run this code: not this card; their state was not read.
- Ruled out: a replay: the study lists none for this code, and the traced latest transactions made no recovery.

### Questions

- The strategy's allowances to Ethena Minting, set by the rebalancer 0xdd77...3eb7 through approveMint/approveRedeem, were not read; they decide whether a given order settles, not whether the signature path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
