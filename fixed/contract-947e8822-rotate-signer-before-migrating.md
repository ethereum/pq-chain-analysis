---
id: contract-947e8822-rotate-signer-before-migrating
format: 2
title: Loan signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Loans work until the admin's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  code: bytecode
  code_url: https://etherscan.io/address/0x947e882261c881f4fc64ed97f44061a129dd7ced#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7b05f27419a8add8094b68038179a3218ef598'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setAdmin with a new key before the admin's account moves to real code.
evidence_level: bytecode
checks:
- id: loan-recover
  bytecode: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  has: 6001546001600160a01b031690565b6001600160a01b03166001838f8f8f6040516000815260200160405260405161198c949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa1580156119ae573d6000803e3d6000fd5b5050604051601f1901516001600160a01b03169190911491505060018114611a035760405162461bcd60e51b8152
  says: createLoan reads storage slot 1, calls the precompile with all gas, compares the recovered address with
    it and reverts if different
  for:
  - evidence-1
  - justification
  - what
- id: admin-slot
  storage: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  slot: '0x1'
  is: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: storage slot 1, the address createLoan compares with, holds 0x738c...7229
  for:
  - evidence-1
  - justification
  - what
- id: admin-eoa
  code: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  is: empty
  says: the admin's account has no code at the block
  for:
  - what
- id: no-1271
  selector: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check function
  for:
  - what
- id: set-owner
  bytecode: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  has: 5b6000546001600160a01b03163314
  says: setAdmin requires the caller to equal storage slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  bytecode: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  has: 5b600180546001600160a01b038381166001600160a01b031983168117909355
  says: setAdmin writes the new address into storage slot 1, the admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  slot: '0x0'
  is: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  says: storage slot 0, the owner, holds 0x9b7b...f598
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  is: 569
  says: the owner's account has sent 569 transactions and holds no code
  for:
  - action
  - evidence-2
  - what
- id: set-owner-ok
  call: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  is: ''
  says: setAdmin called by the owner does not revert
  for:
  - action
  - evidence-2
  - justification
- id: set-stranger
  call: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Not owner
  says: setAdmin called by anyone else reverts with Not owner
  for:
  - action
  - evidence-2
  - justification
- id: tx
  tx: '0xb2698f902e70de7385a50e9290c8ad78928e1a239c4d5631b4b09af16f2c4015'
  to: '0x947e882261c881f4fc64ed97f44061a129dd7ced'
  ok: true
  says: a call to this contract succeeded at block 15,145,879
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-947e8822, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: card never says the contract is dormant (last call 2022, none in 90 days); a dormant
    contract must state it; path-closed could not be checked: slot 2 value 1 unexplained'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified loan contract: createLoan recovers the signer with ECDSA and reverts unless it equals
    the admin key in slot 1 (no code today); the owner, an account with a history of transactions, replaces it with
    setAdmin (the old note named the wrong setters registeredOperators/setOperator; the author corrected that);
    holds about 0.55 mUSD-scale dust (0.000545 ETH); a createLoan call succeeded at block 15,145,879 (2022): INFORMATIONAL
    PQ-17 notice, candidate (unverified). Refuter objected only that the card does not say the contract is dormant
    (header shows 0 transactions in 90 days; the evidence dates the last call to 2022) and could not check path-closed
    without source: the same call as ccdea297.'
related: []
---

## What happens

createLoan reverts unless the stored admin key signed the loan. If the admin's account takes real code, its signatures stop counting and createLoan fails; an EIP-7702 delegation keeps working. The admin has no code today, and the owner can replace it with setAdmin.

## Evidence

- [createLoan](https://etherscan.io/address/0x947e882261c881f4fc64ed97f44061a129dd7ced#code) recovers the signer with ECDSA and reverts unless it equals the stored admin.
- [setAdmin](https://etherscan.io/address/0x947e882261c881f4fc64ed97f44061a129dd7ced#code) lets the owner replace the admin key; the owner is an account with a history of transactions.
- [A createLoan call](https://etherscan.io/tx/0xb2698f902e70de7385a50e9290c8ad78928e1a239c4d5631b4b09af16f2c4015) succeeded at block 15,145,879.

## Reviewer notes

### Mechanism

Entry 0x584f5116 (createLoan) jumps to 0x1869: it takes a reentrancy guard, marks the loan hash used, reads storage slot 1 (the admin), recovers the signature over the hash with the ecrecover precompile (all gas forwarded, no code-size branch) and reverts with an Error unless the recovered address equals slot 1. setAdmin (0x704b6c02, body 0x293f) requires caller == slot 0 (owner), a non-zero argument, and writes slot 1. At the block slot 1 is 0x738c...7229 (no code, nonce 44) and slot 0 is 0x9b7b...f598 (no code, nonce 569). The contract holds 0.000545 ETH, with 3 lenders and 7 loans recorded. A second recovery at 0x2bb0 compared with slot 1 sits in the saleLoanOnMarket flow (decompiler lead, not cited).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an admin with code: the code has no isValidSignature(bytes32,bytes) selector and its only STATICCALLs are the recovery and an ownerOf read.
- Ruled out: A fixed gas amount: the recovery is called with GAS (all gas), so the gas increase alone breaks nothing.
- Ruled out: A direct-call path for the admin in createLoan: no caller-equals-admin comparison appears in the function (0x1869 to 0x19d1).
- Ruled out: Dormancy: not established. The dossier shows no call in the last 90 days, which no check here re-runs; the owner could still use it.

### Questions

- Is createLoan still used, and does anything other than the admin's signature gate loan creation? Only event logs would show recent use; no check here reads them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
