---
id: contract-d84f89df-signed-shortcut-lost
format: 2
title: Cozy Stake Token permit is lost for owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Owners moving to real code lose the signed permit route; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  code: bytecode
  code_url: https://etherscan.io/address/0xd84f89df83669d769c2b0a001d9c3f67fbb826d0#code
  proxy_of: '0x2f3e76428b1c307ae41bbd270726cee9a3cc7a8d'
  copies: 6
  family: a8653b443462b7773f7ce3bd01935e43
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with approve instead of signed permits before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  says: the token's name() returns Cozy Stake Token
  fn: name()(string)
  is: Cozy Stake Token
  for:
  - what
- id: pok
  call: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  says: permit with a valid signature by the owner's key runs and returns, so the signed path is live at the block
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ce96af40f1ef0b2c52c0ae5ad57a40a4be595f1727e15830f718523e1ccbb69a944003b3fdffc6064006a72533e7223c8fa23d09ae8d1f8537a1c1263242b7acb'
  is: 0x
  for:
  - evidence-1
  - what
- id: pbad
  call: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  says: permit with a signature by another key reverts INVALID_SIGNER while the owner account has no code
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c07ea734bb332d2165dcfc0c4085d9674f26d9a784f3f5e16c1531e28955402d37255ca625604684fb84d1219895be02d974f4a26d1a7ccf29f55df719a2cdb0f'
  reverts_with: INVALID_SIGNER
  for:
  - what
- id: pbadstub
  call: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  says: same call still reverts when the owner holds code answering ERC-1271 with the magic value
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c07ea734bb332d2165dcfc0c4085d9674f26d9a784f3f5e16c1531e28955402d37255ca625604684fb84d1219895be02d974f4a26d1a7ccf29f55df719a2cdb0f'
  reverts_with: INVALID_SIGNER
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  says: the stub code at the owner account answers isValidSignature with the ERC-1271 magic value 0x1626ba7e
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: approve
  call: '0xd84f89df83669d769c2b0a001d9c3f67fbb826d0'
  says: approve called from the owner account returns true, so the direct route stays open
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  is: true
  from: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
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
- who: r-0xd84f89df, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pok runs a valid owner permit; pbad and pbadstub (one variable: stub code answering 0x1626ba7e, shown by stub) both revert INVALID_SIGNER; approve from owner returns true."
  claims: "0d7334729233db427571536fbf3c0da0dabc2fda9311c32925a409337516d06e"
related: []
---

## What happens

Cozy Stake Token lets an owner approve a spender with a signed permit. A signature that does not recover to the owner is refused, even when the owner account holds code that answers ERC-1271. An owner whose account takes real code can still call approve itself.

## Evidence

- [Contract code](https://etherscan.io/address/0xd84f89df83669d769c2b0a001d9c3f67fbb826d0#code): permit accepts a valid owner signature and refuses a wrong one despite an ERC-1271 answering owner.

## Reviewer notes

### Mechanism

pok shows the signed path runs; pbad and pbadstub differ only in the code at the owner (stub shows it answers the magic value), and both refuse, so the owner is recovered with ECDSA and never asked. approve runs from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 branch for owners with code: pbadstub refuses a wrong signature although stub answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
