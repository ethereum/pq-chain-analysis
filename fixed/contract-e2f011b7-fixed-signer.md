---
id: contract-e2f011b7-fixed-signer
format: 2
title: Bot's signed call path stops once its fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's own account moves to real code; the key is a constant in the code with no
  setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2f011b751bc2421ce0618bff526ad3de582ce7d'
  code: decompiled
  code_url: code/0xe598baf8a1a109145f284f80a971278d01eae8965ff48885901a117dd834f05e.sol
  copies: 1
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new contract with a new key before account 0x14400c74 takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: caller-const
  bytecode: '0xe2f011b751bc2421ce0618bff526ad3de582ce7d'
  has: 730febccc5473b307f159b8901a3d633629fe54b9d33146100a0575f80fd
  says: the signed branch requires the caller 0x0febccc5
  for:
  - evidence-1
  - what
  - whose
- id: key-const
  bytecode: '0xe2f011b751bc2421ce0618bff526ad3de582ce7d'
  has: 7314400c746c6137268317f8017bf7560756e9c961
  says: the code holds the key 0x14400c74 as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key-eoa
  code: '0x14400c746c6137268317f8017bf7560756e9c961'
  is: empty
  says: the key's account has no code
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2f011b751bc2421ce0618bff526ad3de582ce7d'
  is: '34220770661255'
  says: the contract holds about 0.000034 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2f011b7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bot''s signed call path stops once its fixed key takes real code. When account 0x0febccc5 calls
    it, the contract recovers an ECDSA signature and requires the fixed key 0x14400c74 before making its calls.
    The key is a plain account today; once it takes real code, that path stops for good. It was last used in 2025
    and holds dust. Deploy a new contract with a new key before account 0x14400c74 takes real code; an EIP-7702
    delegation keeps INFORMATIONAL PQ-17 (candidate), re-rated from the old MEDIUM entry. Refuter agreed.'
related: []
---

## What happens

When account 0x0febccc5 calls it, the contract recovers an ECDSA signature and requires the fixed key 0x14400c74 before making its calls. The key is a plain account today; once it takes real code, that path stops for good. It was last used in 2025 and holds dust.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe2f011b751bc2421ce0618bff526ad3de582ce7d#code) checks the caller 0x0febccc5, then recovers and compares with the constant key 0x14400c74.

## Reviewer notes

### Mechanism

Unverified bot. The dispatcher branches on tx.origin 0xf61df1c4 (a transferFrom callback path, no signature) and else requires CALLER == 0x0febccc5 (an EOA, nonce 115). That branch recovers a signature with ecrecover over a 0x30-byte hash and requires the result to equal the PUSH20 constant 0x14400c74 (nonce 0, no code), then calls arg2 (and arg3) with selector 0x33af8c12. The constant has no storage-backed replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant.
- Ruled out: a direct path for the key: the branch requires the caller 0x0febccc5, and the key account has nonce 0.
- Ruled out: locked funds: the contract holds 0.000034 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
