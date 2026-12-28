---
id: contract-eb2a4764-rotate-signer-before-migrating
format: 2
title: Payment operators must register a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operator's account takes real code; the operator can register a new address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a#code
  copies: 2
  family: 3117634950abfc015fe006e450426b88
  upgradeable: 'no'
  admin: '0xe2e6e1f1ef4487c874709ee3402ccbd35aeb0b3a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Register a new operator address and sign intents with it before moving an operator's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  has: 805260015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  has: 8baa579f
  says: the code holds the InvalidSignature() error raised on a wrong signer
  for:
  - what
- id: notreg
  bytecode: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  has: 25ec6c1f
  says: the code holds the OperatorNotRegistered() error
  for:
  - what
- id: no1271
  selector: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: reg
  selector: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  fn: registerOperator()
  says: any address can register itself as an operator
  for:
  - action
  - evidence-1
  - justification
- id: opreg
  storage: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  slot: '0xafe8eba1927e4985f22f87ad56499d31c5c8f0476bb5193ab382e105dfdbd29a'
  is: '0x000000000000000000000000d0a2385f1539386caad76224b9ee07f780293289'
  says: operator 0xd0a2385f… is registered
  for:
  - action
  - evidence-2
  - what
- id: tx
  tx: '0x5e71083f89a25d644db199587c65b811a1164a402fd88d7e53677fd8928d4ed1'
  to: '0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a'
  ok: true
  says: a signed transfer to this contract succeeded on 2026-10-12
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb2a4764-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The transfer functions (e.g. selector 0x04e0fc36) hash the intent, recover the signer with a
    staticcall to precompile 1 that forwards all gas, and revert with InvalidSignature() (0x8baa579f) on mismatch
    and OperatorNotRegistered() (0x25ec6c1f) when the operator has no registration. registerOperator (0x2acde098)
    and registerOperatorWithFeeDestination record msg.sender as operator in the mapping at slot 3; unregisterOperator
    removes it. The operator seen in the latest traced transaction, 0xd0a2385f1539386caad76224b9ee07f780293289,
    is registered and has no code at the block. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence,
    as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks, the registered operator slot and the successful tx all pass; the operator 0xd0a2385f is named in the tx calldata and has no code at the block, so the INFORMATIONAL PQ-17 notice fits (registerOperator lets the key be replaced, no 1271)."
  claims: "111db664e4bbfaf9c3f2559053549f164f3c2c520d136581913b0e62870c3dbd"
related: []
---

## What happens

This payment contract executes a payer's transfer intent only with an ECDSA signature from the operator the intent names, and the operator must have registered itself. If that operator's account takes real code, its signatures stop counting and its intents fail; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xeb2a4764dec1c8d38007aefceb96bd2c1f1b241a#code) recovers the signer with ecrecover, has no ERC-1271 call, and lets any address register itself as operator.
- [A transfer on 2026-10-12](https://etherscan.io/tx/0x5e71083f89a25d644db199587c65b811a1164a402fd88d7e53677fd8928d4ed1) recovered the registered operator.

## Reviewer notes

### Mechanism

The transfer functions (e.g. selector 0x04e0fc36) hash the intent, recover the signer with a staticcall to precompile 1 that forwards all gas, and revert with InvalidSignature() (0x8baa579f) on mismatch and OperatorNotRegistered() (0x25ec6c1f) when the operator has no registration. registerOperator (0x2acde098) and registerOperatorWithFeeDestination record msg.sender as operator in the mapping at slot 3; unregisterOperator removes it. The operator seen in the latest traced transaction, 0xd0a2385f1539386caad76224b9ee07f780293289, is registered and has no code at the block. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: fixed gas: the recovery is PUSH1 1, GAS, STATICCALL, so it gets all gas.
- Ruled out: unused code: runs.tsv shows no proxy, delegate or EIP-7702 account runs this code; this address is called directly and was called on 2026-10-12.
- Ruled out: paused: paused() is false at the block.

### Questions

- The code is unverified here: the comparison of the recovered address with the intent's operator is read from the decompiled code and the error selectors, not from source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: registerOperator is deliberately permissionless (any address may become an operator), but a payment intent still names a specific operator and only that operator's own signature satisfies it; registering a key does not let a stranger act on another operator's intents. Holds.
