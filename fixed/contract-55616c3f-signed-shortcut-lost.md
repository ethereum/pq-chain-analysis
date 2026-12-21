---
id: contract-55616c3f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  code: bytecode
  code_url: https://etherscan.io/address/0x55616c3f9ef09964110a25b2992b2fbb89aa909b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, and stop relying on
  permit.
evidence_level: bytecode
checks:
- id: supply
  call: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  fn: totalSupply()(uint256)
  is: '69000000000000000000000000000000'
  says: total supply is nonzero
  for:
  - what
- id: permitok
  call: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0078fb1cc91e8d217d2c08f5a9dd15a10fbd9bc52cbe5e20bcc2ac6c4b5052a650bef931674d5eae53161125f7fca2c4c1de23d002d9f70d375bfbc86fbc9f59'
  is: 0x
  says: a permit signed by a throwaway key for that key as owner executes
  for:
  - what
- id: permitstub
  call: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0078fb1cc91e8d217d2c08f5a9dd15a10fbd9bc52cbe5e20bcc2ac6c4b5052a650bef931674d5eae53161125f7fca2c4c1de23d002d9f70d375bfbc86fbc9f59'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit naming an owner address whose code answers the ERC-1271 magic value reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitnostub
  call: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0078fb1cc91e8d217d2c08f5a9dd15a10fbd9bc52cbe5e20bcc2ac6c4b5052a650bef931674d5eae53161125f7fca2c4c1de23d002d9f70d375bfbc86fbc9f59'
  reverts: true
  says: the same permit naming that owner address with no code also reverts
  for:
  - what
- id: approvestub
  call: '0x55616c3f9ef09964110a25b2992b2fbb89aa909b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1000'
  from: '0x00000000000000000000000000000000000000cc'
  is: 'true'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a direct approve from the address with that code returns true
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x55616c3f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-1: the stub/no-stub reverts are because the signature is not the owner''s, not
    because of code; they show nothing about EIP-8151; what-2: ERC-1271 framing is wrong; token never supports 1271,
    so a code owner was never accepted; say instead: permit recovers the signer by ecrecover, which EIP-8151 empties
    once that key''s account has real code'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts a valid ECDSA
    signature, an ERC-1271 stub at the owner changes nothing, approve works; live (supply nonzero); the refuter
    disagreed only that the stub differential uses a wrong-signer signature (the same design every card of this
    lane uses to show there is no ERC-1271 branch) and that the EIP-8151 premise itself is not tested.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: supply 69e30 and permitok (valid permit executes) show the path live; permitstub vs permitnostub both revert 'ERC20Permit: invalid signature'; approvestub returns true"
  claims: "04731feba1e472eaa7350b8da1015ea3484f8dcb710414153c5f847e4c5c537b"
related: []
---

## What happens

This token has a nonzero total supply and accepts a valid permit signature from a key. A permit naming an owner whose address has code that answers ERC-1271 is refused, with or without that code. A direct approve from such an address works, so only the signed path is lost.

## Evidence

- [Contract code](https://etherscan.io/address/0x55616c3f9ef09964110a25b2992b2fbb89aa909b#code) is unverified; a permit with an ERC-1271-answering owner reverts, a direct approve from it returns true.

## Reviewer notes

### Mechanism

permitok shows a permit signed by a throwaway key passes. permitstub and permitnostub are the same call naming an owner address, with and without code at it that returns the ERC-1271 magic value; both revert, so that code is not asked. approvestub shows a direct approve from the same address works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: permitstub and permitnostub revert alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
