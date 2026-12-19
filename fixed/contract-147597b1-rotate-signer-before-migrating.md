---
id: contract-147597b1-rotate-signer-before-migrating
format: 2
title: Presale signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x147597b1662fbea8f5a4ccea8c538410c26b91cb#code
  proxy_of: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe4fc651f392deccf158a168525c6a92486c3e847'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with the owner's config function before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds an Ethereum signed message digest
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  has: 51602081039080840390855afa
  says: a STATICCALL forwarding all gas, the recovery call
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  slot: '0x6b'
  is: '0x1e559f18eed33c240c5a8f90d0d03faf5b2a92bb'
  says: the signer kept in the settings at the block
  for:
  - justification
  - what
- id: setter-store
  bytecode: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  has: 0151606b8054909316911617
  says: the settings function writes the signer slot 0x6b
  for:
  - action
  - evidence-1
  - what
- id: setter-ok
  call: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  data: '0xc5cf8c110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0xd4b2b24185d6342f1b53687a684121218e800000'
  is: 0x
  says: the owner can call the settings function
  for:
  - action
  - justification
  - what
- id: setter-deny
  call: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  data: '0xc5cf8c110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - evidence-1
  - what
- id: owner
  call: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  fn: owner()(address)
  is: '0xd4b2b24185d6342f1b53687a684121218e800000'
  says: the owner at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-147597b1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Presale (unverified implementation): buy compares the recovered address with a signer kept in storage
    (slot 0x6b), which its owner can replace, so it is not fixed. Moved from fixed-signer to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17. Holds 0 ETH, no calls in 90 days, settings open until 2030. Stays a candidate (bytecode
    only, with its question). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show the signed-message prefix and ecrecover call in the implementation, the signer in slot 0x6b, and an owner-only setter that rewrites it."
  claims: "64d52267aa3bc01c92df449f784e50fc0906f8b6764b12d09d78d76af02bf71a"
related: []
---

## What happens

This presale accepts a purchase only with a signed message checked with ECDSA against a signer kept in its settings. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [code](https://etherscan.io/address/0xc27d4d350be3dfb83b13dee076ba158442aaeb71#code) recovers a signed message with the precompile and keeps the signer in its settings, which an owner-only function rewrites.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy. buy(bytes) (0x4559b892) builds an 'Ethereum Signed Message:\n32' digest and recovers it with a STATICCALL to the precompile forwarding all gas (bytecode ...855afa). The settings struct (queryConfig, slots 0x65-0x6b) holds the signer in slot 0x6b, read at the block as 0x1e559f18eed33c240c5a8f90d0d03faf5b2a92bb (an EOA). Selector 0xc5cf8c11 takes the full settings tuple, passes the Ownable check (Ownable revert for others) and writes slots 0x65-0x6b, including 0x6b, so the owner 0xd4b2b24185d6342f1b53687a684121218e800000 can replace the signer. That buy compares the recovered address with slot 0x6b is read from bytecode, not from source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a constant gas amount for the recovery: the STATICCALL forwards GAS (bytecode 855afa).
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the implementation.
- Ruled out: an owner unable to act: owner() is an EOA with nonce 10.

### Questions

- The comparison of the recovered address with slot 0x6b in buy is read from unverified bytecode; a reader with a decompiler should confirm it.
- Is the sale still used? No call in the 90 days to the block, the ETH balance is 0, and the sale window in the settings runs to 2030.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
