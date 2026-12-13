---
id: contract-d00e17bf-sender-gas-limits
format: 2
title: Relayed transfers sent with a tight gas limit fail once recovery costs more
status: candidate
severity: LOW
justification: A real relayed call breaks with nobody migrating; whoever sends it can set a higher gas limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  code: decompiled
  code_url: code/0xc38244b6f11d52f668099ca2c6cf707d0dd3a6a5a638a1c62417c55be2df54ad.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3546
impact: liveness
action: Re-estimate the gas limit of relayed calls under EIP-8151 instead of sending them with a small margin.
evidence_level: executed
checks:
- id: tx
  tx: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  to: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  ok: true
  says: the relayed transfer calls this contract and succeeds on chain
  for:
  - evidence-1
  - what
  - whose
- id: today
  replay: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  run: today
  ok: true
  says: replayed under today's rules, the transaction succeeds
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  replay: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with its own gas limit, the transaction reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  has: 6020600160805f60015afa
  says: the call to the ecrecover precompile passes all remaining gas (GAS before STATICCALL to address 1)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allow
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1134fd2d6b9fe0f267c4ca8b9a6b02301d68496c'
  - '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  is: '115792089237316195423570985008687907853269984665640564039457584007912633139935'
  at: 26368583
  says: the signer had given this contract an unlimited USDC allowance before the transfer
  for:
  - what
  - whose
- id: nocode
  code: '0x1134fd2d6b9fe0f267c4ca8b9a6b02301d68496c'
  is: empty
  at: 26368584
  says: the signer of the replayed transaction has no code, so only the price change makes it fail
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d00e17bf-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0xd00e17bf is a relayer of signed USDC transfers (unverified, judged from bytecode): relayed tx 0x603246d3
    was sent with 96,471 gas, used 89,991 today and reverts under EIP-8151 at 96,259; the signer has no code and
    both recoveries get all remaining gas, so the sender''s limit, not a fixed budget, fails. PQ-18, LOW kept, candidate:
    no more-gas replay is recorded. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: eip8151 replay of tx 0x603246d3 reverts at the sender's 96,471 gas limit while it succeeds today; rec shows GAS forwarded to ecrecover and nocode shows the signer has no code"
  claims: "3f21b3ba2e18282bae3a0ce8c025ac947101669d0301c516684922a73b30ea37"
related: []
---

## What happens

This contract runs a call a user signed and moves that user's tokens with an allowance the user gave it. A real relayed USDC transfer succeeds today and reverts under EIP-8151 with the gas limit its sender chose, because the signature check costs more.

## Evidence

- [A relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today; replayed under EIP-8151 with the same gas limit, it reverts.
- [The signature check](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) gives the recovery all remaining gas, so the higher price comes out of the sender's limit.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x2f917b1c takes a struct (signer, relayer, calls, hash, deadline), one 65-byte signature and extra data. The signature check is a SignatureCheckerLib-style routine: staticcall(gas(), 1, 0, 0x80, 1, 0x20) to the ecrecover precompile at 0x265c-0x2664, followed by an ERC-1271 isValidSignature fallback at 0x267e. The inner call 0xb9b8bc50(to, token, amount) moves the token with transferFrom (selector present at 0x2281) using the signer's allowance; the signer 0x1134fd2d... had an unlimited USDC allowance to this contract before the transaction. The transaction 0x603246d3... had a 96,471 gas limit and used 89,991; under EIP-8151 the replay reverts at 96,259 gas used, and also reverts with the signer delegated, while the signer is a plain account with no code. No gas amount is fixed in the code, so the limit chosen by the sender (0x174ff657..., also named as relayer in the signed struct) is what fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call uses GAS (all remaining gas), bytecode 0x6020600160805f60015afa.
- Ruled out: the signer moving to code: the signer 0x1134fd2d... has no code at the transaction's block, and the replay with the signer only delegated fails the same way, so the failure comes from the price change.
- Ruled out: a second recovery in another contract: USDC moves by transferFrom on an unlimited allowance, not by a USDC permit or authorization.
- Ruled out: the contract holds no value (0 USD at the block); it is not upgradeable per the scaffold's read.

### Questions

- No replay of this transaction with more gas is recorded; that a higher gas limit fixes it rests on the code passing all remaining gas to the recovery. A run eip8151_more_gas of 0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6 would confirm it and give the extra gas used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
