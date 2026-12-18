---
id: contract-add6a02e-7702-own-key-only
format: 2
title: Account logic checks signatures against the account's own address
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; real code at the account would stop its own signatures counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadd6a02ec44e007b6eebaac16d8e19b87354ca29'
  code: bytecode
  code_url: https://etherscan.io/address/0xadd6a02ec44e007b6eebaac16d8e19b87354ca29#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation rather than moving the account to real code that runs this logic.
evidence_level: bytecode
checks:
- id: code
  code: '0xadd6a02ec44e007b6eebaac16d8e19b87354ca29'
  is: contract
  bytes: 5467
  says: the address holds 5,467 bytes of unverified runtime code
  for:
  - evidence-1
- id: sel
  selector: '0xadd6a02ec44e007b6eebaac16d8e19b87354ca29'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the isValidSignature selector
  for:
  - notes
- id: own
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef0100add6a02ec44e007b6eebaac16d8e19b87354ca29'
  says: given the delegation, an account whose key made the signature gets the ERC-1271 magic value for it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-key
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef0100add6a02ec44e007b6eebaac16d8e19b87354ca29'
  says: the same call with a signature by one other key returns 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: other-acct
  call: '0x00000000000000000000000000000000000000bb'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0xef0100add6a02ec44e007b6eebaac16d8e19b87354ca29'
  says: the same signature as own, at another account given the same delegation, returns 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xadd6a02ec44e007b6eebaac16d8e19b87354ca29'
  has: 163073ffffffffffffffffffffffffffffffffffffffff1614
  says: a comparison of a value with the address the code runs at (ADDRESS EQ) sits on the recovery path
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xadd6a02e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Works as an EIP-7702 delegation; real code at the account would stop its
    own signatures counting. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own, wrong-key and other-acct each change one variable under the delegation; cmp reads ADDRESS EQ bytes; eip and eip3607 back the real-code claims."
  claims: "e8e7326f665b1f001276990db961691ecf2c283aa304534be0546dc22ca6c17c"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic compares a value with the address it runs at; own, wrong-key and other-acct differ in one variable each. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "77a7081ff3c8636493cfd5cb85e0095b02fb2f3202676ac1cb660c85095a773f"
related: []
---

## What happens

An account given an EIP-7702 delegation to this unverified logic accepts a signature made by its own key and rejects one made by one other key. Real code at the account would stop its own signatures counting and stop it sending.

## Evidence

- The [logic](https://etherscan.io/address/0xadd6a02ec44e007b6eebaac16d8e19b87354ca29#code) compares a value with the address it runs at; own, wrong-key and other-acct differ in one variable each.

## Reviewer notes

### Mechanism

own and wrong-key differ only in the signature; own and other-acct differ only in the account running the delegated logic; cmp shows the comparison with the running address; sel shows the selector called.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
