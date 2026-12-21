---
id: guardiankongz-5e90bb26-rotate-signer-before-migrating
format: 2
title: 'GuardianKongz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  name: GuardianKongz
  code: verified
  code_url: https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc886cabeebfa7f5d148cc1045184901a57ba6087'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  file: contracts/GuardianKongz.sol
  line: 165
  has: return (recoverSigner(message, sig) == signatureAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  file: contracts/GuardianKongz.sol
  line: 110
  has: function setSignatureAddress
  says: setSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  fn: signatureAddress()(address)
  is: '0xd044776a0f28793890982489f4884ec3ed26de60'
  says: The signer it keeps in storage is 0xd044776a0f28793890982489f4884ec3ed26de60 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd044776a0f28793890982489f4884ec3ed26de60'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  file: 'GuardianKongz.sol'
  line: 149
  has: 'require(presaleMintIsActive, "Presale mint is not active at the moment. Be patient.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  fn: 'presaleMintIsActive()(bool)'
  is: false
  says: 'presaleMintIsActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  file: 'GuardianKongz.sol'
  lines: [118, 119]
  has: 'function flipPresaleMintState() public onlyOwner { presaleMintIsActive = !presaleMintIsActive;'
  says: 'the owner can turn it on with flipPresaleMintState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60'
  fn: 'owner()(address)'
  is: '0xc886cabeebfa7f5d148cc1045184901a57ba6087'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleMintIsActive() read; GuardianKongz.sol:149); the owner can reopen it with flipPresaleMintState (line 118); recovery against the signer, no 1271 selector."
  claims: "ffd20a4cd5102d6695b7a9d3901ce45d7a4851e1e640b1d88dbc435dd8fd0706"
related: []
---

## What happens

GuardianKongz's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: presaleMintIsActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidData](https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureAddress and flipPresaleMintState](https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0xd044…de60](https://etherscan.io/address/0xd044776a0f28793890982489f4884ec3ed26de60), an account without code.

## Reviewer notes

### Mechanism

isValidData (contracts/GuardianKongz.sol, line 163) recovers a signer on line 165 and tests it on line 165 against the signer it keeps in storage (signatureAddress() returns 0xd044776a0f28793890982489f4884ec3ed26de60). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/GuardianKongz.sol, line 110) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleMintIsActive() is false at the block, so presaleMint reverts (line 149). The owner, an account without code that has sent transactions, can turn it on with flipPresaleMintState (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
