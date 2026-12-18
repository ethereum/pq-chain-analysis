---
id: contract-5afe266a-rotate-signer-before-migrating
format: 2
title: Pool's signed trades fail if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the operations account can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5afe266ab4e43c32bad5459fe8df116dd5541222'
  code: bytecode
  code_url: https://etherscan.io/address/0x5afe266ab4e43c32bad5459fe8df116dd5541222#code
  proxy_of: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  copies: 6
  family: 5c55c4d132d4a9aa2e7c2db6fe20d782
  upgradeable: 'no'
value:
  usd: 17864
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner, from the operations account, before the signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x5afe266ab4e43c32bad5459fe8df116dd5541222'
  slot: '0x3'
  is: '0x000000000000000000000001f18c4daad6db901e84dd6c10c9a76977235cfae0'
  says: the stored signer is 0xf18c4daad6db901e84dd6c10c9a76977235cfae0, flag set to true
  for:
  - what
- id: load-signer
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 6003546001600160a01b0381168252600160a01b900460ff161515
  says: trade paths load the signer record from storage slot 3 (address and enabled flag)
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the pool's recovery routine calls the precompile with all remaining gas (STATICCALL to address 1)
  for:
  - evidence-1
  - what
- id: ecdsa-site
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 6113fb9083906138a6565b6001600160a01b03161461142157
  says: after recovering, the pool requires the recovered address to equal the address it loaded, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector appears nowhere in the pool's code
  for:
  - justification
  - what
- id: no1271b
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector appears nowhere in the pool's code
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xf18c4daad6db901e84dd6c10c9a76977235cfae0'
  is: empty
  says: the stored signer is an account without code at the block
  for:
  - what
- id: rotate-sel
  selector: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  fn: updateSigner(address)
  says: the pool code has an updateSigner(address) function
  for:
  - action
  - evidence-2
  - what
- id: rotate-guard
  bytecode: '0x4832f2e18251a5a73f06c20d3e8c411f7502f22f'
  has: 5b6004546001600160a01b03163314611e7f5760405162461bcd60e51b815260040161080a906152e4565b6001600160a01b038116611e9257600080fd
  says: updateSigner reverts unless the caller equals the address in slot 4, and rejects the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ops
  storage: '0x5afe266ab4e43c32bad5459fe8df116dd5541222'
  slot: '0x4'
  is: '0x0000000000000000000000000bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  says: slot 4, the only caller updateSigner accepts, holds 0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d
  for:
  - action
  - evidence-2
  - what
- id: ops-eoa
  code: '0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  is: empty
  says: the operations account has no code at the block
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
- who: r-5afe266a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-1167 clone of an unverified pool (bytecode read): five trade paths recover the quote signer with
    ECDSA and compare with the signer in slot 3; no ERC-1271 selector; updateSigner is gated on the operations account,
    a plain account; whose left unestablished; candidate INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All ten checks pass: ECDSA recovery vs slot-3 signer, no ERC-1271 selector, signer EOA, updateSigner gated to code-less ops account."
  claims: "e9bd4bb026191defe8fd423adaad39ca5830bf824564f849250be27370660898"
related: []
---

## What happens

This pool checks the ECDSA signature on a quote against one stored signer key before it trades. If that signer's account moves to real code, its signatures stop counting and those trades fail; an EIP-7702 delegation keeps working. The operations account can replace the signer first.

## Evidence

- The pool's [unverified code](https://etherscan.io/address/0x4832f2e18251a5a73f06c20d3e8c411f7502f22f#code) recovers the quote signer with ECDSA and compares it with the stored signer.
- [updateSigner](https://etherscan.io/address/0x4832f2e18251a5a73f06c20d3e8c411f7502f22f#code) accepts only the [operations account](https://etherscan.io/address/0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d), which has no code.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the pool code at 0x4832..f22f (neither is verified; read from bytecode). Storage slot 3 holds the signer (low 20 bytes) and an enabled flag (byte 20): 0xf18c..faE0, true. Five trade paths load slot 3, require the flag, hash the quote with the Ethereum signed-message prefix, recover with the OpenZeppelin-style ECDSA routine (one precompile call at code offset 0x4504) and revert unless the result equals the stored signer. updateSigner(address) (dispatch 0x00b7, body 0x1e55) requires caller == slot 4, requires a nonzero address and rewrites the signer in slot 3. Slot 4 is 0x0bf0..b31d, an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selectors 0x1626ba7e and 0x20c13b0b appear nowhere in the pool's code.
- Ruled out: a second recovery with its own key: the one recovery routine is used by five call sites, each comparing against the address from the slot 3 record loaded at the start of that function.
- Ruled out: a rated issue: no constant gas is given to the precompile (it is called with GAS), so this is not PQ-14.
- Ruled out: the study's data show no call to this address in the 90 days to the block; not re-checked here, so the card does not say the pool is idle.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
