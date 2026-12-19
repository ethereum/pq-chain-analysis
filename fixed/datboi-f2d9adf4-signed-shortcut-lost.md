---
id: datboi-f2d9adf4-signed-shortcut-lost
format: 2
title: DATBOI's owner loses its signed trading switch after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost if the owner moves to real code; the owner can still start trading
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  name: DATBOI
  code: verified
  code_url: https://etherscan.io/address/0xf2d9adf41e13561f1e214092a545fcf49960344c#code
  copies: 1
  admin: '0xab0491126c481b87308d7076b370e209605106a2'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Start trading with the direct enableTrading call from the owner account, or use the signed permit before
  that account moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  file: DATBOI.sol
  line: 670
  has: address sender = ecrecover(digest, v, r, s);
  says: enableTradingWithPermit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  file: DATBOI.sol
  lines:
  - 671
  - 674
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must be the owner, and the function then turns trading and swaps on
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  file: DATBOI.sol
  lines:
  - 638
  - 641
  has: function enableTrading() external onlyOwner {
  says: the owner turns trading and swaps on by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  fn: owner()(address)
  is: '0xab0491126c481b87308d7076b370e209605106a2'
  says: the owner at the block
  for:
  - whose
- id: owner-eoa
  code: '0xab0491126c481b87308d7076b370e209605106a2'
  is: empty
  says: the owner account has no code at the block, so it can still sign the permit today
  for:
  - action
- id: trading-off
  call: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  fn: DATTradingActive()(bool)
  is: false
  says: trading has not been turned on at the block
  for:
  - what
- id: owner-bal
  call: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab0491126c481b87308d7076b370e209605106a2'
  is: '999999999999999999968377223'
  says: the owner holds all but 31,622,777 of the 10^27 smallest token units (1,000,000,000 tokens)
  for:
  - what
- id: supply
  call: '0xf2d9adf41e13561f1e214092a545fcf49960344c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 tokens (10^27 smallest units)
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
- who: r-f2d9adf4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DATBOI token: enableTradingWithPermit recovers an ECDSA permit and requires it to equal owner(),
    then turns trading and swaps on; the owner can do the same by the direct onlyOwner enableTrading, so an owner
    whose account takes real code loses only the signed shortcut: moved from rotate-signer-before-migrating to signed-shortcut-lost,
    PQ-19, INFORMATIONAL. Trading is off at the block; the owner is an account without code holding almost all the
    supply. Refuter agreed on every attempt; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit requires ecrecover == owner() (DATBOI.sol:670-674) and enableTrading sets the same flags onlyOwner (638-641); at the block trading is off, owner has no code"
  claims: "cfc1c567c7fd6ffb7d180c9897c95280453d375eda155cb709c82ecf0ca7e990"
related: []
---

## What happens

Anyone can start DATBOI trading with a permit the owner signed with ECDSA. Trading has not started; the owner holds almost all the supply. If the owner's account takes real code, that permit stops counting; an EIP-7702 delegation keeps working, and the owner can still call enableTrading directly.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xf2d9adf41e13561f1e214092a545fcf49960344c#code) recovers the signer with ECDSA and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0xf2d9adf41e13561f1e214092a545fcf49960344c#code) does the same for the owner by a direct call, with no signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 643-675) builds an EIP-712 digest of a fixed 'Enable Trading' message with nonce 0, recovers it with ecrecover and requires the result to equal owner(); it then sets DATTradingActive and DatSwapEnabled. enableTrading (lines 638-641) sets the same two flags for onlyOwner callers. _transfer (lines 811-813) blocks transfers between non-excluded accounts while DATTradingActive is false. At the block, DATTradingActive is false, the owner is an account with no code, and it holds all but 31,622,777 of the 10^27 smallest units of supply. Under EIP-8151 an owner whose account has real code can no longer sign the permit, but it can still call enableTrading itself, so nothing is locked. The owner can be replaced with transferOwnership or renounceOwnership (lines 38-45).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored key that only a signature can use (the old root issue): the owner can do the same act by the direct enableTrading call (lines 638-641), so this is a lost shortcut, not a key to rotate.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 643-675).
- Ruled out: a fault with nobody migrating: the recovery is a plain ecrecover with all gas forwarded; no fixed gas amount appears in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
