---
id: contract-02e11e87-signer-upgrade-only
format: 2
title: RFQ quote signer is fixed in code and fails once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the quote and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e11e879396f3eef3827a72392372210e4d2eab'
  code: bytecode
  code_url: https://etherscan.io/address/0x02e11e879396f3eef3827a72392372210e4d2eab#code
  proxy_of: '0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29a3230f2d3584621fc7582d43d6a3c5665bc621'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the implementation to a new quote signer before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: cmp
  bytecode: '0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  has: 73651ed4cc2557d2956f1e98e2dbe57c755403ce260361128657
  says: the recovered address is compared with a constant signer and a mismatch jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  has: 5b60405162461bcd60e51b815260206004820152600760248201526662616420736967
  says: the mismatch target reverts with "bad sig"
  for:
  - evidence-1
  - what
- id: getter
  call: '0x02e11e879396f3eef3827a72392372210e4d2eab'
  data: '0x1d4e8900'
  is: '0x000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the contract reports the constant signer
  for:
  - what
- id: no1271
  selector: '0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check
  for:
  - what
- id: signer
  code: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: signernonce
  nonce: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  min: 902
  says: the signer key is live
  for:
  - notes
- id: upgrade
  storage: '0x02e11e879396f3eef3827a72392372210e4d2eab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000e41a2af19cf196d49f1399b19b81dba1d5c6c55'
  says: the proxy runs this implementation
  for:
  - justification
- id: admin
  storage: '0x02e11e879396f3eef3827a72392372210e4d2eab'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000029a3230f2d3584621fc7582d43d6a3c5665bc621'
  says: the proxy admin can upgrade it
  for:
  - action
- id: adminowner
  call: '0x29a3230f2d3584621fc7582d43d6a3c5665bc621'
  fn: owner()(address)
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the proxy admin is owned by the signer key
  for:
  - action
- id: "who-sends"
  call: "0x02e11e879396f3eef3827a72392372210e4d2eab"
  data: "0x4142fbda000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "caller!=taker"
  says: "a quote is filled only by the taker it names: takers bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-02e11e87, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RFQ proxy (implementation 0x0e41a2af, unverified): quotes count only when ecrecover returns the
    signer fixed in the implementation (0x651ed4cc, plain, nonce 902), no ERC-1271 path; that same account owns
    the proxy admin, so an upgrade can replace it. Moved from fixed-signer to signer-upgrade-only, INFORMATIONAL
    PQ-17. Holds 0 ETH. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover result to constant 0x651ed4cc (no 1271, getter matches), reverts \"bad sig\"; signer is a live EOA; EIP-1967 admin can upgrade."
  claims: "e3ae6e1f6dd01b0d02d4c4dd25a54aecc05b4a7e1084622faa12b6ef6ac793d0"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl pushes constant signer 0x651ed4cc and reverts bad sig (bytecode); proxy admin owned by that key has upgradeAndCall; pair on, no WETH; signer EOA no code; takers lose, unfixed third-party"
  claims: "76fcf7b3496e5854a1b35827b60bcec5e01f1d64423dc3186a02c62713334207"
related: []
---

## What happens

This RFQ contract accepts a quote only if its ECDSA signature recovers to one signer address written into its code. If that signer's account takes real code, quotes fail. Takers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0e41a2af19cf196d49f1399b19b81dba1d5c6c55#code) compares the recovered address with a constant signer and reverts with "bad sig" otherwise.

## Reviewer notes

### Mechanism

Unverified implementation 0x0e41a2af (label in code: Sandwich RFQ) behind an EIP-1967 proxy. A helper at 0x1db7 does STATICCALL to precompile 0x01 with all gas (PUSH1 1, GAS, STATICCALL at 0x1e05-0x1e07). At 0xfea the recovered address is subtracted from the constant 0x651ed4cc2557d2956f1e98e2dbe57c755403ce26; a nonzero result jumps to 0x1286, which reverts with Error("bad sig"). Selector 0x1d4e8900 returns the same constant. The constant has no setter; only an implementation upgrade through the proxy admin 0x29a3230f (a contract whose owner() is the signer key itself) replaces it. Amended text: takers need the key's signature and lose the quote when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS.
- Ruled out: an unset or contract key: the signer has no code and nonce 902 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
