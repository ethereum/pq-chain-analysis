---
id: exchange-b9e7dc32-entry-by-own-signature-only
format: 2
title: NFT sellers whose accounts take real code can no longer list on this exchange
status: confirmed
severity: INFORMATIONAL
justification: Only a seller moving to real code loses listing here; nothing it holds is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xb9e7dc325642eb7bf58beac473b178a3eb07d37b#code
  copies: 2
  family: aebb21693f9dc5a601c227a20a4eefc8
  upgradeable: 'no'
  admin: '0xec4cdfdbcfaae045bc2afaef2bd4d0038ecef230'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sell or delist NFTs here before moving a seller account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  line: 139
  has: return signer == ecrecover(
  says: isValidSignature compares the signer with the ECDSA recovery of the order hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill-sig
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  lines:
  - 181
  - 187
  has: require(isValidSignature(
  says: fillOrder requires the maker's signature on the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft-move
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  line: 209
  has: ERC721(nftAddr).transferFrom( maker, taker , nftId )
  says: the NFT moves from the maker's wallet to the buyer at fill time; the exchange holds none
  for:
  - justification
  - what
- id: fee-setter
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  lines:
  - 218
  - 221
  has: function setTransFeeCut(uint256 val) external onlyOwner
  says: the owner's only setting is the fee cut
  for:
  - what
- id: owner
  call: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  fn: owner()(address)
  is: '0xec4cdfdbcfaae045bc2afaef2bd4d0038ecef230'
  says: the owner at the block
  for:
  - what
- id: fill-tx
  tx: '0x9106cf3484a7ee985f6a6ef51d1e256d59c33e05f9ff07614daad2cce08e818b'
  to: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  ok: true
  says: a buyer filled a signed order on this exchange
  for:
  - evidence-2
- id: withdraw
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  lines:
  - 213
  - 216
  has: function withdrawBalance() external onlyOwner
  says: the owner can withdraw the contract's ETH
  for:
  - notes
- id: no-upgrade
  selector: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: fill-body
  source: '0xb9e7dc325642eb7bf58beac473b178a3eb07d37b'
  file: Exchange.sol
  lines:
  - 170
  - 195
  has: require(order.taker == address(0) || order.taker == msg.sender);
  says: fillOrder's guards are the payment, the taker, the price, the signature and the order's own expiry; no global
    flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9e7dc32, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to entry-by-own-signature-only, PQ-21 INFORMATIONAL: a seller lists only by an ECDSA-signed
    order that fillOrder checks, with no direct path; refuter agrees.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillOrder (Exchange.sol:181-187) requires the maker's ecrecover signature (line 139); no ERC-1271 or direct listing path, no pause flag, owner sets only the fee: path live"
  claims: "688c9de4aeb6fa68b19b5e88df2a6f13a65bca0359a067342883cec65ded12ab"
related: []
---

## What happens

This NFT exchange sells a maker's token to a buyer who pays ETH with an order the maker signed with ECDSA; no function lists an order without a signature. A maker whose account takes real code can no longer sell here. The path is live: no flag pauses it, and the owner sets only the fee.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb9e7dc325642eb7bf58beac473b178a3eb07d37b#code) requires the maker to equal ECDSA recovery of the order hash; fillOrder calls it.
- A [fill](https://etherscan.io/tx/0x9106cf3484a7ee985f6a6ef51d1e256d59c33e05f9ff07614daad2cce08e818b) of a signed order on this exchange.

## Reviewer notes

### Mechanism

fillOrder (lines 149-203) builds the order hash from this address, maker, taker, NFT contract, token id, price, expiry and salt, requires msg.value at least the price, the taker to be zero or the caller, a non-zero price, and isValidSignature(maker, hash, v, r, s), which compares the maker with ecrecover of the prefixed hash (lines 129-145). It then calls transferFrom(maker, buyer, id) on the NFT contract (line 209) and pays the maker the price less the fee. The contract has no on-chain order book, no ERC-1271 path, no pause and no upgrade; the owner can set the fee (lines 218-221) and withdraw the contract's ETH (lines 213-216).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or direct listing path: the only check is ecrecover (lines 129-145), and fillOrder is the only function that moves an NFT (line 209).
- Ruled out: a check later than the fill: the signature is checked in the same call that sells, so no party relies on it earlier.
- Ruled out: the old row's direct-call alternative: none exists, so this is entry by own signature, not a lost shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
