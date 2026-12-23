---
id: taxtoken-0e5416a4-signed-shortcut-lost
format: 2
title: TaxToken holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  name: TaxToken
  code: bytecode
  code_url: https://etherscan.io/address/0x0e5416a49804bee4118e567ef41b8149284003a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TaxToken holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  has: 60208060805f60015afa8c3d51146127b35763ddafbaef
  says: the code calls precompile 1 with all gas, compares the result with a stack value, else reverts 0xddafbaef
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitsel
  selector: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code holds the permit selector
  for:
  - what
- id: noerc1271
  selector: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permitbad
  call: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit for that owner with a signature it did not make reverts with InvalidPermit (0xddafbaef)
  for:
  - evidence-1
  - what
- id: approve
  call: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  is: 'true'
  says: a direct approve call returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27
  for:
  - what
- id: self
  call: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e5416a49804bee4118e567ef41b8149284003a7'
  is: '1000000000000000000000000000'
  says: the token's own balance is 1e27
  for:
  - what
- id: name
  call: '0x0e5416a49804bee4118e567ef41b8149284003a7'
  fn: name()(string)
  is: TaxToken
  says: name() returns TaxToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e5416a4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: TaxToken permit is ECDSA-only, approve open; dormant (token holds
    its supply). The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2e581679a53a6b9bf88a6a98ae1f86bac614440127597255f17081da6a785ee6"
related: []
---

## What happens

TaxToken lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working. Dormant: the token holds its whole supply itself, so no other account holds TAX.

## Evidence

- [permit](https://etherscan.io/address/0x0e5416a49804bee4118e567ef41b8149284003a7#code) recovers the signer with ECDSA and reverts with InvalidPermit unless it is the owner named; there is no ERC-1271 check.

## Reviewer notes

### Mechanism

The code is unverified. permit (selector 0xd505accf) follows Solady's ERC20 permit: it builds the EIP-712 digest from the nonce slot, calls the ecrecover precompile with all gas (staticcall(gas, 1, 0, 0x80, 0x20, 0x20)), compares the returned word with the owner argument and reverts with InvalidPermit (0xddafbaef) on mismatch, then bumps the nonce and stores the allowance. A permit for owner 0x768f8ff83e34c5e8489a48f1292da55cdf3351fa with an arbitrary signature reverts with 0xddafbaef at the block. approve (0x095ea7b3) sets the same allowance by a direct call and returns true from that owner. At the block the contract's own balance equals totalSupply (1e27), so no other account holds TAX.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the runtime code, and the code has one call to the recovery precompile.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing fails with nobody migrating.
- Ruled out: a rated issue (signature rechecked later): the permit signature is checked in the same call that uses it.
- Ruled out: closed for good: no pause exists (paused() reverts) and the owner 0x768f8ff83e34c5e8489a48f1292da55cdf3351fa, an account with no code and nonce 80, is not zero; the card says only that the path is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
