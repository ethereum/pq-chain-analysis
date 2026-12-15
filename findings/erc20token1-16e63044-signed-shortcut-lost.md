---
id: erc20token1-16e63044-signed-shortcut-lost
format: 2
title: Token owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut breaks if the owner's account takes real code; the owner can still enable
  trading directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  name: ERC20Token1
  code: verified
  code_url: https://etherscan.io/address/0x16e63044842514ffdf8f6c7ced61ca75c380db8e#code
  copies: 3
  family: ef73df555e4b390cb77efd18fcb9ffa2
  upgradeable: 'no'
  admin: '0x5ac0d6fded311b7cdaa9e8edcaa7bdfe874e0cf8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call enableTrading from the owner account instead of a signed permit once that account has real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  file: contracts/ERC20/ERC20Token1.sol
  lines:
  - 396
  - 397
  has: require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must come from the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  file: contracts/ERC20/ERC20Token1.sol
  lines:
  - 364
  - 367
  has: function enableTrading() external onlyOwner {
  says: the owner can enable trading by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  fn: owner()(address)
  is: '0x5ac0d6fded311b7cdaa9e8edcaa7bdfe874e0cf8'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x5ac0d6fded311b7cdaa9e8edcaa7bdfe874e0cf8'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: trading
  call: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  fn: tradingActive()(bool)
  is: false
  says: trading is not enabled at the block
  for:
  - what
- id: name
  call: '0x16e63044842514ffdf8f6c7ced61ca75c380db8e'
  fn: name()(string)
  is: AndriTest
  says: the token calls itself AndriTest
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
- who: r-16e63044, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC20Token1 (AndriTest), a test token whose trading switch can be flipped by anyone holding the
    owner''s ECDSA signature (enableTradingWithPermit) or by the owner directly (enableTrading, onlyOwner). The
    owner is a live account with no code and trading is still off at the block. Moved from PQ-17 (rotate a stored
    signer) to PQ-19 (signed shortcut lost): the key checked is the owner itself and a direct call does the same
    act. INFORMATIONAL migration notice; the owner calls enableTrading directly once its account has real code.
    The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (ERC20Token1.sol:369-401) requires ecrecover to return owner(); enableTrading (364-367) sets the same flags for the owner directly; owner has no code, trading off."
  claims: "82b8f63e33812dac073c9cfb64a3fcda6c4a7b7f12f3aeed4935fceeffb56809"
related: []
---

## What happens

This test token lets anyone enable trading with an ECDSA signature from the owner, who can also call enableTrading directly. Trading is not enabled yet. If the owner's account takes real code, the signed path fails; an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x16e63044842514ffdf8f6c7ced61ca75c380db8e#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0x16e63044842514ffdf8f6c7ced61ca75c380db8e#code) does the same for a direct call from the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 369-401) builds an EIP-712 digest of a fixed message with nonce 0, recovers it with ecrecover (line 396), requires the result to equal owner() (line 397), then sets tradingActive and swapEnabled. enableTrading (lines 364-367) sets the same two flags for a direct call guarded by onlyOwner. At the block the owner is an account with no code and trading is still off, so both paths are open. Under EIP-8151 an owner whose account takes real code can no longer use the signed path, but keeps the direct one; ownership can also be handed to another account with transferOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 396-397); the direct call enableTrading covers the same act instead.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: tradingActive and swapEnabled are false at the block and the owner is a live account without code, so the signed path can still be used.
- Ruled out: funds at stake: the address holds no ETH and none of its own tokens at the block; the owner holds the whole supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
