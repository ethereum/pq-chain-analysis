---
id: contract-1460a3b4-signed-shortcut-lost
format: 2
title: inedibleX pool LP holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  code: bytecode
  code_url: https://etherscan.io/address/0x1460a3b49f57b10446ffa85903f63d559b3f1018#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  fn: name()(string)
  is: inedibleX V1
  says: the pool token's name is inedibleX V1
  for:
  - what
- id: token1
  call: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: one side of the pool is WETH
  for:
  - what
- id: permit-cmp
  bytecode: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  has: 6001600160a01b03811615801590611f535750886001600160a01b0316816001600160a01b0316145b611fa457
  says: after ecrecover, permit requires a non-zero recovered address equal to the owner argument, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  has: 5b611faf89898961258e56
  says: when the signature matches, permit calls the internal approve routine at 0x258e
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  has: 5b600061100433848461258e56
  says: approve calls the same allowance routine with the caller as owner and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserves
  call: '0x1460a3b49f57b10446ffa85903f63d559b3f1018'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1406360940380315706807817473545'
  - '2990464446476086'
  - '1694432051'
  says: the reserves were last updated at timestamp 1694432051, 2023-09-11
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1460a3b4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2 fork pool (''inedibleX V1'', WETH pair): permit requires a non-zero
    recovered signer equal to the owner, no ERC-1271 path; approve stays direct: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp and permit-approve bytes show recovered==owner then the 0x258e allowance routine; approve-direct reaches it with CALLER; name inedibleX V1 and token1 WETH re-read"
  claims: "806fd10785d00c690bf342b689dc00948d0518ca9d6b51a6b4938599b835b84e"
related: []
---

## What happens

This inedibleX V1 pool of WETH and another token lets an LP holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and a direct approve call still works. Its reserves last changed in September 2023.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1460a3b49f57b10446ffa85903f63d559b3f1018#code) is unverified; its permit requires the recovered signer to equal the owner, then sets the allowance.
- Its [approve](https://etherscan.io/address/0x1460a3b49f57b10446ffa85903f63d559b3f1018#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The code is an unverified Uniswap V2 pair fork named inedibleX V1 (token1 WETH). permit (selector 0xd505accf) checks the deadline, increments the owner's nonce, builds the EIP-712 digest with the Uniswap V2 permit typehash, calls the ecrecover precompile with all remaining gas (GAS STATICCALL), and requires the recovered address to be non-zero and equal to the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE'. It then jumps to the internal approve routine at 0x258e, which writes allowance[owner][spender] and logs Approval. approve (0x095ea7b3) jumps to the same routine with CALLER as owner and takes no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; approve from the owner's account still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call passes GAS (bytes 855afa before the comparison), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: the comparison after the recovery has no other branch; a revert follows directly.
- Ruled out: a lock on approval: the code has a 'User balance is locked.' revert, but the approve entry jumps straight to the allowance routine with CALLER and no other check.
- Ruled out: a proxy or copies: the tool read no proxy and the dossier lists no copies or dependents.
- Ruled out: a replay: the dossier lists none, and no transaction called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
