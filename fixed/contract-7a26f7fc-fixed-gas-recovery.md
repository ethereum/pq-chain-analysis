---
id: contract-7a26f7fc-fixed-gas-recovery
format: 2
title: Order checker rejects ECDSA-signed 1inch orders once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its 3,000-gas signature check fails for every ECDSA order under EIP-8151, and the code cannot be
  changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a26f7fc44a0efcd7b156419269ff4895828d871#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement that gives the signature check all remaining gas, and move its users to it before EIP-8151.
evidence_level: bytecode
checks:
- id: code
  code: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  is: contract
  bytes: 23894
  says: the address holds 23,894 bytes of contract code
  for:
  - notes
- id: fixed-gas
  bytecode: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  has: 6001610bb8fa
  says: the code calls the ecrecover precompile (0x01) by STATICCALL with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fails-false
  bytecode: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  has: 6001610bb8fa915191159283156138e4575b5050506138d757
  says: after the 3,000-gas call, a failed call or a different address jumps to 0x38d7, the branch that returns
    false
  for:
  - evidence-1
  - justification
  - what
- id: compact
  bytecode: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  has: 6101248801356001600160ff1b03
  says: the code reads vs from calldata and masks it to the low 255 bits, the compact (r, vs) form of an ECDSA signature
  for:
  - what
- id: router
  bytecode: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  has: 73111111125421ca6dc452d289314280a0f8842a6561c350fa
  says: the code reads the router 0x1111...2a65 by STATICCALL with 50,000 gas
  for:
  - what
- id: router-name
  call: '0x111111125421ca6dc452d289314280a0f8842a65'
  fn: eip712Domain()(bytes1,string,string)
  is:
  - '0x0f'
  - 1inch Aggregation Router
  - '6'
  says: the router the code calls names itself 1inch Aggregation Router version 6
  for:
  - what
- id: hash-order
  bytecode: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  has: 63802b2ef160e01b
  says: the code builds a call to the router's hashOrder (selector 0x802b2ef1)
  for:
  - what
- id: no-proxy
  storage: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: no-owner
  call: '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner()
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a26f7fc44a0efcd7b156419269ff4895828d871'
  is: 0
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-7a26f7fc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified read-only 1inch v6 order checker: after hashOrder it calls ecrecover with a constant
    3,000 gas and returns false on failure, never falling back to its ERC-1271 branch; no owner, no storage write,
    no upgrade. Under EIP-8151 every ECDSA-signed order reads invalid. Re-rated MEDIUM to CRITICAL, PQ-14. The first
    author asked whether a read-only check counts; the reader ruled that a view reporting every order invalid is
    a function dead for good, and the redo author found no full-gas path. Refuter agreed. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified read-only 1inch v6 order checker: after hashOrder it calls ecrecover with a constant 3,000 gas and returns false on failure, never falling back to its ERC-1271 branch; no owner, no stora..."
  claims: "ae69c10a0d34944c26a9172cd3210478fbd18aade7b6d614b7da289bb78b6872"
related: []
---

## What happens

This read-only helper checks 1inch limit orders: it asks the 1inch router for the order hash and checks a compact ECDSA signature with a fixed 3,000 gas. Under EIP-8151 that check costs at least 3,200 gas, so it fails and every ECDSA-signed order reads as invalid.

## Evidence

- The [deployed code](https://etherscan.io/address/0x7a26f7fc44a0efcd7b156419269ff4895828d871#code) calls the signature check with a constant 3,000 gas and treats a failed call as a bad signature.
- The code is not a proxy, has no upgrade function and no owner ([code](https://etherscan.io/address/0x7a26f7fc44a0efcd7b156419269ff4895828d871#code)).

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The single external function (selector 0xc7247b49) builds a hashOrder call to the 1inch Aggregation Router v6 (0x1111...2a65, STATICCALL with 50,000 gas at 0x3678). On the ECDSA branch it reads r and vs from calldata (vs at offset 0x124), splits vs into s (low 255 bits, checked against half the curve order) and v = (vs >> 255) + 27, and calls 0x01 by STATICCALL with a constant 3,000 gas (0x3710: PUSH1 0x01 PUSH2 0x0bb8 STATICCALL). If the call fails (ISZERO on the success flag, jump to 0x38e4 skipped) or the returned address differs from the expected one, it jumps to 0x38d7, which returns 0 (false); otherwise it continues and returns 1 at 0x375b. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold) gas, so the 3,000-gas call always fails and the check reports false. The other branch asks the address through ERC-1271 isValidSignature (selector 0x1626ba7e built as 0x0b135d3f << 1, 100,000 gas at 0x39d0); an account without real code returns nothing there, so for an ECDSA maker only the 3,000-gas recovery can succeed. The code has no DELEGATECALL, no EIP-1967 slot, no upgrade function and no owner, so the gas amount cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a full-gas recovery for 65-byte or other signatures: the disassembly has exactly one call to 0x01 (at 0x3715, 3,000 gas) and no GAS opcode at all; every STATICCALL takes a constant gas amount (50,000, 100,000 or 3,000). The other PUSH2 0x0bb8 at 0x57db is not followed by a call (a 3,000 fee-tier constant).
- Ruled out: ERC-1271 as an alternative for ECDSA makers: the 100,000-gas isValidSignature branch only answers for accounts with code; an EOA returns no data. A maker with an EIP-7702 delegation whose delegate answers ERC-1271 might pass there, but I did not decode which input selects that branch (no EXTCODESIZE in the code), so the card speaks only of ECDSA-signed orders.
- Ruled out: an update path: EIP-1967 slot empty, no upgradeTo selector, owner() reverts, and the code has no DELEGATECALL (scaffold).
- Ruled out: value or state at stake: every external call is a STATICCALL (no CALL, SSTORE, LOG or CREATE in the disassembly), the address holds no ETH and no priced tokens, and no transaction called it in the 90 days to the block; a read-only helper is used through eth_call, which leaves no trace, so its users cannot be shown. The rule for a fixed gas amount with no update path rates it CRITICAL whatever it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
