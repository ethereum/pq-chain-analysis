---
id: contract-d1742b3c-signed-shortcut-lost
format: 2
title: A resolver bot accepts ERC-1271 signatures only from one fixed key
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
  address: '0xd1742b3c4fbb096990c8950fa635aec75b30781a'
  code: decompiled
  code_url: code/0x0e52ad06c0b81dd7240cf0c474542ea16a61afab724443422cf2f61832eef028.sol
  copies: 2
  family: d744f8ad56e0ed440e10a88d9cca8304
value:
  usd: 9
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
  bytecode: '0xd1742b3c4fbb096990c8950fa635aec75b30781a'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the ecrecover call forwards all gas and its result is compared with the literal key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selector
  selector: '0xd1742b3c4fbb096990c8950fa635aec75b30781a'
  fn: isValidSignature(bytes32,bytes)
  says: the bot exposes ERC-1271 isValidSignature
  for:
  - what
- id: delegate
  bytecode: '0xd1742b3c4fbb096990c8950fa635aec75b30781a'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: delegate() and the kill function require CALLER equal to the key
  for:
  - action
  - evidence-2
  - justification
  - what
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
  - '0xd1742b3c4fbb096990c8950fa635aec75b30781a'
  is: '0'
  says: the bot holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d1742b3c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified resolver bot: its ERC-1271 check accepts only the fixed key 0xad71...9b21, which keeps
    full control by calling delegate() itself; no proxy or slot holds the key, so ''upgrade-only'' was wrong. Moved
    to signed-shortcut-lost (PQ-19), INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This bot's isValidSignature returns the magic value only when ecrecover gives the key 0xad71...9b21, fixed in its code; else zero. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the key can still act here through delegate().

## Evidence

- [Runtime code](https://etherscan.io/address/0xd1742b3c4fbb096990c8950fa635aec75b30781a#code) compares the ecrecover result with the literal 0xad71...9b21.
- [The same code](https://etherscan.io/address/0xd1742b3c4fbb096990c8950fa635aec75b30781a#code) lets CALLER 0xad71...9b21 delegatecall any address through delegate().

## Reviewer notes

### Mechanism

Unverified code (disassembly, decompiler as a lead). isValidSignature (0x1626ba7e) takes a 65- or 64-byte signature, calls the ecrecover precompile with all remaining gas, and returns 0x1626ba7e only if the result equals the literal PUSH20 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, else 0 (no revert). delegate() (0xc89e4361, entry 0x2de, JUMPDEST byte checked) requires CALLER == that same literal and then DELEGATECALLs an address taken from calldata with all gas, so the key can run any code in this contract's context by a direct call. 0x83197ef0 also requires that caller and selfdestructs (since EIP-6780 this sends the ETH out but leaves the code). No storage holds the key and there is no upgrade path, so the old claim that an upgrade can replace it does not hold; the key is fixed, but the key keeps a direct path. The key is an EOA with an EIP-7702 delegation (nonce 16,957), which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-upgrade-only: no proxy slot or storage read backs the key; it is a code literal.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS then STATICCALL).
- Ruled out: funds-locked: delegate() and 0x83197ef0 need only a direct call from the key, untouched by EIP-8151.
- Ruled out: a copy of this code exists (the row covers two addresses); it is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
