---
id: contract-83f6e19f-signed-shortcut-lost
format: 2
title: Test token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops only for a holder that moves to real code; approve from the account still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  code: bytecode
  code_url: https://etherscan.io/address/0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve spenders with approve from the account itself, not permit, once the account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  fn: name()(string)
  is: Agent Wallet Test Token
  says: the token's name is Agent Wallet Test Token
  for:
  - what
- id: symbol
  call: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  fn: symbol()(string)
  is: AWTT
  says: the token's symbol is AWTT
  for:
  - what
- id: permit-sel
  selector: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-sel
  selector: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: permit-call
  bytecode: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: permit-cmp
  bytecode: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  has: 8116158015906105d757508a6001600160a01b0316816001600160a01b0316145b61061757
  says: the recovered address must be non-zero and equal to the owner argument, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  has: 70494e56414c49445f5349474e4154555245
  says: the revert reason is INVALID_SIGNATURE
  for:
  - evidence-1
- id: approve-code
  bytecode: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  has: 5b335f8181526002602090815260408083206001600160a01b0387168085529252808320859055
  says: approve writes allowance[msg.sender][spender] in the allowance mapping (slot 2) with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb81a1ca936201f7ae8a15d7bf55edf57dfbcdbf8a70cdc56b0b462ffbc244e792a5c690246aa024ce7418f2ecd475a595034466b10c87026ef2c1c5f54a38cb3'
  is: 0x
  says: a permit signed with ECDSA by its owner's key (a public test key) is accepted today
  for:
  - what
- id: permit-reject
  call: '0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb81a1ca936201f7ae8a15d7bf55edf57dfbcdbf8a70cdc56b0b462ffbc244e792a5c690246aa024ce7418f2ecd475a595034466b10c87026ef2c1c5f54a38cb3'
  reverts_with: INVALID_SIGNATURE
  says: the same signature with another owner named is refused
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-83f6e19f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-20 Agent Wallet Test Token (AWTT, supply 1,000,000): permit recovers the signer
    with ECDSA through the precompile with all gas and accepts only the owner, with no ERC-1271 path; approve stays
    open directly. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed.
    Kept as a candidate: bytecode evidence, and who holds the supply is open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ce1a5b20a36e292b12db4419dab88552b9148237dfe0cf6fe1312ccad56ab34f"
related: []
---

## What happens

This test token lets a holder approve a spender by ECDSA-signed permit or by calling approve. Permit accepts only a signer that recovers to the owner. A holder whose account takes real code loses permit; approve keeps working, as does an EIP-7702 delegation.

## Evidence

- The [contract code](https://etherscan.io/address/0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264#code) is unverified; its permit reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [contract](https://etherscan.io/address/0x83f6e19ffc1edd0672d52bfa8b5b3a2cdea4e264#code) has approve, which sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Unverified 2,344-byte ERC-20 (solmate-style). permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments nonces[owner] (slot 3), builds the EIP-712 digest with the constant PERMIT_TYPEHASH and a constant domain separator, and calls the ecrecover precompile (address 1) forwarding all gas. It requires the result to be non-zero and equal to the owner argument, else reverts INVALID_SIGNATURE, then writes allowance[owner][spender] (slot 2). approve (0x095ea7b3) writes allowance[msg.sender][spender] in the same slot with no signature. The dispatcher has only the ERC-20 functions, permit, nonces, DOMAIN_SEPARATOR, PERMIT_TYPEHASH and INITIAL_SUPPLY: no owner, mint, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature another party holds and relies on: a permit is used once, when submitted; the holder can always set the allowance with approve, so this is a notice, not a rated finding.
- Ruled out: a proxy or upgrade path: the scaffold reads it as not upgradeable and the code has no delegatecall.

### Questions

- Who holds the 1,000,000 AWTT supply (the deployer alone, or other users)? Only Transfer logs show it, so whose money it is stays unestablished.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
