---
id: contract-1f766e72-signed-shortcut-lost
format: 2
title: Token owner's signed trading switch stops working once the owner takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed route stops for an owner with real code; the owner's direct call does the same, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f611146f859aa3dad3c92b5811363f594222fc5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use startTrading directly, not the signed route, once the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: permit-path
  bytecode: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  has: 600060018288888860405160008152602001604052604051611f899493929190614d7c565b6020604051602081039080840390855afa158015611fab573d6000803e3d6000fd5b505050602060405103519050611fbf611708565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461202c57
  says: the signed route recovers a signature with all gas and compares it with the owner, with no code check between
  for:
  - evidence-1
  - justification
  - what
- id: permit-flags
  bytecode: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  has: 5b6001600e60016101000a81548160ff0219169083151502179055506001600e60026101000a81548160ff021916908315150217905550
  says: when the owner comparison passes, the signed route sets two trading flags
  for:
  - evidence-2
- id: direct
  bytecode: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  has: 61112061281e565b73ffffffffffffffffffffffffffffffffffffffff1661113e611708565b73ffffffffffffffffffffffffffffffffffffffff1614611194576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161118b9061464a565b60405180910390fd5b6001600e60016101000a81548160ff0219169083151502179055506001600e60026101000a81548160ff0219169083151502179055
  says: startTrading requires the caller to equal the owner, then sets the same two flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  fn: startTradingWithPermit(uint8,bytes32,bytes32)
  says: the code has the signed route's function
  for:
  - what
- id: sel-start
  selector: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  fn: startTrading()
  says: the code has a direct startTrading function
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - what
- id: owner-call
  call: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  fn: owner()(address)
  is: '0x5f611146f859aa3dad3c92b5811363f594222fc5'
  says: the owner at the block
  for:
  - notes
- id: owner-slot
  storage: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  slot: '0x5'
  is: '0x0000000000000000000000005f611146f859aa3dad3c92b5811363f594222fc5'
  says: slot 5 holds the owner that the signature must match
  for:
  - what
- id: trading-on
  call: '0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de'
  fn: tradingActive()(bool)
  is: true
  says: trading is already on at the block
  for:
  - what
- id: owner-nocode
  code: '0x5f611146f859aa3dad3c92b5811363f594222fc5'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1f766e72, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Token owner''s signed trading switch stops working once the owner takes real code. The owner can
    switch trading on with a signed message; the contract requires the signer to be its stored owner. If the owner''s
    account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The owner can
    still call startTrading itself, and trading is already on. Use startTrading directly, not the signed route,
    once the owner''s account moves to real code. INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter
    agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The owner can switch trading on with a signed message; the contract requires the signer to be its stored owner. If the owner's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The owner can still call startTrading itself, and trading is already on.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de#code) recovers a signature and requires the signer to equal the stored owner.
- [Contract bytecode](https://etherscan.io/address/0x1f766e72546a8d73bc824ab0ccac1b8c27f3a8de#code): startTrading, restricted to the owner, sets the same flags as the signed route.

## Reviewer notes

### Mechanism

startTradingWithPermit(uint8,bytes32,bytes32) hashes a fixed message with the chain id and this address, runs the ecrecover precompile (address 1, all remaining gas forwarded) and compares the result with the owner in slot 5, the same value owner() returns. On a match it sets two flags in slot 14. startTrading() requires the caller to be that same owner and sets the same two flags, so the signature adds no power the owner lacks. transferOwnership and renounceOwnership are owner-only, so a rotation exists, but the direct call makes it unnecessary for this act. The owner is a plain account (no code) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery call is passed GAS, not a constant, so PQ-14 does not apply.
- Ruled out: ERC-1271: no code check or call between the recovery and the owner comparison; isValidSignature(bytes32,bytes) is absent.
- Ruled out: other signature checks: the code holds three STATICCALLs; one is this recovery, the others call a selector from the stack and WETH().
- Ruled out: rotate-then-migrate (PQ-17): the owner can do the same act by a direct call, so patterns.md rule 3 gives PQ-19.
- Ruled out: value: the contract holds no ETH and no priced tokens; nothing is at stake beyond the owner's ability to re-run the switch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
