---
id: contract-b71a483c-signed-shortcut-lost
format: 2
title: Pisa token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb71a483c9bcebd07cd61db383bc75523c4631f34'
  code: bytecode
  code_url: https://etherscan.io/address/0xb71a483c9bcebd07cd61db383bc75523c4631f34#code
  proxy_of: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  copies: 268
  family: e942b374810f7f314eb08790502ccf5e
  upgradeable: 'yes'
  admin: '0x223be12a735de582e2001307be250cbda57b361a'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: give approvals with a direct approve call, not a signed permit, once the account takes real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0xb71a483c9bcebd07cd61db383bc75523c4631f34'
  fn: name()(string)
  is: Pisa
  says: the token at this address is named Pisa
  for:
  - what
- id: permit-sel
  selector: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the standard ERC-20 Permit typehash
  for:
  - what
- id: permit-ecrecover
  bytecode: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  has: 6000600182868686604051600081526020016040526040516122f09493929190614c96565b6020604051602081039080840390855afa
  says: the permit path calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  bytecode: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  has: 506001600160a01b038116158015906123485750886001600160a01b0316816001600160a01b0316145b612364
  says: the recovered address must be non-zero and equal to the owner argument, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  has: 5b6001600160a01b03891660009081526003602052604090208054600101905561238e898989612b0656
  says: after the match permit increments the owner's nonce and calls the internal approve at 0x2b06
  for:
  - action
- id: approve-direct
  bytecode: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  has: 5b60006107ba338484612b0656
  says: approve calls the same internal approve at 0x2b06 with the caller as owner, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x4f6326bb7b20a629363bb46eceeaac703c4091ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so it never asks an account that way
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b71a483c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pisa (PSA) token behind a proxy (unverified implementation): permit accepts only an ECDSA signature
    recovering to the holder, no ERC-1271 or code-size branch; approve reaches the same internal approve directly:
    migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly at the block: permit (0xd505accf\u21920x2218) staticcalls ecrecover with GAS and requires recovered==owner (0x2320-0x234c); approve (0x349\u21920x7ad) calls the same 0x2b06 with CALLER"
  claims: "a802e9dcc2e156f31887197eedd62d64210b2c609182def9d5460e41a4f50d05"
related: []
---

## What happens

The Pisa (PSA) token lets a holder approve a spender with an ECDSA-signed permit, which it accepts only when the recovered address is the holder. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- The [token's code](https://etherscan.io/address/0xb71a483c9bcebd07cd61db383bc75523c4631f34#code) recovers the permit signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0x4f6326bb7b20a629363bb46eceeaac703c4091ad. permit (selector 0xd505accf) jumps to 0x2218, which hashes the standard Permit typehash (0x6e71edae…) with the holder's nonce, builds the EIP-712 digest, and calls the ecrecover precompile (0x22cc-0x2301, target 1, all gas forwarded). At 0x231f-0x234c it requires the recovered address to be non-zero and equal to the owner argument, else reverts. It then increments nonces[owner] (mapping slot 3) and calls the internal approve at 0x2b06 with (owner, spender, value). approve (0x095ea7b3) runs 0x07ad, which calls the same internal approve with CALLER as owner, so a holder can do the same without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 268 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector isValidSignature(bytes32,bytes) is absent from the implementation, and the permit path has no code-size branch (0x22cc-0x2364).
- Ruled out: a fixed gas amount to the precompile: the ecrecover call forwards GAS (0x2300), so no gas finding.
- Ruled out: other signed paths: the implementation has one call of the precompile's shape (0x2301); its two delegate-calls (0x0905, 0x31de) take a target from arguments and were not followed.
- Ruled out: the 267 other addresses with the same code are separate rows; the state and holdings here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
