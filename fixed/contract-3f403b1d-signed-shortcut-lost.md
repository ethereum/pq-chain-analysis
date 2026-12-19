---
id: contract-3f403b1d-signed-shortcut-lost
format: 2
title: Trading contract's key loses its signed path if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key moves to real code, and the key keeps a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the key's account takes real code, act through the key's direct call instead of ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel1271
  bytecode: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  has: 631626ba7e
  says: the dispatcher has the ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  has: 60015afa50739b288bb8e08a3b943023557387fbed83c2f8cc4b815114610110578152f35b50630b135d3f60e11b8152f3
  says: ecrecover gets all gas; only a result equal to the constant 0x9b28...cc4b returns the magic value 0x1626ba7e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosload
  bytecode: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  has: 739b288bb8e08a3b943023557387fbed83c2f8cc4b8151
  says: the signer is a 20-byte constant pushed from the code, compared directly with the recovered address
  for:
  - justification
  - what
- id: delegate
  bytecode: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  has: 5b81925061028333739b288bb8e08a3b943023557387fbed83c2f8cc4b146102d0565b81601719360191826018833760401c6001600160a01b03165af43d82803e156102aa573d90f3
  says: delegate() requires the caller to be the signer address and then delegate-calls a target taken from the
    calldata
  for:
  - what
  - whose
- id: whitelist
  bytecode: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  has: 5b7380dab768791d2074c34166635fcc99d843e6b3c9811473ccc1db67d4f3c9dd29602ceeb8192eaa610a331b821417738a1cd5999d5dd8d8040350662cce41abfec20a7f8214731ca794ee6edf831df728925ccf1923a8f83af3b783141717907305fe57198ed5480fad0348a31f705e75e4d4b459811473513dc1c68ac9261208983bed602792fad121785f82141790739b288bb8e08a3b943023557387fbed83c2f8cc4b73ceeffb0cb54aa4632656d9356fdb17242fbca994821491141717171561045157565b
  says: the trading entry points admit only eight constant operator addresses, the signer among them
  for:
  - whose
- id: keyeoa
  code: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-2
  - what
- id: keynonce
  nonce: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  is: 231
  says: the signing key has sent 231 transactions
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: direct-ok
  call: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  is: 0x
  says: the direct path succeeds from the key holder (empty target), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from any other account reverts
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3f403b1d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract whose ERC-1271 accepts only the constant key 0x9b28..cc4b. Moved from
    signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL from MEDIUM: the key keeps 0xc89e4361, a
    delegatecall only it may make. Reader correction under the lead''s ruling on patterns.md step 3: the author
    had PQ-17; the reader added eth_call checks of 0xc89e4361 from the key and from another account and rewrote
    the text. Refuter agrees with the PQ-19 card. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 compares with constant 0x9b28..cc4b; 0xc89e4361 succeeds from the key and reverts from others: the direct path PQ-19 names"
  claims: "bf51eb2a194153f467922a8cabe4fd65b1d2dbccf29533b6afc0c665286e7613"
related: []
---

## What happens

This unverified trading contract approves ERC-1271 signatures only when ECDSA recovers one key written into its code. If that key's account takes real code, those signatures stop counting; a delegation keeps working. The key still acts by a direct call only it may make.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3f403b1dbb93bec0a1d530369aaa350c51c0ebaa#code) recovers the signer with ECDSA and returns the approval value only for one address fixed in the code.
- [The signing key](https://etherscan.io/address/0x9b288bb8e08a3b943023557387fbed83c2f8cc4b) is an account without code that has sent 231 transactions.

## Reviewer notes

### Mechanism

Unverified runtime code (2,947 bytes). isValidSignature (0x1626ba7e, at 0x7c) takes a 65-byte or 64-byte (compact) signature, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0xee), compares the result with the constant 0x9b288bb8e08a3b943023557387fbed83c2f8cc4b and returns 0x1626ba7e only on a match. The runtime code has no SLOAD or SSTORE, so the signer cannot be set from storage. delegate() (0xc89e4361, at 0x261) lets only that same address delegate-call any target given in the calldata, so the key holder controls the contract and its funds directly; a delegate-call cannot change the runtime code that holds the constant. Other entry points (settleOrders, resolveOrders, uniswapV3SwapCallback) are gated to a list of eight constant addresses, including the signer, through tx.origin or the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (bytes 60015afa), so nothing fails with nobody migrating.
- Ruled out: an upgrade or setter that replaces the signer: no proxy slot, no SLOAD/SSTORE in the code; the signer is a PUSH20 constant, so the row's old issue (replaceable only by an upgrade) becomes a key fixed in the code.
- Ruled out: the old MEDIUM rating: nothing breaks unless the key's account moves to real code, which makes it a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
