---
id: contract-97c2a384-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's signed permit stops working once the account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  code: bytecode
  code_url: https://etherscan.io/address/0x97c2a38434c15b9052df2b86fe638db7d6575b9e#code
  copies: 5
  family: 7d544ce0175faf8b8f47bc140b77235f
  upgradeable: 'no'
  admin: '0xb6e05169d405ee156d5de37bff534156a313bcf5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  fn: name()(string)
  is: Bimco
  says: the token's name() returns Bimco
  for:
  - notes
- id: supply
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply is 1e27, so holders exist
  for:
  - evidence-1
- id: permitok
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c11f7927c56884cc49644368840a9887795b339d603a8101f2c2ae78b65ff13462dd89c3ccdcb9f3bdedd43c3b505a8b681e5d553ae899db30435aeb2f932765c'
  is: 0x
  says: 'a permit signed by a throwaway key''s own address is accepted: the signed path runs'
  for:
  - evidence-1
  - justification
  - what
- id: permitbad
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3b2eedfac81f7ec4053c0d4864ac0e2cbbfcff0167fa84cbc05ba3899f36fd49623b3136f06eaa5f9c63592825829743e49b09e9f649565efd3f3df04d9bc558'
  reverts_with: '0x4b800e46'
  says: a permit signed by another key is refused with an invalid-signer error
  for:
  - what
- id: permitbadstub
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3b2eedfac81f7ec4053c0d4864ac0e2cbbfcff0167fa84cbc05ba3899f36fd49623b3136f06eaa5f9c63592825829743e49b09e9f649565efd3f3df04d9bc558'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'the same bad permit is still refused when the owner''s address holds code that returns the ERC-1271 magic
    value: no ERC-1271 branch'
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0x97c2a38434c15b9052df2b86fe638db7d6575b9e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xb6e05169d405eE156d5dE37Bff534156A313bcF5'
  is: true
  says: a holder calls approve directly and it returns true
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x97c2a384, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok runs the signed path (supply nonzero); permitbadstub and no1271 show no ERC-1271 branch; approve returns true directly. Every sentence matches a read value."
  claims: "6fbf117b93efd0c95fac85538e22bb1875574a3760d9a65206b541a14edb587b"
related: []
---

## What happens

The token accepts a permit signed by the holder's key, read back as a signer address. A holder whose account takes real code loses that path: a signer with code is never asked through ERC-1271. Direct approve by the holder still works.

## Evidence

- [Token code](https://etherscan.io/address/0x97c2a38434c15b9052df2b86fe638db7d6575b9e#code) takes a permit signature and has no ERC-1271 selector; total supply is nonzero.

## Reviewer notes

### Mechanism

permitok shows a valid signature passes. permitbad and permitbadstub show a bad signature is refused with or without ERC-1271-answering code at the owner. no1271 shows the selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: An ERC-1271 branch: permitbadstub refuses with the stub in place, and no1271 finds no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
