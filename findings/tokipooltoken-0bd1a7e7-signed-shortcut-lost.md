---
id: tokipooltoken-0bd1a7e7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's off-chain permit signature stops working once its account takes real code; its direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  name: TokiPoolToken
  code: verified
  code_url: https://etherscan.io/address/0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5#code
  copies: 18
  family: 4c9b35cd9ca56d5a881c651aebaa9090
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  has: 735ca7f38faa1b82f442a5144d3f9ad8941aad82205af4
  says: the runtime code delegates every call to the implementation at 0x5ca7f38faa1b82f442a5144d3f9ad8941aad8220
  for:
  - what
- id: haspermit
  selector: '0x5ca7f38faa1b82f442a5144d3f9ad8941aad8220'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit selector
  for:
  - what
- id: noerc
  selector: '0x5ca7f38faa1b82f442a5144d3f9ad8941aad8220'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector, so it cannot ask an account
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  fn: totalSupply()(uint256)
  is: '319281552897269830'
  says: total supply is nonzero
  for:
  - what
- id: permitok
  call: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '99999999999'
  - '28'
  - '0x43aef2bc767e82725c1f3ea9a056f7d383e5b955696da7c5fcb783557293de61'
  - '0x17803a1c7d595372b5b45e14f1b95acc096ab729d29da1e1f45e5dbe73ad93b0'
  is: []
  says: permit with a valid ECDSA signature of a fresh key executes
  for:
  - evidence-1
  - justification
  - what
- id: permitbad
  call: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: the same permit with an invalid signature reverts
  for:
  - what
- id: stubsame
  call: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xddafbaef'
  says: with an ERC-1271 stub that answers the magic value at the owner, the same call reverts the same way
  for:
  - justification
  - what
- id: approveok
  call: '0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an account with code can call approve itself
  for:
  - justification
  - what
- id: srcname
  source: '0x5ca7f38faa1b82f442a5144d3f9ad8941aad8220'
  file: src/tokens/TokiPoolToken.sol
  line: 39
  has: contract TokiPoolToken is
  says: the implementation's verified source declares the contract TokiPoolToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0bd1a7e7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate): permit accepts only the owner''s ECDSA signature and approve
    works; the author added the contract name with a source check after the gate refused the first card; refuter
    had agreed.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name TokiPoolToken backed by srcname (TokiPoolToken.sol:39 'contract TokiPoolToken is'); permitok, noerc, stubsame, approveok back the lost permit with approve kept; supply/permitok show it live."
  claims: "c027059c85cf692c7bb3b18a3a3fff432d0c3a0aeb65d8c93b533ad6ec494ac6"
related: []
---

## What happens

This token runs a shared implementation's code and its permit accepts a holder's ECDSA signature; supply is nonzero An owner holding an ERC-1271 stub is not asked: the same bad-signature permit fails the same way. A holder whose account takes real code loses permit; it can still call approve itself.

## Evidence

- [Token page](https://etherscan.io/address/0x0bd1a7e7de4e615ac1a7f163efb651aeedab51f5#code): permit with a valid ECDSA signature from a fresh key succeeds on the pinned state.
- [Implementation page](https://etherscan.io/address/0x5ca7f38faa1b82f442a5144d3f9ad8941aad8220#code): its code has no ERC-1271 call selector.

## Reviewer notes

### Mechanism

clone: the runtime code delegates to the implementation named in the bytecode check. haspermit and noerc: the implementation has the permit selector and not the ERC-1271 selector. permitok: a valid signature is accepted. permitbad and stubsame: an invalid signature reverts identically with and without an ERC-1271-answering stub at the owner, so the owner is never asked. approveok: the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 branch: noerc and stubsame show none is reached.
- Ruled out: dormant: supply shows a nonzero total supply and permitok shows a valid signature executes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
