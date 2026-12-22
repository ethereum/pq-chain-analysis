---
id: nftmarketplacev2-ae686daf-entry-by-own-signature-only
format: 2
title: Makers and takers whose accounts take real code cannot match orders here
status: confirmed
severity: INFORMATIONAL
justification: Works until a trader moves its account to real code; the marketplace wallet sends the call, so it
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae686daf245208a3d6a3d0f9c4c4e87f23d78904'
  name: NFTMarketplaceV2
  code: verified
  code_url: https://etherscan.io/address/0xf14951143d367d91fc9d265c1315d755352f4029#code
  proxy_of: '0xf14951143d367d91fc9d265c1315d755352f4029'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell traders to finish matching orders here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xae686daf245208a3d6a3d0f9c4c4e87f23d78904'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f14951143d367d91fc9d265c1315d755352f4029'
  says: the proxy stores the NFTMarketplaceV2 implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0xf14951143d367d91fc9d265c1315d755352f4029'
  is: contract
  bytes: 19055
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: maker-sig
  source: '0xf14951143d367d91fc9d265c1315d755352f4029'
  file: contracts/NFTMarketplaceV2.sol
  line: 125
  has: .recover(makerSignature) != makerOrder.maker
  says: matchOrders recovers the maker and requires it to equal makerOrder.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0xf14951143d367d91fc9d265c1315d755352f4029'
  file: contracts/NFTMarketplaceV2.sol
  line: 129
  has: .recover(takerSignature) != takerOrder.maker
  says: matchOrders recovers the taker and requires it to equal takerOrder.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xf14951143d367d91fc9d265c1315d755352f4029'
  file: contracts/NFTMarketplaceV2.sol
  line: 87
  has: external nonReentrant whenNotPaused onlyRole(MARKETPLACE_WALLET) {
  says: matchOrders can be called only by the marketplace wallet role
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xf14951143d367d91fc9d265c1315d755352f4029'
  file: contracts/NFTMarketplaceV2.sol
  line: 137
  has: IERC721(nftAddress).safeTransferFrom(makerOrder.maker, takerOrder.maker, tokenId);
  says: matchOrders moves the NFT from the maker to the taker
  for:
  - what
- id: cancel
  source: '0xf14951143d367d91fc9d265c1315d755352f4029'
  file: contracts/NFTMarketplaceV2.sol
  lines:
  - 156
  - 159
  has: canceledBids[LibOrder.keyHash(order)] = true;
  says: cancelOrder only sets the order's canceled flag
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xf14951143d367d91fc9d265c1315d755352f4029'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xf14951143d367d91fc9d265c1315d755352f4029'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae686daf245208a3d6a3d0f9c4c4e87f23d78904'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 14 recoveries on this code, the last at block 16,852,135
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae686daf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTMarketplaceV2 0xae686daf: an EIP-1967 proxy whose implementation slot holds 0xf14951143d367d91fc9d265c1315d755352f4029
    (19,055 bytes, verified). matchOrders (contracts/NFTMarketplaceV2.sol 82-153) is onlyRole(MARKETPLACE_WALLET)
    (87) and recovers the maker (125) and taker (129) with ECDSAUpgradeable.recover, requiring each to equal the
    order''s maker; passing transfers the NFT (137) and the ERC20 payment (140-145). cancelOrder (156-159) only
    sets canceledBids for the order''s key hash. PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL,
    liveness: a maker or taker whose account takes real code cannot match an order; the marketplace wallet sends
    matchOrders and the traders'' accounts are never called before the checks, so they cannot vouch; unfixed: no-vouch
    (lead ruling #4197). No ERC-1271 path; the proxy holds 0 ETH. Refuter r-ae686daf agreed; draft and refute written
    in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot, matchOrders onlyRole(MARKETPLACE_WALLET), the maker and taker ECDSA recoveries, cancelOrder only cancelling, no ERC-1271 path, and 0 ETH held."
  claims: "a614b3712a6856a04b04035727b5cbec6e597a687a65a8e08e07fe409822cd51"
related: []
---

## What happens

matchOrders swaps an NFT for ERC20 tokens when the maker's and taker's ECDSA signatures both verify. Only the MARKETPLACE_WALLET role may send matchOrders, so a trader whose account takes real code cannot vouch. An EIP-7702 delegation works; cancelOrder only cancels.

## Evidence

- [NFTMarketplaceV2.sol](https://etherscan.io/address/0xae686daf245208a3d6a3d0f9c4c4e87f23d78904#code) recovers the maker and taker with ECDSA and requires each to equal the order maker; no ERC-1271 path.
- [matchOrders](https://etherscan.io/address/0xae686daf245208a3d6a3d0f9c4c4e87f23d78904#code) is onlyRole(MARKETPLACE_WALLET): the marketplace wallet sends it, not the trader.
- [cancelOrder](https://etherscan.io/address/0xae686daf245208a3d6a3d0f9c4c4e87f23d78904#code) only sets the order's canceled flag and moves no funds.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xf14951143d367d91fc9d265c1315d755352f4029). In NFTMarketplaceV2 (contracts/NFTMarketplaceV2.sol 82-153), matchOrders is external nonReentrant whenNotPaused onlyRole(MARKETPLACE_WALLET) (87). It checks canceledBids for both order key hashes (92, 98), the asset types (103-109), the deadlines (111-116) and nonzero makers (120-122), then recovers the maker with _hashTypedDataV4(LibOrder.hash(makerOrder)).recover(makerSignature) (125) and the taker likewise (129), reverting when the result is not the order's maker. ECDSAUpgradeable.recover calls ecrecover and reverts on an empty answer; neither ERC-1271 selector is in the runtime code. Passing transfers the NFT from maker to taker (137) and the ERC20 payment (140-145), then marks both orders canceled (150-151). cancelOrder (156-159) only sets canceledBids for the order's key hash. The marketplace wallet sends matchOrders and the traders' accounts are never called before the checks, so a maker or taker whose account has real code cannot vouch. The proxy holds 0 ETH at the block. The census records 14 recoveries on this code, the last at block 16,852,135.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with real code: the runtime code has neither isValidSignature selector and matchOrders recovers with ECDSA only.
- Ruled out: a direct call for the trade: matchOrders is onlyRole(MARKETPLACE_WALLET) (87) and no other function moves the NFT or payment for an order.
- Ruled out: cancelOrder replaces the trade: it only sets canceledBids for the order's key hash (156-159) and moves no funds.
- Ruled out: the trader is called first: matchOrders checks the role, deadlines and signatures before the transfers (137-145) and never calls the maker's or taker's account.
- Ruled out: a fixed or tight gas amount: ECDSAUpgradeable.recover calls ecrecover with all remaining gas (125, 129).
- Ruled out: a closed path: the proxy runs the implementation and the census records 14 recoveries, the last at block 16,852,135; the admin can pause (55) but not close the signed path.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
