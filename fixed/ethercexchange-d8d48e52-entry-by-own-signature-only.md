---
id: ethercexchange-d8d48e52-entry-by-own-signature-only
format: 2
title: ETHERC exchange makers can no longer place orders once on real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; its ETH then leaves only by a 2,300-gas
  transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  name: ETHERCExchange
  code: verified
  code_url: https://etherscan.io/address/0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fef8825df5d0cf7b072e5036f5fdcbd4a22ef21'
value:
  usd: 8617
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: funds-locked
action: Tell users to withdraw ETH before their accounts take real code, unless that code accepts a 2,300-gas transfer.
evidence_level: source
checks:
- id: sig
  source: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  file: ETHERCExchange.sol
  line: 217
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", orderHash), _v, _r, _s) != _maker ||
  says: trade() reverts unless the recovered address equals the maker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: no-order
  selector: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: the code has no function to post an order on chain
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: taker
  source: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  file: ETHERCExchange.sol
  line: 245
  has: tokens[_tokenGet][msg.sender] = tokens[_tokenGet][msg.sender].sub(_amountTrade.add(feeTakeValue));
  says: the taker of a trade is the caller, who signs nothing
  for:
  - what
- id: deposit
  source: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  file: ETHERCExchange.sol
  line: 176
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  file: ETHERCExchange.sol
  lines:
  - 188
  - 193
  has: msg.sender.transfer(_amount);
  says: withdraw() pays the caller its own ETH balance with transfer and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-sig
  source: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  file: ETHERCExchange.sol
  line: 297
  has: '!= msg.sender) revert();'
  says: cancelOrder needs the caller's own ECDSA signature
  for:
  - what
- id: tracker-unset
  call: '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  fn: tradeTracker()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no trade tracker is called after a trade
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3'
  is: '4775365871231324961'
  says: the exchange holds 4.775 ETH itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8d48e52, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21, not PQ-19: placing a maker order needs the maker''s own ECDSA signature and no
    direct call does the same; taking others'' orders is a different act; what-2: drop ''it can still fill others''
    orders by direct call'' as the alternative; say a migrated maker can no longer place (or cancel) orders, and
    can still take others'' orders and withdraw; impact: funds-locked, not liveness: the only ETH exit is withdraw()''s
    2,300-gas transfer to the caller (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ETHERCExchange fills an order only when ecrecover of the order hash equals the maker (line 217),
    and cancelOrder needs the maker''s own signature (line 297); no function places an order on chain. Moved from
    PQ-19 to PQ-21 (entry-by-own-signature-only), INFORMATIONAL, on the refuter''s objection: taking others'' orders
    is a different act, not a direct path for the same one. Corrections by the reader: pattern and issue, impact
    liveness to funds-locked (withdraw, lines 188-193, is the only ETH exit and pays with a 2,300-gas transfer),
    title, justification and both What happens sentences rewritten, and the refuter''s cancel-sig, tracker-unset
    and eth-held checks added. Action unchanged: withdraw ETH before the account takes code that cannot accept a
    2,300-gas transfer.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() (line 217) and cancelOrder (line 297) accept only the maker's own ecrecover, with no order() or ERC-1271 path; withdraw (lines 188-193) pays by transfer with no signature"
  claims: "448e021d24720c3a72d4a9af67142ac2c36e949b0c42cdb5718bceb68998eacf"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "448e021d24720c3a72d4a9af67142ac2c36e949b0c42cdb5718bceb68998eacf"
related: []
---

## What happens

This exchange fills an order only when the maker named in it signed it with ECDSA, and a maker cancels only with its own signature; no call places an order on chain. A maker whose account takes real code can no longer place or cancel orders; it can still take others' orders and withdraw.

## Evidence

- [trade()](https://etherscan.io/address/0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3#code) reverts unless ecrecover of the order hash equals the maker named in the call.
- [withdraw()](https://etherscan.io/address/0xd8d48e52f39ab2d169c8b562c53589e6c71ac4d3#code) pays ETH to the caller with a 2,300-gas transfer and takes no signature.

## Reviewer notes

### Mechanism

trade() (lines 213-230) hashes the order with getOrderHash (keccak256 of this contract and the order fields, line 271) and reverts unless ecrecover of the prefixed hash equals _maker (line 217); tradeBalances then debits the caller as taker (line 245) and the maker. availableVolume (line 277) uses the same test, and cancelOrder (line 297) requires ecrecover to equal msg.sender. There is no order() function storing on-chain orders and no ERC-1271 call, so a maker whose account takes real code has no way to have an order filled; its earlier signed orders also stop filling. Deposits credit msg.sender (line 176); withdraw (lines 188-193) pays with transfer, withdrawToken pays tokens with no signature. The owner (0x6fef...ef21) can only change fees, the fee account, the fee-modifier and trade-tracker contracts; nothing can change the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover through Solidity 0.4.19, which forwards the remaining gas; the dossier lists no replays and no fixed gas constant.
- Ruled out: an on-chain order path beside the signature: no order() selector in the code, so posting an order is signature-only; the card states that instead of claiming a direct equivalent.
- Ruled out: a proxy or upgrade: the facts read no proxy and upgradeable no.
- Ruled out: a direct way to place an order beside the signature (PQ-19): no order() function; taking another's order is a different act, so this is entry by one's own signature (PQ-21).
- Ruled out: liveness only: withdraw pays ETH with a 2,300-gas transfer, the only ETH exit, so impact is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
