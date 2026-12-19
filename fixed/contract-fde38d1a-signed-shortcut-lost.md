---
id: contract-fde38d1a-signed-shortcut-lost
format: 2
title: Runi Token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit trusts only an ECDSA signature; a holder whose account takes real code can still call approve
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  code: bytecode
  code_url: https://etherscan.io/address/0xfde38d1a883da417ed10189e5fcb9a97f4e96651#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29d7c1121d70c86a4a7a181343e63cd88e2421a5'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; their permit signatures stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  fn: name()(string)
  is: Runi Token
  says: the token's name is Runi Token
  for:
  - what
- id: permit-sel
  selector: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-ok
  call: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  data: '0xd505accf000000000000000000000000837f59101e0e4639877a76b2b711cc425eee47a8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba330b02c5a07d7790fb393dd11012dc6b5007770caecc515172d0244a0daf35d67faf136b69988c1eafe3c9c38914ffadaf65cf1a47c9238b3cc10a40fce3440'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  data: '0xd505accf000000000000000000000000837f59101e0e4639877a76b2b711cc425eee47a8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba330b02c5a07d7790fb393dd11012dc6b5007770caecc515172d0244a0daf35d67faf136b69988c1eafe3c9c38914ffadaf65cf1a47c9238b3cc10a40fce3440'
  reverts_with: '0x4b800e46000000000000000000000000295cf7125e269d09ff9f6ed375b3d111b6699440000000000000000000000000837f59101e0e4639877a76b2b711cc425eee47a8'
  says: a signature whose recovered address is not the named owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: one-recover
  bytecode: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error of OpenZeppelin's permit
  for:
  - evidence-2
- id: approve-direct
  call: '0xfde38d1a883da417ed10189e5fcb9a97f4e96651'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x837f59101e0e4639877a76b2b711cc425eee47a8'
  is: 'true'
  says: a holder can approve a spender by calling approve itself, with no signature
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
- who: r-fde38d1a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Runi Token (RUTOK), an unverified OpenZeppelin-style token whose only ECDSA recovery is in permit,
    compared with the named owner, with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration
    notice on bytecode evidence (simulated permits at the block), a candidate; whose stays empty. The refuter agreed;
    no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All checks ok: permit recovers only the named owner (permit-bad), no ERC-1271 selector (no-1271), approve works direct (approve-direct) \u2014 PQ-19 as defined."
  claims: "3872bce765702153113c61b35e8ea3cac57907ce4b8e22a8c24c8cbc3786952c"
related: []
---

## What happens

Runi Token (RUTOK) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit accepts a signature only when it recovers the owner named in the call. A holder whose account takes real code loses permit; approve stays open, and an EIP-7702 delegation keeps working.

## Evidence

- On the [token's code](https://etherscan.io/address/0xfde38d1a883da417ed10189e5fcb9a97f4e96651#code), a permit signed by a fresh key passes, and the same signature for another amount reverts with ERC2612InvalidSigner.
- The [token's code](https://etherscan.io/address/0xfde38d1a883da417ed10189e5fcb9a97f4e96651#code) holds no ERC-1271 isValidSignature selector, so a holder with real code has no signed path.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin v5 ERC20Permit markers: the permit typehash, ERC2612ExpiredSignature (0x62791302), ERC2612InvalidSigner (0x4b800e46) and ECDSAInvalidSignature (0xf645eedf). The code has one STATICCALL, the recovery. permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest over the domain 'Runi Token' version 1 and the owner's nonce, recovers the signer and reverts with ERC2612InvalidSigner(recovered, owner) unless it equals owner; then it sets the allowance. Simulated at the block: a permit signed by a fresh key 0x837f59101e0e4639877a76b2b711cc425eee47a8 for 0xdead, value 1, returns empty (success); the same signature with value 2 reverts with ERC2612InvalidSigner. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it. approve(address,uint256) called by the owner itself sets the same allowance with no signature. The other functions (createMintProposal, vote, executeProposal, recoverTokens, recoverETH) take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is not in the runtime code.
- Ruled out: a rated issue: the code's only STATICCALL (offset 0x34bb) passes GAS, all remaining gas, so no fixed amount; and no signature another party already holds is rechecked: permit only sets the signer's own allowance, which approve also sets.
- Ruled out: a proxy: the tool reads no proxy and upgradeable no; the code is 20,740 bytes of a standalone token.
- Ruled out: another signed function: the selectors besides permit (governance proposals, voting, token recovery, ownership) are 4byte-named functions with no signature argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
