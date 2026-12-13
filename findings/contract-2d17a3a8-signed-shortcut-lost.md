---
id: contract-2d17a3a8-signed-shortcut-lost
format: 2
title: STARTUP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d17a3a81484c0a72c6dc040d022c7918eeeb055#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1297
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  fn: symbol()(string)
  is: STARTUP
  says: the token's symbol is STARTUP
  for:
  - what
- id: supply
  call: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 5b160361047a5761047892610dcd56
  says: permit compares the recovered address with the owner, reverts on a mismatch, and otherwise jumps to the
    internal approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x815e1d64'
  says: a permit whose signature recovers another address than the owner reverts with InvalidSigner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  bytecode: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  has: 9033610dcd56
  says: approve passes the caller to the same internal approve that permit uses
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x2d17a3a81484c0a72c6dc040d022c7918eeeb055'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any caller can approve a spender directly, with no signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d17a3a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STARTUP token: permit ECDSA only (bytecode), direct approve remains; PQ-19 INFORMATIONAL candidate.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via precompile 1 and reverts unless the holder, with no 1271 selector; approve sets the caller's allowance directly. Candidate on bytecode evidence; PQ-19 INFORMATIONAL fits."
  claims: "6eaa62667084f59a7382c9ab8e09662d46fb55c3518e72feea0834ee7919e761"
related: []
---

## What happens

The STARTUP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2d17a3a81484c0a72c6dc040d022c7918eeeb055#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2d17a3a81484c0a72c6dc040d022c7918eeeb055#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its disassembly. permit (selector 0xd505accf, entry at 0x370) checks the deadline (error 0x1a15a3cc), increments the owner's nonce (slot 2 mapping), hashes the EIP-2612 Permit typehash with the domain separator, and calls the recovery helper at 0x158f, which rejects high s values and calls precompile 0x01 with all remaining gas (PUSH1 1, GAS, STATICCALL). At 0x469 the masked result is subtracted from the owner argument; a non-zero difference reverts with InvalidSigner (0x815e1d64), otherwise it jumps to the internal approve at 0xdcd, which writes the allowance mapping (slot 0x0d) and emits Approval. approve (0x095ea7b3, entry 0xa45) loads the amount, pushes CALLER and jumps to the same internal approve at 0xdcd. Under EIP-8151 the recovery returns nothing for an account with real code, so its permit reverts; a delegated account still recovers. The code has one STATICCALL (the recovery), no EXTCODESIZE and no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and the disassembly has no EXTCODESIZE.
- Ruled out: another signed function: the code has a single STATICCALL, inside the recovery helper, and only permit jumps to that helper.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL is preceded by GAS, so it forwards all gas.
- Ruled out: an unused address: totalSupply() is 1e27 base units and the dossier records 1,297 transactions calling it in the 90 days to the block.
- Ruled out: a proxy or upgrade path: the scaffold reads it as not upgradeable, and the code has no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
