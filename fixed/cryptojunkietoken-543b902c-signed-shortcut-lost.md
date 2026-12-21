---
id: cryptojunkietoken-543b902c-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder with real code loses permit and delegateBySig but keeps approve and delegate; nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  name: CryptoJunkieToken
  code: verified
  code_url: https://etherscan.io/address/0x543b902cda2498472cddbbf5d2c8c32631ec442f#code
  copies: 2
  family: 61bd7c8d739c2f6467184fc0b70aac8f
  upgradeable: 'no'
  admin: '0x9e975d3024b9551e28245b4cec92e4deb1a5fb64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders who move their accounts to real code to use approve and delegate directly instead of signatures.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: sel-dbs
  selector: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: sel-approve
  selector: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - what
- id: sel-delegate
  selector: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  fn: delegate(address)
  says: the code has delegate
  for:
  - what
- id: permit-owner
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 936001600160a01b03851603611298576107d69350611f4456
  says: permit (offset 0x127f) requires the recovered address to equal the owner, then jumps to the approval step
    0x1f44
  for:
  - evidence-1
  - justification
  - what
- id: approve-caller
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 33611f4456
  says: approve (offset 0x465) passes the caller to the same approval step 0x1f44
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-delegate
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 809303611154576107d69250611e6456
  says: delegateBySig (offset 0x1144) checks the signer's nonce, then jumps to the delegation step 0x1e64 for the
    recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: delegate-caller
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 33611e6456
  says: delegate (offset 0x8c5) passes the caller to the same delegation step 0x1e64
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so a holder with code is never asked
  for:
  - evidence-2
  - what
- id: supply
  call: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000000
  says: the token has a nonzero supply at the block, so there are holders who can approve or delegate
  for:
  - notes
- id: name
  source: '0x543b902cda2498472cddbbf5d2c8c32631ec442f'
  file: contracts/CryptoJunkieToken.sol
  line: 30
  has: contract CryptoJunkieToken is ERC20, ERC20Permit, ERC20Votes
  says: the verified source names the contract CryptoJunkieToken, an ERC20Permit and ERC20Votes token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-543b902c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoJunkieToken, read from its bytes: permit and delegateBySig recover with ECDSA only, beside
    approve and delegate for the caller; the token has a supply. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice. The refuter agreed; the reader then added the contract''s name, backed by its verified source, and dropped
    the wording that the code is unverified.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig reach the approve and delegate steps only for the recovered signer (permit-owner, dbs-delegate); direct calls pass CALLER (approve-caller, delegate-caller)"
  claims: "ed8aa1efd1f82a92d4682b3f1e461a2d3366f8c2c7eba04292f9379cb5d04b06"
related: []
---

## What happens

This token lets a holder approve a spender and delegate its votes by an ECDSA signature (permit, delegateBySig) or by a direct call (approve, delegate). A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x543b902cda2498472cddbbf5d2c8c32631ec442f#code) recovers the signer with ECDSA, requires it to be the owner, then runs the approval step that approve runs.
- [delegateBySig](https://etherscan.io/address/0x543b902cda2498472cddbbf5d2c8c32631ec442f#code) runs the delegation step that delegate runs for the caller; the code has no ERC-1271 check.

## Reviewer notes

### Mechanism

Read from the runtime code's disassembly; the verified source names the contract CryptoJunkieToken, built on OpenZeppelin ERC20Permit and ERC20Votes. permit (0xd505accf, entry 0x11a8): deadline >= timestamp, uses nonces[owner] (mapping slot 7, incremented), hashes the Permit typehash under the EIP-712 domain, recovers (0x234b: s range check, STATICCALL to 0x01 with all gas), requires recovered == owner (else ERC2612InvalidSigner), then jumps to the approval step 0x1f44 (approver and spender nonzero, writes the allowance, emits Approval). approve (0x095ea7b3) passes CALLER to the same 0x1f44. delegateBySig (0xc3cda520, entry 0x1076): expiry >= timestamp, hashes the Delegation typehash, recovers at the same 0x234b, increments nonces[signer] and requires it to equal the given nonce (else InvalidAccountNonce), then jumps to the delegation step 0x1e64 (writes delegates[signer], slot 8 mapping, emits DelegateChanged, moves votes). delegate (0x5c19a95c) passes CALLER to the same 0x1e64. No flag, pause or phase guards either path; the guards are the deadline, the nonce and the signer match.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only recovery forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is not in the code.
- Ruled out: a pause or other state guard on the signed paths: none in the disassembly of either path.
- Ruled out: a third recovery site: the recovery routine 0x234b is reached only from permit and delegateBySig.

### Questions

- Whose money is it: who holds this token's supply at block 26,438,999 (the holders' balances need its Transfer logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
