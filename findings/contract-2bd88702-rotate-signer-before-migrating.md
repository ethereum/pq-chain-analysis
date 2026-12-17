---
id: contract-2bd88702-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: A signed call is matched to one stored address whose account has no code and sent no transaction.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  code: bytecode
  code_url: https://etherscan.io/address/0x2bd887027832a3f375d6f886a427f0c6d147cd39#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb08ae2a81ab0fcb646d247e9d7e283c098af54d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: setter
  selector: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  fn: setAuthorizedSigner(address)
  says: the runtime code carries the selector of setAuthorizedSigner(address)
  for:
  - what
- id: owner
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  fn: owner()(address)
  is: '0xb08ae2a81ab0fcb646d247e9d7e283c098af54d3'
  says: the owner is this address
  for:
  - what
- id: guardok
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  data: '0xd279b0ca0000000000000000000000001ec2329075eed2f2037e117400df4322f396918f'
  from: '0xb08ae2a81ab0fcb646d247e9d7e283c098af54d3'
  is: 0x
  says: the owner can call setAuthorizedSigner
  for:
  - what
- id: guardno
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  data: '0xd279b0ca0000000000000000000000001ec2329075eed2f2037e117400df4322f396918f'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused
  for:
  - what
- id: slot15
  storage: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  slot: '0xf'
  is: '0x0000000000000000000000001ec2329075eed2f2037e117400df4322f396918f'
  says: storage slot 15 holds an address
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x1ec2329075eed2f2037e117400df4322f396918f'
  is: empty
  says: the address in slot 15 has no code
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x1ec2329075eed2f2037e117400df4322f396918f'
  is: 0
  says: the address in slot 15 has sent no transaction
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: refused
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  data: '0xa02f079e00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ab0c1d457bc1c771a9049176546411c8fb390d1b37a974ca79f979351a8aca4b7ea33b22ee99a19a10cc4856890f833b0e1d4cef7e93182541c2413d9716b9ac1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x8baa579f'
  says: with slot 15 as it is, a call signed by a throwaway key is refused as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: own
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  data: '0xa02f079e00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ab0c1d457bc1c771a9049176546411c8fb390d1b37a974ca79f979351a8aca4b7ea33b22ee99a19a10cc4856890f833b0e1d4cef7e93182541c2413d9716b9ac1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x2bd887027832a3f375d6f886a427f0c6d147cd39':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: with slot 15 set to the throwaway key's address, the same call runs to its end with no revert
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x2bd887027832a3f375d6f886a427f0c6d147cd39'
  data: '0xa02f079e00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ae958bc6bba9220e8f5ad635f27f929306492ba87380837b6cad248c4651e97b6d43c666c78bd81d997f14fc3b06a4b1e2d34563db1bb0a5da7b5d51c9c4079e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x2bd887027832a3f375d6f886a427f0c6d147cd39':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0x8baa579f'
  says: with slot 15 set the same way, a call whose signature is by another key is refused as an invalid signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2bd88702, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed call is matched to one stored address whose account has no code
    and sent no transaction. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: refused/own differ only in slot 15 (invalid-signature revert vs runs to end), other (same override, another key) reverts with the same error; signercode/signernonce read the stored address; no1271 reads the selector bytes; setter/owner/guardok/guardno back the owner-only setter sentence."
  claims: "b8a5a34112fcc618881e35917edf7640897d12dd8d974f126c6f30548abbc704"
related: []
---

## What happens

A signed call is matched to one stored address. Set to a throwaway key, a call it signs runs to its end; another key's is refused. That address has no code and sent no transaction; the code lacks the ERC-1271 selector. The owner can call the setter's selector; others are refused.

## Evidence

- [Contract code](https://etherscan.io/address/0x2bd887027832a3f375d6f886a427f0c6d147cd39#code) is unverified; the checks above read the runtime code and storage.

## Reviewer notes

### Mechanism

refused and own: the same signed call; changing one variable, slot 15, moves it from the invalid-signature refusal to running to its end. other: with slot 15 set, another key's signature is refused. guardok and guardno: a call of the setter's selector from the owner does not revert, from another account it does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: no ERC-1271 selector in the code.

### Questions

- Whether the signed path can run now was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
