---
id: kosmyk-cash-bfc19b28-rotate-signer-before-migrating
format: 2
title: Kosmyk cash owner must open trading or hand over ownership before real code
status: confirmed
severity: INFORMATIONAL
justification: Trading opens only on the owner's signature; the owner can hand ownership to a plain key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  name: Kosmyk_cash
  code: verified
  code_url: https://etherscan.io/address/0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a53cff34d6489be1028abc57c60a5748f25f8ee'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable trading with the owner's signature, or transfer ownership to a plain key, before moving the owner
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  file: contracts/ERC20/Kosmyk_cash.sol
  lines:
  - 893
  - 894
  has: require(sender == owner(), "Invalid signature");
  says: the signer recovered with ecrecover must be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setflag
  source: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  file: contracts/ERC20/Kosmyk_cash.sol
  line: 896
  has: swapEnabled = true;
  says: a valid owner signature opens trading
  for:
  - evidence-1
  - what
- id: gate
  source: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  file: contracts/ERC20/Kosmyk_cash.sol
  lines:
  - 906
  - 907
  has: require(swapEnabled, "Trading is not enabled");
  says: transfers where neither side is the owner need trading open
  for:
  - justification
  - what
- id: transfer
  source: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  file: contracts/ERC20/Kosmyk_cash.sol
  lines:
  - 43
  - 46
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  file: contracts/ERC20/Kosmyk_cash.sol
  line: 35
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner is a plain caller check
  for:
  - evidence-2
- id: closed
  call: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  fn: swapEnabled()(bool)
  is: false
  says: trading is not open at the block
  for:
  - what
- id: supply
  call: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply
  for:
  - what
  - whose
- id: ownerbal
  call: '0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a53cff34d6489be1028abc57c60a5748f25f8ee'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: ownercode
  code: '0x3a53cff34d6489be1028abc57c60a5748f25f8ee'
  is: empty
  says: the owner is a plain account with no code today
  for:
  - what
- id: ownernonce
  nonce: '0x3a53cff34d6489be1028abc57c60a5748f25f8ee'
  min: 29
  says: the owner has sent transactions and is live
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bfc19b28, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: only the owner''s signature opens trading, and the owner can hand over ownership
    by a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the owner's ecrecover match opens trading, still closed at the block; the live owner can hand over ownership by a direct call: PQ-17, INFORMATIONAL."
  claims: "113d2178c0c640ab3ddb05fc382cbe833113dd32066b0769c2cfa697941cc8fa"
related: []
---

## What happens

Kosmyk cash lets holders other than its owner move tokens only after trading opens, which needs the owner's ECDSA signature. Trading is still closed and the owner holds the whole supply. If the owner account takes real code, its signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [allowTradingWithPermit](https://etherscan.io/address/0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f#code) recovers the signer with ecrecover and requires it to be the owner before it opens trading.
- [transferOwnership](https://etherscan.io/address/0xbfc19b281549e8c191e3f03de3cbc1ab5e7bd84f#code) lets the owner hand ownership to another address by a direct call.

## Reviewer notes

### Mechanism

allowTradingWithPermit (lines 866-897) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), recovers the signer with ecrecover (line 893), requires it to equal owner() (line 894) and sets swapEnabled (line 896). _transfer (lines 906-907) requires swapEnabled for every transfer where neither side is the owner. No other line sets swapEnabled. owner() is an EOA (no code, nonce 29) holding the whole supply of 1e27 units; swapEnabled is false at the block. transferOwnership (lines 43-46, onlyOwner) replaces the owner on a direct call, so the owner can rotate before or after migrating; the new owner then signs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or direct-call path to open trading: allowTradingWithPermit is the only line that sets swapEnabled (line 896) and it asks no contract.
- Ruled out: a closed path: swapEnabled is false and the owner is a live EOA (nonce 29), so trading can still be opened.
- Ruled out: a proxy or unused implementation: the address is not a proxy and its own state is set (owner, supply, pair).
- Ruled out: a rated issue: nobody else holds tokens (the owner holds the whole supply), and no fixed gas is given to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
