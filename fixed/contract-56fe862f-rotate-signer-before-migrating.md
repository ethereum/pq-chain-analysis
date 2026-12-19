---
id: contract-56fe862f-rotate-signer-before-migrating
format: 2
title: Loan market's admin key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the admin key's account takes real code; the owner can set a new admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  code: bytecode
  code_url: https://etherscan.io/address/0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7b05f27419a8add8094b68038179a3218ef598'
value:
  usd: 812
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new admin with setAdmin before the current admin account moves to real code.
evidence_level: bytecode
checks:
- id: recover-admin
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 5afa1580156131a4573d6000803e3d6000fd5b50505060206040510351905060006131c46001546001
  says: the ecrecover call gets all gas and its result is compared with the address in storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: sale
  selector: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  fn: saleLoanOnMarket(uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed sale function
  for:
  - what
- id: admin
  call: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  fn: admin()(address)
  is: '0x738C30758b22bCe4EE64d4dd2dc9f0dcCd097229'
  says: the stored admin is set
  for:
  - what
- id: admin-slot
  storage: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  slot: '0x1'
  is: '0x000000000000000000000000738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: slot 1 holds the admin
  for:
  - notes
- id: admin-eoa
  code: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  is: empty
  says: the admin account has no code at the block
  for:
  - what
- id: set-admin
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 5b600180546001600160a01b038381166001600160a01b031983168117909355
  says: setAdmin writes the new admin into slot 1
  for:
  - action
  - evidence-1
  - justification
- id: set-admin-sel
  selector: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  fn: setAdmin(address)
  says: the code has setAdmin
  for:
  - notes
- id: owner-guard
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 5b6000546001600160a01b03163314612f4d
  says: setAdmin requires the caller to be the owner in slot 0
  for:
  - action
  - justification
- id: owner
  call: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  fn: owner()(address)
  is: '0x9b7b05F27419A8ADD8094B68038179a3218eF598'
  says: the owner is set
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  min: 569
  says: the owner account has sent transactions
  for:
  - notes
- id: no-proxy
  storage: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: not an EIP-1967 proxy
  for:
  - notes
- id: no-1271
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: loan-sel
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 63584f5116
  says: the dispatcher has selector 0x584f5116, the signed loan-creation function
  for:
  - what
- id: second-admin
  bytecode: '0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8'
  has: 6000611f9e6001546001600160a01b031690565b6001600160a01b03166001838f8f8f60405160008152602001604052604051611fe3949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa158015612005573d6000803e3d6000fd5b5050604051601f1901516001600160a01b03169190911491505060018114
  says: a second path loads the admin from slot 1, recovers a signature with all gas and compares the two
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56fe862f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the admin''s signature also gates loan creation (0x584f5116), not only the loan sale.
    The card should say that new loans and loan sales both stop if the admin account takes real code (the card was
    edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified loan market (read from bytecode and a decompile): a loan sale and a second signed
    function (0x584f5116) each need an ECDSA signature recovering the admin stored in slot 1, a key account; no
    ERC-1271. The owner, a live key account, replaces the admin with setAdmin. Re-rated from LOW to INFORMATIONAL
    PQ-17; stays a candidate on unverified code. The refuter''s objection is taken: the card now names the second
    signed function, with a bytecode check that it compares with the admin.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run bytecode, storage and call checks back every claim: both signed paths recover a signature and compare it with the admin in slot 1, and the owner in slot 0 can replace that admin with setAdmin. Rating it an INFORMATIONAL PQ-17 migration notice with liveness impact and a rotate-first action follows the rules."
  claims: "dc9cd430c1adf51689fb4c3c811beb272c651700654f955a498212a621b50d86"
related: []
---

## What happens

This loan market accepts a loan sale, and a second signed function (selector 0x584f5116), only with a signature that recovers to its stored admin. If the admin account takes real code, that signature stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x56fe862ffc0b0a679ceab5fb2c19b93ccad559d8#code) compares the recovered signer with the stored admin, which setAdmin can replace.

## Reviewer notes

### Mechanism

saleLoanOnMarket (selector 0x7e109c75) recovers a signature with the ecrecover precompile (forwarding all gas) and compares the result with storage slot 1, which admin() returns. setAdmin (0x704b6c02) requires the caller to equal slot 0 (owner, an account without code at the block) and writes the new admin into slot 1. A second recovery path (selector 0x584f5116) also exists in the code; the decompiler reads it as compared with the admin too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: no call to isValidSignature selector found beside the recovery
- Ruled out: a proxy: the EIP-1967 implementation slot is empty
- Ruled out: a fixed gas for the recovery: the staticcall forwards GAS

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
