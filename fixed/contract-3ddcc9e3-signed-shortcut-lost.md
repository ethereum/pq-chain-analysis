---
id: contract-3ddcc9e3-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code cannot sign permits
status: candidate
severity: INFORMATIONAL
justification: The implementation has permit, recovers a signer with ecrecover and has no ERC-1271 selector; it
  also has approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a'
  code: bytecode
  code_url: https://etherscan.io/address/0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a#code
  proxy_of: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc88d7dc6ab6ef7ae9823fd67e159aca4c24fb9aa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve rather than a permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: proxyimpl
  storage: '0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000034435982464ab44d195779d3cf46c7fe9e36697c'
  says: the EIP-1967 implementation slot names 0x34435982464ab44d195779d3cf46c7fe9e36697c
  for:
  - evidence-1
  - what
- id: permit
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation holds the EIP-2612 Permit typehash
  for:
  - what
- id: approve
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function selector
  for:
  - justification
  - what
- id: name
  call: '0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a'
  fn: name()(string)
  is: REAT
  says: the proxy answers name() with REAT
  for:
  - what
- id: supply
  call: '0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: the proxy answers totalSupply()
  for:
  - what
- id: balanceof
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: balanceOf(address)
  says: the implementation has balanceOf
  for:
  - what
- id: transfer
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: transfer(address,uint256)
  says: the implementation has transfer
  for:
  - what
- id: ecr
  bytecode: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  has: 600060018888888860405160008152602001604052604051611f2b9493929190613326565b6020604051602081039080840390855afa
  says: the implementation code makes a STATICCALL to address 0x01, the ecrecover precompile, with a hash, v, r
    and s
  for:
  - justification
  - what
- id: nopause
  selector: '0x34435982464ab44d195779d3cf46c7fe9e36697c'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
  for:
  - what
- id: approvelive
  call: '0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x00000000000000000000000000000000000abcde'
  is: 'true'
  says: a direct approve call from an arbitrary address succeeds at the block
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3ddcc9e3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: unverified code (a candidate at bytecode level): a permit
    function, a staticcall to the ecrecover precompile and no ERC-1271 selector in the code; a direct approve works
    at the block.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok: EIP-1967 implementation has permit (0xd505accf), Permit typehash, ecrecover STATICCALL, no isValidSignature, no paused(), and direct approve succeeds at the block."
  claims: "f4d2a619b674a0401ed72ceb20648ee262acd7142104844ee62cf68f7b728fa3"
related: []
---

## What happens

This proxy runs a token implementation with balanceOf, transfer, approve and an EIP-2612 permit. The implementation calls the ecrecover precompile and has no ERC-1271 selector, so a permit signed by an account with real code is not accepted. It has no paused() function, and approve works.

## Evidence

- [Proxy storage](https://etherscan.io/address/0x3ddcc9e3252fdc7a5ec50cd2417e9410d673561a#readProxyContract) points to the implementation that has the permit function.

## Reviewer notes

### Mechanism

Checks: proxyimpl (EIP-1967 slot names the implementation); name, supply, transfer, balanceof, approve, permit (token functions); typehash (EIP-2612 Permit typehash); ecr (STATICCALL to address 0x01 in the code); no1271 (no isValidSignature selector); nopause (no paused() selector). approvelive (a direct approve call succeeds).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: selector 0x1626ba7e is absent from the implementation bytecode (no1271).
- Ruled out: No paused() selector in the implementation (nopause).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
