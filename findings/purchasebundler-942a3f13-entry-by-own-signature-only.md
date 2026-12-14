---
id: purchasebundler-942a3f13-entry-by-own-signature-only
format: 2
title: Order makers whose accounts take real code cannot place orders here
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code can no longer place an order; the contract never asks the maker's
  account.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  name: PurchaseBundler
  code: verified
  code_url: https://etherscan.io/address/0x942a3f132c2e552fec948c36dad3a65527a7e1d8#code
  copies: 2
  family: 9d1f5ed2eb877e8649dff8787d5fc8d3
  upgradeable: 'no'
  admin: '0xd07a25e6a22e9158162699490aa6a9464e14c50a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add an ERC-1271 check for makers, or tell makers to place their orders before moving their accounts to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 123
  - 128
  has: bytes32 hash = DOMAIN_SEPARATOR().toTypedDataHash(Hash.hash(order)); address signer = ECDSA.recover(hash,
    order.signature); if (signer != order.maker) { revert InvalidSignature(); }
  says: the order's signature is recovered with ECDSA and must be the maker's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry-only
  source: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 40
  - 41
  has: function _executeOrder(Order memory order, address taker) internal { _isValidOrder(order);
  says: executing an order runs the signature check first
  for:
  - what
- id: transfers
  source: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 44
  - 50
  has: if (order.isAsk) { _transferCurrency(order.currency, taker, order.maker, order.price); ERC721(order.collection).safeTransferFrom(order.maker,
    taker, order.tokenId);
  says: the maker's NFT moves only inside an executed order, which needs the maker's signature
  for:
  - what
- id: no-1271-final
  selector: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 entry point (final selector)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed code has no ERC-1271 entry point (legacy selector)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: paused()(bool)
  is: false
  says: the order path is not paused at the block
  for:
  - evidence-2
- id: owner
  call: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: owner()(address)
  is: '0xD07a25E6a22e9158162699490Aa6A9464E14c50a'
  says: the owner the tool read as admin is this account, which holds the pause switch
  for:
  - notes
- id: maker-sig
  call: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: executeOrder((address,address,address,uint256,address,uint256,uint256,uint256,bool,bytes))()
  args:
  - - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
    - '0x0000000000000000000000000000000000000000'
    - '0xBC4CA0EdA7647A8aB7C2061c2E118A18a936f13D'
    - 1
    - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - 0
    - 987654321
    - 2000000000
    - true
    - '0x0457883c949c0a8255c10251a6a4e4ef0f42377dbbaeb73277d2cd4e0638e66c0c298bf1de8fd8ef3adbe00d2566345a985213dafb5529e64167dbc04984d5ac1c'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: an order signed by the maker's own key passes the signature check and stops only at the NFT transfer, so
    the path is open at the block
  for:
  - evidence-2
  - what
- id: other-sig
  call: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  fn: executeOrder((address,address,address,uint256,address,uint256,uint256,uint256,bool,bytes))()
  args:
  - - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
    - '0x0000000000000000000000000000000000000000'
    - '0xBC4CA0EdA7647A8aB7C2061c2E118A18a936f13D'
    - 1
    - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - 0
    - 987654321
    - 2000000000
    - true
    - '0x13112cc9972fc12f5fdf3a99a032cc85ebe13572f7f2f8bd36657107c6977b941a1e9ba7c1034209ec84e3d900293323233cc287303ccad3d457385e906983381b'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: '0x8baa579f'
  says: the same order signed by another key reverts with the contract's InvalidSignature error, so the recovered
    address must be the maker
  for:
  - evidence-2
- id: not-proxy
  storage: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy and its code cannot be replaced
    by an upgrade
  for:
  - upgradeable
- id: code-here
  code: '0x942a3f132c2e552fec948c36dad3a65527a7e1d8'
  is: contract
  bytes: 24096
  says: this address holds its own 24,096-byte code, not a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PurchaseBundler fills an order only when the maker''s own ECDSA signature recovers to order.maker,
    with neither ERC-1271 selector in the code, and the taker side is a plain call; a maker whose account takes
    real code can no longer have an order filled and an EIP-7702 delegation keeps it. A migration notice, INFORMATIONAL
    under PQ-21: nothing of the maker''s is locked, since an order is only an offer. The card shows the tool''s
    own 90-day read (0 calls) rather than the study row''s figure. The refuter agreed and the filing check accepted
    the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TradeMarketplace._hasValidSignature (123-129) needs ECDSA.recover to equal order.maker, neither ERC-1271 selector is in the code, and a maker-signed order passes that check at the block."
  claims: "bca4325ce9887e594e94fd8ec47c3777685f69c2ac20cb564f478fe1cbf8ef9b"
related: []
---

## What happens

PurchaseBundler fills an order only when the maker's own ECDSA signature recovers to the maker, never asking the maker's account. An account that takes real code can no longer place an order here; an EIP-7702 delegation still can. An order is an offer, so nothing the maker holds moves or locks.

## Evidence

- [The order check](https://etherscan.io/address/0x942a3f132c2e552fec948c36dad3a65527a7e1d8#code) recovers with ECDSA, requires the maker's own address, and has no ERC-1271 entry point.
- [Open at the block](https://etherscan.io/address/0x942a3f132c2e552fec948c36dad3a65527a7e1d8): a maker's signed order passes the check and stops at the NFT transfer; another key's reverts.

## Reviewer notes

### Mechanism

TradeMarketplace._hasValidSignature (src/lib/callbacks/TradeMarketplace.sol, lines 123-128) builds the EIP-712 digest of the order and calls ECDSA.recover; it reverts with InvalidSignature unless the recovered address is order.maker. _isValidOrder (line 92) calls it first, and _executeOrder (line 40) is reached only from executeOrder (PurchaseBundler.sol line 723, which adds whenNotPaused). After the check the order moves the maker's NFT and the taker's payment (lines 44-50). The compiled contract has one recovery site and no ERC-1271 selector, so a maker whose account takes real code cannot place an order. The contract holds nothing of the maker's: the order is an offer, and it moves nothing until a taker fills it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a maker with real code: isValidSignature(bytes32,bytes) and isValidSignature(bytes,bytes) are both absent from the deployed code (selector checks).
- Ruled out: a direct call that places an order without a signature: executeOrder is the only function that reaches _executeOrder, and it always runs _isValidOrder first (source checks at TradeMarketplace.sol lines 40-41 and 93).
- Ruled out: the path being closed at the block: paused() reads false, and an order signed by its maker's key passes the check and stops at the NFT transfer (call checks).
- Ruled out: an upgrade that could add a path: the EIP-1967 implementation, admin and beacon slots are zero and no upgrade selector is in the code.
- Ruled out: another recovery in the compiled code: the source has one ECDSA.recover, and the ERC-1271 check of MultiSourceLoan lives in a separate contract, not in this one.
- Ruled out: a second address that runs this code: this card reads this address's own state (its own owner, pause switch and code); the copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
