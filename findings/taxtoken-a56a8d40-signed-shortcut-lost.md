---
id: taxtoken-a56a8d40-signed-shortcut-lost
format: 2
title: TaxToken holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa56a8d406145907e5b147f389360d88532ad968b'
  name: TaxToken
  code: bytecode
  code_url: https://etherscan.io/address/0xa56a8d406145907e5b147f389360d88532ad968b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts run real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xa56a8d406145907e5b147f389360d88532ad968b'
  has: 60208060805f60015afa8c3d5114
  says: permit calls the ecrecover precompile (address 1) with all gas and compares the returned address with the
    owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xa56a8d406145907e5b147f389360d88532ad968b'
  has: 63ddafbaef
  says: a mismatch reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0xa56a8d406145907e5b147f389360d88532ad968b'
  has: 631a15a3cc
  says: permit reverts with PermitExpired() when the deadline is past
  for:
  - what
- id: permit
  selector: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - notes
- id: no-1271
  selector: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never builds an ERC-1271 call
  for:
  - evidence-1
  - what
- id: approve
  selector: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: approve(address,uint256)
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: bal-self
  call: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa56a8d406145907e5b147f389360d88532ad968b'
  is: '1000000000000000000000000000'
  says: the token holds 1,000,000,000 TAX itself
  for:
  - evidence-2
  - what
- id: supply
  call: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 TAX
  for:
  - evidence-2
  - what
- id: name
  call: '0xa56a8d406145907e5b147f389360d88532ad968b'
  fn: name()(string)
  is: TaxToken
  says: the token's name on chain is TaxToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a56a8d40, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL. Stays
    a candidate: unverified code, and who can release the supply the token holds is open.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover (GAS, STATICCALL to 0x01) vs owner, InvalidPermit, no 1271 selector, approve present; card says permit is live, only Permit2/deadline/nonce guards"
  claims: "ada342eff630d5a4a42a72f0915be78b1df74fa5e968c0c05ab9998c73e2ace2"
related: []
---

## What happens

TaxToken accepts a signed permit only if the ECDSA-recovered address is the holder; it never asks the holder's account. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Permit is live at the block, but the token holds its whole supply itself.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa56a8d406145907e5b147f389360d88532ad968b#code) recovers the permit signer with ecrecover and reverts unless it is the owner; it has no ERC-1271 call.
- [balanceOf](https://etherscan.io/token/0xa56a8d406145907e5b147f389360d88532ad968b#readContract) shows the token holds all 1,000,000,000 TAX of its supply itself.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The selector permit(address,address,uint256,uint256,uint8,bytes32,bytes32) jumps to a Solady-style permit: it reverts if the spender is Permit2 with a value below the maximum, reverts PermitExpired when the deadline is past, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas, and reverts InvalidPermit unless the returned address equals the owner; then it bumps the nonce, sets the allowance and logs Approval. approve(address,uint256) sets the allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas, to the precompile.
- Ruled out: a flag on the permit path: the path read from the bytecode checks only the Permit2 spender, the deadline and the nonce.

### Questions

- The code is not verified: a reviewer should confirm the permit path from source if it is published.
- Who can move the supply the token holds to outside holders, and through which function, is not read from the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
