---
id: liquidityholder-c1251023-rotate-signer-before-migrating
format: 2
title: 'LiquidityHolder: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  name: LiquidityHolder
  code: verified
  code_url: https://etherscan.io/address/0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13409
  basis: held
activity:
  txs_90d: 121
impact: liveness
action: Rotate the verifier before moving to real code, or use unsigned buybacks after each ten-minute priority window.
evidence_level: source
checks:
- id: recover
  source: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  file: contracts/LiquidityHolder.sol
  line: 127
  has: address signer = EIP712Verifier.recover(checkHash, sign.v, sign.r, sign.s, _domainSeparatorV4());
  says: _verifyParams recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  file: contracts/LiquidityHolder.sol
  line: 128
  has: require(signer == verifier, "Signature verify error");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  file: contracts/LiquidityHolder.sol
  line: 114
  has: function updateVerifier
  says: updateVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  fn: verifier()(address)
  is: '0x1d1b2189e7d71d4ab81962b71cfe393231024295'
  says: The signer it keeps in storage is 0x1d1b2189e7d71d4ab81962b71cfe393231024295 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1d1b2189e7d71d4ab81962b71cfe393231024295'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: priority-window
  source: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  file: contracts/LiquidityHolder.sol
  lines: [73, 104]
  has: 'if (block.timestamp < executionTime + 600)'
  says: Only the first ten minutes after a buyback becomes due require a signature; later calls skip it.
  for: [what, evidence-1, action, notes]
- id: future-buyback
  call: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  fn: getAsset(address)(uint256,uint256,uint256)
  args: ['0x3c87e07a1b6c1eb21d855af83ad7e638d387fc50']
  is: [706862900000000000, 240333386000000000, 1795003415]
  says: This funded token's next buyback is after the pinned timestamp.
  for: [what, evidence-1, notes]
- id: elapsed-buyback
  call: '0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c'
  fn: getAsset(address)(uint256,uint256,uint256)
  args: ['0xb2dc9eac47ff88fcbf98fbd1a6a1870dd243a611']
  is: [1183324000000000000, 47332960000000000, 1793633291]
  says: This funded token's signature-priority window has elapsed.
  for: [notes]
- id: recurring-window
  source: '0x3c87e07a1b6c1eb21d855af83ad7e638d387fc50'
  file: contracts/JingleToken.sol
  lines: [50, 52]
  has: 'nextBuybackTime = isFinish ? type(uint256).max : block.timestamp + buybackInterval;'
  says: A completed nonfinal buyback schedules another window.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LiquidityHolder.sol:83-87 and 124-128 enforce the trusted signature in priority windows; lines 114-116 permit rotation, and prepared reads show a funded future window and a code-free verifier."
  claims: "9e3f0e15c2527c8149bc46e8dc33c0b81e6dadc3af498f0eca65142b3221994d"
related: []
---

## What happens

LiquidityHolder requires a signature only for a buyback's first ten minutes; later calls skip it. A funded buyback is not due yet. If the verifier moves to real code, EIP-8151 blocks its signed priority calls; EIP-7702 delegation still works. The verifier can rotate its key first.

## Evidence

- [buyback](https://etherscan.io/address/0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c#code) checks signatures only in its ten-minute priority window. A funded token's next window has not started.
- [updateVerifier](https://etherscan.io/address/0xc1251023f4a5863503d68e0dbdf9c65ff1cbf05c#code) changes the signer.
- The signer at the block is [0x1d1b…4295](https://etherscan.io/address/0x1d1b2189e7d71d4ab81962b71cfe393231024295), an account without code.

## Reviewer notes

### Mechanism

_verifyParams (contracts/LiquidityHolder.sol, line 124) recovers a signer on line 127 and tests it on line 128 against the signer it keeps in storage (verifier() returns 0x1d1b2189e7d71d4ab81962b71cfe393231024295). Neither isValidSignature selector is in the code, so that account is never asked. updateVerifier (contracts/LiquidityHolder.sol, line 114) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- buyback requires an internal asset balance and a positive minimum output, then waits for that token's nextBuybackTime. Signature validation runs only until that time plus600; later calls use the same swap and burn path without a signature. Token0x3c87e07a1b6c1eb21d855af83ad7e638d387fc50 has balance240333386000000000 and next time1795003415, after pinned timestamp1794969479. Token0xb2dc9eac47ff88fcbf98fbd1a6a1870dd243a611 has balance47332960000000000 and next time1793633291, whose priority window has elapsed.
- A nonfinal buyback resets the token's next time to the current timestamp plus its interval. These are recurring windows, not permanent closure. Future execution still needs the configured token and router to complete their transfers and swap; neither funding nor the passage of time bypasses those dependencies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review narrows the notice to recurring signature-priority windows and records the unsigned alternative.
