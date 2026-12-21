---
id: contract-415e9428-signed-shortcut-lost
format: 2
title: A trading bot accepts ERC-1271 signatures only from one fixed key
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still runs any code here by a
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  code: bytecode
  code_url: https://etherscan.io/address/0x415e9428294a582a2fc37c660e31af423927b1d5#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before giving 0xad71...9b21 real code, act through delegate() by direct call or deploy a bot that asks that
  account through ERC-1271.
evidence_level: bytecode
checks:
- id: sigconst
  bytecode: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the ecrecover call forwards all gas and its result is compared with the literal key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  has: '14156102825763'
  says: on a match the code jumps to return the ERC-1271 magic value
  for:
  - what
- id: selector
  selector: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  fn: isValidSignature(bytes32,bytes)
  says: the bot exposes ERC-1271 isValidSignature
  for:
  - what
- id: delegate
  bytecode: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  has: 6100b03373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: delegate() requires CALLER equal to the key
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegatecall
  bytecode: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  has: 6001600160a01b03165af4
  says: delegate() then DELEGATECALLs an address from calldata with all gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: kill
  bytecode: '0x415e9428294a582a2fc37c660e31af423927b1d5'
  has: 6100623373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461032a565b33ff
  says: the kill function requires CALLER equal to the key and selfdestructs to it
  for:
  - whose
- id: keydeleg
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the key's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x415e9428294a582a2fc37c660e31af423927b1d5'
  is: '0'
  says: the bot holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-415e9428, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the key still calls delegate and kill directly; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Settled by checks: bytecode compares ecrecover to the literal key and returns magic; delegate() gates on the key then DELEGATECALLs; key holds a 7702 delegation; no ETH; no duplicate filed."
  claims: "d6e8404127ac349ad71c469f81c767354a0273cf3a0f3b433585e6efe5a806c5"
related: []
---

## What happens

This bot's isValidSignature returns the magic value only when ecrecover gives the key 0xad71...9b21, fixed in its code. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the key can still act here through delegate().

## Evidence

- [Runtime code](https://etherscan.io/address/0x415e9428294a582a2fc37c660e31af423927b1d5#code) compares the ecrecover result with the literal 0xad71...9b21.
- [The same code](https://etherscan.io/address/0x415e9428294a582a2fc37c660e31af423927b1d5#code) lets CALLER 0xad71...9b21 delegatecall any address through delegate().

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (no decompiler output). isValidSignature (0x1626ba7e) takes a 65- or 64-byte signature, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL), and returns 0x1626ba7e only if the result equals the literal PUSH20 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, else zero without reverting. Selector 0xc89e4361 requires CALLER == that literal and then DELEGATECALLs an address taken from calldata with all gas, so the key can run any code in this contract's context by a direct call. 0x83197ef0 requires the same caller and selfdestructs to it. Two swap paths (0xfa461e33 and 0x1944799f) check tx.origin against the key; 0x1944799f also requires CALLER 0xa88800cd213da5ae406ce248380802bd53b47647. No storage slot holds the key and no proxy slot is set, so nothing but a new deployment changes it. The key is an EOA with an EIP-7702 delegation (nonce 16,957), which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: no proxy slot or storage read backs the key; it is a PUSH20 literal in the code, and the key keeps a direct path through delegate(), so the old root issue does not fit.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS then STATICCALL to 0x01).
- Ruled out: funds-locked: delegate() and 0x83197ef0 need only a direct call from the key, which EIP-8151 does not touch; the bot holds no ETH at the block.
- Ruled out: the tx.origin checks on the swap paths: under EIP-8141 an account with code sends its own transaction and stays tx.origin, so they are not lost by themselves.
- Ruled out: copies: the same signing idiom runs in other bots of the same key (for example 0xd1742b3c...), each its own card; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
