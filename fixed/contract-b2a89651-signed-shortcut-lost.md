---
id: contract-b2a89651-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit works only for ECDSA signers; a holder that moves to real code loses it but still approves
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885#code
  copies: 2
  family: cde01b0fbd1f9a4b92d5c8b3e447c2b1
  upgradeable: 'no'
  admin: '0xde1e60fa0a7d54e074a6bd2a3ddb114e778745f1'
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
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: the token's name() returns Veil
  fn: name()(string)
  is: Veil
  for:
  - notes
- id: supply
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: total supply is 21,000,000 tokens of 18 decimals
  fn: totalSupply()(uint256)
  is: '21000000000000000000000000'
  for:
  - what
- id: permitok
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: 'a permit signed by a throwaway key for its own address is accepted: the permit path runs'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c0dc16fabf7fe8093e683b4ead39f30eea9d38593fe502b5e60bf54c801a062ec46dc0ff6c0b96726779880f950b1212a0c11057158a68728cfeb0c491c50e4a0'
  is: 0x
  for:
  - what
- id: permitcode
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: the same valid permit, with real code at the owner address, is still accepted today
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c0dc16fabf7fe8093e683b4ead39f30eea9d38593fe502b5e60bf54c801a062ec46dc0ff6c0b96726779880f950b1212a0c11057158a68728cfeb0c491c50e4a0'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x6000'
  is: 0x
  for:
  - notes
- id: permitbad
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: a permit signed by another key is refused
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c8d8c015ea130e08c10d2619b102b1bbfa1629c4df58ff0de84c36534ce25696953a6c02287d8ff766780d2d1020e951173e3cd5b19ee0a74b82faa7101cc76ae'
  reverts_with: '0x4b800e46'
  for:
  - evidence-1
- id: permitbadstub
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: a bad permit is still refused when the owner holds code answering the ERC-1271 magic value
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c8d8c015ea130e08c10d2619b102b1bbfa1629c4df58ff0de84c36534ce25696953a6c02287d8ff766780d2d1020e951173e3cd5b19ee0a74b82faa7101cc76ae'
  reverts_with: '0x4b800e46'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stubok
  selector: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  call: '0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885'
  says: a holder calls approve directly and it returns true
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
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
- who: r-0xb2a89651, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permitok/permitcode show the permit path is live and accepts a valid signature with owner code; permitbadstub (code-only override) refuses a bad permit; approve returns true directly."
  claims: "107fadda26788025d6a8535697066d3eca7a3911631621c4758438aac24bcb7a"
related: []
---

## What happens

The token has total supply 21,000,000 and accepts a permit signed by the owner's key. It does not ask an owner address that holds code to confirm a permit, so such a holder's signed permit stops once EIP-8151 makes recovery fail for real code. A direct approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0xb2a89651c48fa4be0e12ba6d75d5b19e8f5ad885#code) is unverified; a differential call shows a bad permit is refused even when the owner holds code answering ERC-1271.

## Reviewer notes

### Mechanism

permitok accepts a valid permit; permitcode shows the same permit accepted with real code at the owner today; permitbad and permitbadstub show a bad signature is refused whether or not the owner holds code that answers the magic value, and stubok shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch for owners with code: permitbadstub and stubok show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
