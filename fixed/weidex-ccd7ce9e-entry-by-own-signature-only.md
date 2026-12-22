---
id: weidex-ccd7ce9e-entry-by-own-signature-only
format: 2
title: WeiDex makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Orders exist only as the maker's ECDSA signature; it breaks only if a maker moves its account to
  real code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  name: WeiDex
  code: verified
  code_url: https://etherscan.io/address/0xccd7ce9ec004bfbd5711245f917d6109813a909c#code
  copies: 1
  admin: '0x3f6c7b86b9abe41a1cf2feba0bb74979409b9120'
value:
  usd: 7493
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell makers that orders signed by an account with real code stop filling; deposits still leave by direct
  withdrawal.
evidence_level: source
checks:
- id: maker-sig
  source: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  file: WeiDex.sol
  line: 681
  has: ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", orderHash)), _v, _r, _s) == _order.maker
  says: takeOrder accepts an order only if ECDSA recovery of its hash gives the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-eth
  source: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  file: WeiDex.sol
  lines:
  - 590
  - 603
  has: user.transfer(_amount);
  says: withdrawEthers pays the caller its own ETH balance without a signature
  for:
  - action
  - evidence-2
  - what
- id: withdraw-tok
  source: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  file: WeiDex.sol
  lines:
  - 612
  - 632
  has: Token(_tokenAddress).transfer(user, _amount)
  says: withdrawTokens pays the caller its own token balance without a signature
  for:
  - action
  - evidence-2
  - what
- id: inner-transfer
  source: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  file: WeiDex.sol
  lines:
  - 641
  - 658
  has: balances[_tokenAddress][_to] = balances[_tokenAddress][_to].add(_amount);
  says: transfer moves the caller's internal balance to any address without a signature
  for:
  - what
- id: credit
  source: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  file: WeiDex.sol
  line: 564
  has: balances[ETH][_beneficiary] = balances[ETH][_beneficiary].add(msg.value);
  says: deposited ETH is credited to the depositing user or its beneficiary
  for:
  - whose
- id: migration-off
  call: '0xccd7ce9ec004bfbd5711245f917d6109813a909c'
  fn: isMigrationAllowed()(bool)
  args: []
  is: 'false'
  says: fund migration to a new exchange is switched off at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccd7ce9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to entry-by-own-signature-only (PQ-21, INFORMATIONAL): WeiDex takeOrder (line
    681) accepts an order only when ECDSA recovery gives its maker, with no ERC-1271 path and no function that places
    an order on chain. Impact liveness, checked by the reader against the 2,300-gas rule: withdrawEthers pays with
    transfer, but the internal transfer moves a balance to any address without a signature, so ETH is not locked
    (unlike the Bitcratic and EtherC cards, which have no such path). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: takeOrder (WeiDex.sol:681) fills only orders whose ECDSA signer is the maker, with no on-chain order placement; withdrawEthers, withdrawTokens and transfer need no signature"
  claims: "07a9a1d344069ddaeb26158c5c16d3c6b762effd9b7a6b442d3a9a153990f4ba"
related: []
---

## What happens

WeiDex fills an order only if its maker signed it with ECDSA; no function places an order on chain. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. Its balances still leave by direct withdrawal or internal transfer.

## Evidence

- [takeOrder](https://etherscan.io/address/0xccd7ce9ec004bfbd5711245f917d6109813a909c#code) requires that ecrecover of the order hash equals the order's maker.
- [withdrawEthers and withdrawTokens](https://etherscan.io/address/0xccd7ce9ec004bfbd5711245f917d6109813a909c#code) pay the caller its own balance and take no signature.

## Reviewer notes

### Mechanism

takeBuyOrder, takeSellOrder, takeSellTokenOrder and takeBuyTokenOrder (and the batch functions takeAllOrRevert/takeAllPossible, which delegatecall them) all go through takeOrder (lines 668-722), which requires ecrecover(personal-sign prefix + createHash(order)) == order.maker (line 681) and then moves the maker's and the taker's internal balances. No function stores an order on chain and no ERC-1271 path exists, so a maker can only offer a trade by an ECDSA signature. cancelOrder (lines 735-761) requires the recovered address to be msg.sender; a maker with real code cannot cancel, but its signed orders also no longer pass takeOrder, so nothing it signed can be filled. The maker can still trade as a taker (msg.sender is the taker), withdraw ETH (withdrawEthers, lines 590-604, a 2,300-gas transfer to the caller), withdraw tokens (withdrawTokens, lines 612-633), or move its internal balance to another address (transfer, lines 641-658), all without a signature. Deposits are credited to the depositor or a named beneficiary (line 564).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to place an order (as EtherDelta's order()): none; every fill passes takeOrder's ECDSA check (line 681), so this is entry by own signature, not a signed shortcut beside a direct call.
- Ruled out: funds locked: withdrawEthers uses a 2,300-gas transfer, but transfer (lines 641-658) moves an internal balance to any address without a signature, and withdrawTokens needs none either.
- Ruled out: a signature another party already acted on: orders are checked in the same call that fills them, so no taker relies on an earlier check.
- Ruled out: migration to a new exchange: isMigrationAllowed is false and newExchangeAddress is zero at the block; the owner (an account without code) can turn it on.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
