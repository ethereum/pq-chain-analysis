---
id: contract-335ce71e-fixed-gas-recovery
format: 2
title: Allowlisted signature check fails for every signature once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas, below the new price, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  code: bytecode
  code_url: https://etherscan.io/address/0x335ce71e5bb8351800459ceab23a15036ab267eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract and deploy one that gives the signature check all available gas before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  has: 60006001610bb8f1
  says: the call to the recovery precompile gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: callback-noop-dispatch
  bytecode: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  has: 6338bbfa50146100d4
  says: the dispatcher sends the proof callback to its entry at 0xd4
  for:
  - notes
- id: callback-noop-body
  bytecode: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  has: 5b50505056
  says: the callback body at 0x2f8 only pops its arguments and returns
  for:
  - notes
- id: verify-entry
  bytecode: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  has: 63c629061d146101d8
  says: c629061d is the separate verification entry
  for:
  - what
- id: verify-gated
  call: '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  data: '0xc629061d'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the verification function reverts for a caller not on the allowlist
  for:
  - what
- id: owner-live
  nonce: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
  min: 660
  says: the owner, who manages the allowlist, has sent transactions
  for:
  - what
- id: value-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x335ce71e5bb8351800459ceab23a15036ab267eb'
  is: '0'
  says: the address holds 0 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-335ce71e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the proof callback __callback(bytes32,string,bytes) is a no-op that checks nothing;
    the 3,000-gas recovery runs in c629061d, callable only by addresses on an owner-set allowlist; what-2: Oraclize''s
    silence is beside the point; the card should say the verifier has had 0 transactions in 90 days and that a live
    owner (nonce 660) can still allow callers; wrong-code: the card describes the usingOraclize consumer template
    rather than this contract''s allowlisted verifier (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified contract: its allowlisted verification function (0xc629061d; the owner, a live account,
    manages the list) recovers a signature by calling the precompile with a constant 3,000 gas, which fails for
    every signature under EIP-8151; no proxy, no upgrade. Kept CRITICAL PQ-14 (fixed gas, no update path, whatever
    it holds; it holds no ETH). Reader corrections from the refuter: the author called it an Oraclize consumer,
    but its __callback only returns and the code holds no Oraclize resolver; title, what-1/what-2 and mechanism
    now describe the allowlisted verifier (the refuter''s dispatch, gate, owner and value checks added; the Oraclize
    sender checks removed). Filed as a candidate under the lead''s ruling (option A): it waits for a reader of another
    model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the one CALL to 0x01 gets constant PUSH2 0x0bb8 (60006001610bb8f1), reached via allowlisted c629061d (reverts for 0xdead); no EIP-1967 slot, no upgradeTo, no ERC-1271"
  claims: "40bdce1fe62974902272ae08441b4bfadd868bc44645d053c8a5e4ec807a0f01"
related: []
---

## What happens

This contract's verification function, open only to callers its owner allowlists, recovers a signature by calling the precompile with a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so every check fails, and the code cannot change. It holds no ETH.

## Evidence

- The [deployed bytecode](https://etherscan.io/address/0x335ce71e5bb8351800459ceab23a15036ab267eb#code) calls the recovery precompile with a constant 3,000 gas (PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

Unverified code (4,298 bytes). Its one call to address 0x01 is at byte 4,214: PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL, so the precompile gets 3,000 gas; the routine returns the call's success flag with the recovered address. That routine is reached from selector 0xc629061d, which reverts for a caller not on the owner's allowlist. The code also has the selector 0x38bbfa50 (__callback(bytes32,string,bytes)), but its body only pops its arguments and returns, and the code holds no Oraclize resolver address: it is not an Oraclize consumer. Under EIP-8151 a successful recovery needs more than 3,000 gas, so the call fails and every signature is rejected. No proxy slot and no upgrade function; owner() is an account without code that has sent 660 transactions. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 slot is empty and upgradeTo(address) is absent.
- Ruled out: a second recovery path with more gas: 0bb8 occurs once in the code and the other CALLs do not target address 0x01.

### Questions

- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
