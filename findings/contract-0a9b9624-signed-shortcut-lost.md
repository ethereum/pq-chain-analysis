---
id: contract-0a9b9624-signed-shortcut-lost
format: 2
title: Signed permit approvals fail for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  name: "Coin"
  code: verified
  code_url: https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code
  copies: 8
  family: 01d1844957aa3074da473614f51c9de9
  upgradeable: 'no'
  admin: '0xfffd25a903b04f2a3f57c80815e54c89095cfaba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders on chain with approve, not permit, before moving an account to real code.
evidence_level: bytecode
checks:
- id: pgood
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x294c22dF0531af8761E40803f1449c59c70b7CAe'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  says: permit runs and does not revert for a valid signature of a throwaway key over its own permit
  is: ''
  for:
  - evidence-1
  - justification
  - what
- id: pbad
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  reverts_with: '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa'
  says: the same signature for another owner reverts, naming the address the signature recovers to
  for:
  - evidence-1
  - what
- id: p1271
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  reverts_with: '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e00000000000000000000000000000000000000000000000000000000600052602060006000f3'
  says: 'a stub answering the ERC-1271 magic value at the owner changes nothing: the owner is never asked'
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not occur in the code
  for:
  - what
- id: ecgas
  bytecode: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  has: 52606082015282805260015afa15
  says: the code calls the precompile at address 1 with the GAS opcode, so all remaining gas, not a fixed amount
  for:
  - notes
- id: approve
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x294c22dF0531af8761E40803f1449c59c70b7CAe'
  says: the direct approve works from an account
  is: 'true'
  for:
  - action
  - justification
  - what
- id: selp
  selector: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: s1271a
  selector: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: s1271b
  selector: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no older ERC-1271 selector in the code
  for:
  - what
- id: supply
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: totalSupply()(uint256)
  says: the token has a nonzero supply, so it is in use
  is: '1000000000000000000000000000'
  for:
  - what
- id: nopause
  selector: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: paused()
  absent: true
  says: the code has no paused() function, so it is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a9b9624, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: could not run EIP-8151 itself (no replay listed for the family); the source on Etherscan (Coin)
    could not be read by the tools, so the card rests on bytecode and call checks. I also opened draft.json by mistake
    before the cold read.'
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated to INFORMATIONAL PQ-19: permit recovers by ECDSA only (a stub owner answering ERC-1271
    changes nothing) and a direct approve works; live as read (supply, no pause); unverified on Sourcify and Blockscout,
    so a bytecode-level candidate (Etherscan has the source, Coin).'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts for an owner other than the recovered signer even with an ERC-1271 stub (pbad, p1271); no 1271 selector (no1271, s1271a/b); approve works; live (supply, no paused())."
  claims: "3fae523d8bd43295576072b10ef387b279a4bd4199f69807532b17a5a82e39c7"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live signed permit, the owner-bound revert naming the recovered address, the ERC-1271 stub override check and the direct approve are all checked at the block"
  claims: "372ebb154474250608ef313946430f805cb4cd8507304b8d23600f7ccfc9a236"
related: []
---

## What happens

Permit accepts a signature only when it recovers to the owner's own address. It never asks an owner that has code, so such an owner cannot sign a permit, but approve still works. The signed path is live, since a valid signature passes.

## Evidence

- [Permit](https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code) runs for a valid signature and reverts for another owner.

## Reviewer notes

### Mechanism

pgood and pbad: permit compares the owner argument with the address the signature recovers to. p1271: a stub answering the ERC-1271 magic value at the owner changes nothing. ecgas: the recovery gets all remaining gas. The source is on Etherscan (contract Coin); this card rests on bytecode checks.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 branch: p1271 and no1271 show none.
- Ruled out: a fixed gas amount for the recovery: ecgas shows all gas is forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
