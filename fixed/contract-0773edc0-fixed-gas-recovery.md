---
id: contract-0773edc0-fixed-gas-recovery
format: 2
title: A trading bot's fixed 3,000-gas signature check stops its trades for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas and signer are constants; the bot is no proxy and writes only a lock flag.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  code: decompiled
  code_url: code/0xbef1f5f6e768e3c47dbb847f763672a0f612296567fe21167138068917c89352.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Run the bot from a new contract that gives ecrecover all its gas; this one cannot be fixed.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  has: 6000608060006001610bb8fa6101da57
  says: the code STATICCALLs the ecrecover precompile with a constant 3,000 gas and jumps on success only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  has: 7f000000000000000000000000403c92fa3623a5ffbba3054a4a24a55ceec73b13
  says: the signer 0x403c...3b13 is a constant in the code
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sigfail
  call: '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  data: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x898477d60000000000000000000000000000000000000000000000000000000000000321'
  says: a call without the key's signature reverts with the bot's custom error
  for:
  - what
- id: lock
  storage: '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 0, the only slot the code writes, holds a lock flag
  for:
  - justification
- id: keynonce
  nonce: '0x403c92fa3623a5ffbba3054a4a24a55ceec73b13'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  is: '2591'
  says: the bot holds 0.002591 USDC
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0773edc0438b2ef18fc535b21d0ac77912c308c0'
  is: '0'
  says: the bot holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0773edc0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified MEV bot: the only trade-authorising path recovers a constant key with a fixed 3,000
    gas, with no direct-call bypass, proxy or setter, so every signed trade reverts after EIP-8151. Re-rated MEDIUM
    to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x1cb: STATICCALL(3000, 0x01) then JUMPI to 0x01da on success, else jump to the 0x898477d6 revert; signer 0x403c..3b13 is a PUSH32 constant; no DELEGATECALL, 2 SSTOREs"
  claims: "a04306951bdc951441776e5b89f27008de00e33f4e9851d02d552bf1a250f82a"
related: []
---

## What happens

This bot runs a trade only when the call carries a signature by its fixed key 0x403c...3b13, checked with a 3,000-gas ecrecover. EIP-8151 raises the cost above 3,000, so every signed call reverts and the bot stops for good; it holds 0.002591 USDC and no ETH.

## Evidence

- The [runtime code](https://etherscan.io/address/0x0773edc0438b2ef18fc535b21d0ac77912c308c0#code) calls address 1 with a constant 3,000 gas and compares the result with a constant key.

## Reviewer notes

### Mechanism

Unverified code. When calldata word 0x44 is not 0x60, the fallback hashes the calldata (with the caller), STATICCALLs address 1 with a literal 3,000 gas (bytes 6000608060006001610bb8fa at offset 0x1bf-0x1cc), and on failure jumps to the custom-error revert 0x898477d6; on success it compares the returned address with the constant 0x403c92fa3623a5ffbba3054a4a24a55ceec73b13 pushed at offset 0x06, then checks a deadline and runs the encoded trade. Under EIP-8151 a successful recovery costs at least 3,200 gas, so the STATICCALL runs out of gas and every signed call reverts. The key 0x403c...3b13 has never sent a transaction (nonce 0) and has no code: it signs off chain only. The only SSTOREs write slot 0 (a lock flag, 1 at the block); there is no proxy slot, owner or setter, so neither the gas nor the key can change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no proxy, no owner and no setter; the gas and the signer are PUSH constants, and the only storage writes go to slot 0.
- Ruled out: A direct path for the key holder: the signed branch never compares the caller with the key, and the key 0x403c...3b13 has never sent a transaction.
- Ruled out: Dropping the row: the bot still holds 0.002591 USDC at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
