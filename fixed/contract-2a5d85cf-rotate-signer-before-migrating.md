---
id: contract-2a5d85cf-rotate-signer-before-migrating
format: 2
title: Claim signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; the owner can set a new signer, so nothing is
  locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 269
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec-load
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 6000600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16
  says: the signature check loads the stored signer from slot 1
  for:
  - evidence-1
  - justification
  - what
- id: ecrec-staticcall
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 5b6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL that forwards all remaining gas (GAS before STATICCALL)
  for:
  - evidence-1
- id: ecrec-cmp
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: err-sig
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 5369676e20766572696669636174696f6e206572726f72
  says: a mismatch reverts with 'Sign verification error'
  for:
  - evidence-1
  - what
- id: pay-caller
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 60003373ffffffffffffffffffffffffffffffffffffffff168760405161025c90610aa0565b60006040518083038185875af1
  says: the claim sends the amount argument in ETH to msg.sender
  for:
  - what
- id: sel-setsigner
  selector: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  fn: setSigner(address)
  says: setSigner is an entry point
  for:
  - evidence-2
- id: no-1271
  selector: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry point
  for:
  - what
- id: setter-guard
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 5b60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: setSigner compares msg.sender with the address in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 5b80600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSigner writes the new address into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: err-owner
  bytecode: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  has: 596f75206d757374206265206f776e657220746f20736574207369676e6572
  says: a caller other than the owner gets 'You must be owner to set signer'
  for:
  - evidence-2
- id: not-owner
  call: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: You must be owner to set signer
  says: setSigner from another address reverts
  for:
  - evidence-2
- id: owner-ok
  call: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  is: 0x
  says: setSigner from the owner succeeds at the block
  for:
  - action
  - justification
- id: owner-slot
  storage: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  slot: 0
  is: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  says: the owner is 0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e
  for:
  - action
  - what
- id: owner-code
  code: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  is: empty
  says: the owner account has no code
  for:
  - justification
- id: owner-nonce
  nonce: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  is: 160
  says: the owner account has sent 160 transactions
  for:
  - justification
- id: signer-slot
  storage: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  slot: 1
  is: '0xde887814d9768b3d96ee897edb2a359412dd1964'
  says: the stored signer is 0xde887814d9768b3d96ee897edb2a359412dd1964
  for:
  - what
- id: signer-code
  code: '0xde887814d9768b3d96ee897edb2a359412dd1964'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xde887814d9768b3d96ee897edb2a359412dd1964'
  is: 81
  says: the signer account has sent 81 transactions
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  is: '149255033848727910'
  says: the contract holds about 0.149 ETH
  for:
  - what
- id: claim-tx
  tx: '0x53444a92a246dbd14b86c8aa5ffff645cb0240faa01a579ef21ec4792ea876ca'
  to: '0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a5d85cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified contract paying ETH on claims signed by one stored key, which the owner (a live
    key) replaces with setSigner: INFORMATIONAL under PQ-17 (was LOW). Bytecode, so a candidate. Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with slot-1 signer and owner-only setSigner writing slot 1; owner call succeeds at the block; only four selectors, no ERC-1271 or withdrawal."
  claims: "76320acb09be0d0091c48314fb28d7381aab4c60c9d79c1132dbe3e6ca4990fc"
related: []
---

## What happens

This contract pays the ETH it holds to a caller who presents a claim signed by one key kept in its storage. If that key's account moves to real code, claims are refused; an EIP-7702 delegation keeps working. The owner can set a new key.

## Evidence

- [The bytecode](https://etherscan.io/address/0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66#code) recovers the claim's signer with ecrecover and compares it with the key in storage slot 1.
- [The bytecode](https://etherscan.io/address/0x2a5d85cf9bca3dc954a2298c657af2f8e51f6d66#code) lets only the owner in slot 0 replace that key with setSigner.

## Reviewer notes

### Mechanism

Unverified code with four entry points. Selector 0x4553e425 (amount, id string, deadline, v, r, s, string) hashes its arguments with msg.sender, then the internal check at 0x54b loads the address in slot 1, calls the ecrecover precompile with STATICCALL forwarding all remaining gas, and compares the result with slot 1 ('Sign verification error' on mismatch). It then requires the deadline not passed ('Transaction has expired'), a per-id flag in mapping slot 2 unset ('already been completed'), sends the amount in ETH to msg.sender with all gas ('Failed to send coins'), sets the flag and emits an event. Selector 0x6c19e783 is setSigner(address): it requires msg.sender == slot 0 ('You must be owner to set signer') and writes slot 1. Selector 0x60e715dc is a payable deposit that forwards msg.value to the contract itself and logs tx.origin. Selector 0xbcec5131 is a view of the same signature check. At the block slot 0 (owner) is 0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e, an account without code with nonce 160, and slot 1 (signer) is 0xde887814d9768b3d96ee897edb2a359412dd1964, an account without code with nonce 81. An eth_call of setSigner from the owner succeeds at the block; from another address it reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has only four selectors, and isValidSignature (0x1626ba7e) is absent.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so nothing fails under the change with nobody migrating.
- Ruled out: a signature others rely on that is checked later: every claim carries a deadline, and the owner can void all outstanding claims at any time by replacing the signer without migrating, so migrating adds nothing; this is a notice.
- Ruled out: a path out of the ETH without a signature: no owner withdrawal exists; the deposit function sends value only to the contract itself.
- Ruled out: a dormant or closed path: the signer is set and the owner is an account without code with a live nonce, so claims can be accepted at the block. The study's tables show no calls in the 90 days to the block and the last recovery at block 16,456,921; this is a lead not re-checked here (log reads are limited).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
