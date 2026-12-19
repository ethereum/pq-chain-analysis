---
id: contract-471d60cf-signed-shortcut-lost
format: 2
title: Signed swap routes stop working for signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; that signer can still send the route
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  code: decompiled
  code_url: code/0x9d8b6e89d2cf234200ae2d4738d2de2dc67d43a8649cf8aa889e86e5abf8dd96.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x03ef82c954fa01a1f233120ff90411166a36fbf6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3450
impact: liveness
action: Tell users who sign routes to send them with execute from their own account once it takes real code.
evidence_level: bytecode
checks:
- id: selsigned
  selector: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  fn: executeSigned(bytes,bytes[],bytes32,bytes32,bool,bytes32,bytes,uint256)
  says: the router has the signed entry point executeSigned
  for:
  - evidence-1
  - what
- id: selexec
  selector: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  fn: execute(bytes,bytes[],uint256)
  says: the router has the direct entry point execute
  for:
  - action
  - evidence-2
  - what
- id: ecrec
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 60015afa15611648575f516001600160a01b0381161561532a57
  says: the code calls precompile 1 with all gas and takes a zero address as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271shift
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 60e435804211610ad057
  says: executeSigned reverts when the block time is past its deadline argument
  for:
  - evidence-3
- id: nonce
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 5b6001600160a01b038116805f52600560205260405f2060a4355f5260205260ff60405f205416610a0b57
  says: executeSigned reverts when noncesUsed[signer][nonce] (slot 5) is already set
  for:
  - evidence-3
- id: ctx
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 7fd317c76a4357223a1868125ee857a1f31cabfcec288f6cdd0ea8c52b6a71ee315d7fa42de8dec63499ed8713dc6815ea14006a1f8e80e1664c66e3beb461bb65b0da5d6064357f17350132762f24cc4b86e10621ea1e0b5c33483a51cca86a1b11e7ed029b6eb65d33
  says: executeSigned stores the signer, intent and data in the transient slots signedRouteContext returns
  for:
  - what
- id: lockersigned
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 5c16610966576108d793337f0e87e1788ebd9ed6a7e63c70a374cd3283e41cad601d21fbe27863899ed4a7085d
  says: executeSigned sets the caller, not the signer, as the account the route runs for
  for:
  - evidence-2
  - what
- id: lockerexec
  bytecode: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  has: 6044354211610ad057333014610bd5576001600160a01b037f0e87e1788ebd9ed6a7e63c70a374cd3283e41cad601d21fbe27863899ed4a7085c1661096657610bb093337f0e87e1788ebd9ed6a7e63c70a374cd3283e41cad601d21fbe27863899ed4a7085d
  says: execute checks its deadline and sets the caller as the account the route runs for, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live
  call: '0x471d60cf13b79aeee1d1af377925541b0ef46165'
  data: '0x44684dc3000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004186d08b55837abcd0ac519e1753107b8bb59a0299f8bea5793ac6737c9e5c30ad6f47b466c9a2adcbf509a976fe004e655e11e8713b400f5938857ba688195e371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'an empty route signed by a fresh key with an unused nonce runs at the block: the signed path is open'
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-471d60cf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Signed swap routes stop working for signers
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Selectors 0x44684dc3/0x3593564c match, ecrecover with no 1271 selector, caller set as locker in both paths, and the live call (deadline 2100, nonce 0x8151) returned 0x: signed path open."
  claims: "ee764809e9b1f205699ad0f4bfa03675b2b58013d47c7eeb387126cbecac4841"
related: []
---

## What happens

This router runs swap routes for whoever sends them; a signed route, open at the block, also records its ECDSA signer for the contracts it calls. A signer whose account takes real code can no longer sign one; it can still send the route itself, and an EIP-7702 delegation keeps working.

## Evidence

- [executeSigned](https://etherscan.io/address/0x471d60cf13b79aeee1d1af377925541b0ef46165#code) recovers the signer with ecrecover and never asks an account with code through ERC-1271.
- [execute](https://etherscan.io/address/0x471d60cf13b79aeee1d1af377925541b0ef46165#code) runs the same commands for its sender with no signature.
- A [signed route](https://etherscan.io/address/0x471d60cf13b79aeee1d1af377925541b0ef46165#code) from a fresh key with an unused nonce runs at the block.

## Reviewer notes

### Mechanism

Unverified code, read from its runtime bytecode. The dispatcher sends executeSigned to 0x05fc. It rejects a passed deadline, hashes an EIP-712 ExecuteSigned struct (commands, inputs, intent, data, sender or zero, nonce, deadline) and recovers the signer with OpenZeppelin-style tryRecover: a staticcall to precompile 1 with all gas; a zero result reverts. Unless the nonce is the all-ones value it marks noncesUsed[signer][nonce] (slot 5) and reverts on reuse. It then stores signer, intent and data in transient slots that signedRouteContext() returns, sets the caller (not the signer) as the transient locker read by msgSender(), and runs the same command engine (0x1283) as execute. execute(bytes,bytes[],uint256) and execute(bytes,bytes[]) set the caller as locker and run that engine with no signature. So the router acts for the sender in both paths; the signature only adds the signer record and consumes its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: neither 1626ba7e nor its shifted form 0b135d3f nor the legacy 20c13b0b is in the code.
- Ruled out: A fixed gas amount: the precompile call forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: A stored signer key: the recovered address is compared with nothing; it keys the nonce map and is published in the transient context.
- Ruled out: A pause, phase or cap on the signed path: its only storage read is the per-signer nonce map; the deadline is an argument and the lock is transient. The owner check found in the code guards setV3Factory, which edits the V3 factory list.
- Ruled out: Not in use: the address is a standalone router, not an implementation behind a proxy; the dossier lists no proxy or copy.

### Questions

- Which contracts read signedRouteContext() from this router during a route, and what they grant the signer: the dossier lists no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
