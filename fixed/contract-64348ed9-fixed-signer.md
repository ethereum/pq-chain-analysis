---
id: contract-64348ed9-fixed-signer
format: 2
title: Signed trading stops on this bot's fixed key 0xb3bd… once it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key moves to real code; it can withdraw first, and five operators trade unsigned
  either way.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  code: bytecode
  code_url: https://etherscan.io/address/0x64348ed96c8b9fc4a254efc2f2f5d54567a47565#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7218
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 4 ETH before moving 0xb3bd6aaa… to real code; its direct withdrawal needs a transaction that
  account originates.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  has: 73b3bd6aaac41efd58adc9a6b3b867a16316d13bc6603c600020
  says: the constant 0xb3bd6aaa… is kept beside the signed hash for comparison
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  has: 600160155a03f15060005114
  says: the precompile's result is compared with that constant
  for:
  - evidence-1
  - what
- id: opgate
  bytecode: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  has: 5b60017344e05b25115fb86f0e9861cea0bf27e50f2338bf321461032557
  says: the unsigned trade paths accept tx.origin among five fixed operator EOAs, no signature
  for:
  - what
- id: wd
  bytecode: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  has: 60008060008060043573b3bd6aaac41efd58adc9a6b3b867a16316d13bc65af15073b3bd6aaac41efd58adc9a6b3b867a16316d13bc632146107b857fe
  says: the withdrawal pays 0xb3bd6aaa… with all gas and requires tx.origin == 0xb3bd6aaa…
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: wdok
  call: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000003782dace9d900000'
  from: '0xb3bd6aaac41efd58adc9a6b3b867a16316d13bc6'
  is: 0x
  says: 0xb3bd6aaa… withdraws 4 ETH in a transaction it originates
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: wdno
  call: '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000003782dace9d900000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: any other origin is refused
  for:
  - evidence-2
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64348ed96c8b9fc4a254efc2f2f5d54567a47565'
  is: '4000000000000000000'
  says: the contract holds 4 ETH
  for:
  - action
  - what
  - whose
- id: key
  nonce: '0xb3bd6aaac41efd58adc9a6b3b867a16316d13bc6'
  min: 1733
  says: the key's account is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-64348ed9-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-era trading bot: two signed order paths recover a key fixed in code; five
    operator accounts trade unsigned, and the ETH exit checks tx.origin, which EIP-8151 does not change: liveness.
    Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objections (no lock from tx.origin under EIP-8151;
    unsigned operator trades) were applied by the author; a second round agreed.'
related: []
---

## What happens

Two order paths accept only ECDSA signatures of the fixed key 0xb3bd6aaa…; two others let five fixed operators trade unsigned via tx.origin. If that key takes real code, its signed orders and withdrawal stop; both need a transaction it originates. Unsigned operator trading keeps working.

## Evidence

- [The bytecode](https://etherscan.io/address/0x64348ed96c8b9fc4a254efc2f2f5d54567a47565#code) compares the recovered signer with the constant 0xb3bd6aaa….
- [The bytecode](https://etherscan.io/address/0x64348ed96c8b9fc4a254efc2f2f5d54567a47565#code)'s 36-byte call pays 0xb3bd6aaa… and requires tx.origin to be that same account.

## Reviewer notes

### Mechanism

Unverified hand-written code with no selector dispatch: the path is chosen by calldata length. The 0xfd- and 0x1a2-byte paths build an eth_signed_message hash, recover it with the precompile (GAS-21) and compare the result with the constant 0xb3bd6aaac41efd58adc9a6b3b867a16316d13bc6 after an expiry check. The 0x161- and 0xbc-byte paths skip the signature and instead require tx.origin to be one of five fixed operator EOAs, then call EtherDelta (0x8d12a197…, held in the code) to trade with value 0. The 4-byte path deposits msg.value into EtherDelta. The 36-byte path calls EtherDelta withdraw(amount), sends amount from the contract's own balance to 0xb3bd6aaa… with all gas, and requires tx.origin to equal 0xb3bd6aaa… too. Whether an account with real code can still be tx.origin is a question of EIP-3607/EIP-8141 (frame transactions keep ORIGIN as the account that sent them), not of EIP-8151; EIP-8151 only changes what ecrecover returns, so what it stops here is the two signed order paths and the key's own withdrawal, both of which the precompile change does not touch directly but which still depend on a transaction the key account originates. No storage write replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant; neither ERC-1271 selector is in the code.
- Ruled out: a lock from EIP-8151 alone: the ETH exit is gated on tx.origin, which ecrecover's new code check does not touch; whether it still equals the key post-migration depends on EIP-3607/EIP-8141, outside this pattern.
- Ruled out: a fixed gas amount to the precompile: the call forwards GAS minus 21.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
