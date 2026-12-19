---
id: eip7702statelessdelegator-85695d1f-7702-own-key-only
format: 2
title: EIP7702StatelessDeleGator accepts only the account's own key
status: candidate
severity: INFORMATIONAL
justification: Its ERC-4337 and ERC-1271 checks recover only to the account itself; taking real code stops those signatures.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x85695d1fa68ad0096f9115ae5763b54be3e463e1"
  name: "EIP7702StatelessDeleGator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address.
evidence_level: source
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Delegation-framework account logic that validates a user operation or an ERC-1271 signature only when it recovers to the account itself. As a 7702 delegation it keeps working; if the account takes this logic as real code, its own signatures stop counting and nothing it holds moves.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code) returns the ERC-1271 magic value only when ECDSA.recover equals address(this).
- [validateUserOp](https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code) validates the operation through the same check, so an operation needs the account's own signature.

## Reviewer notes

### Mechanism

validateUserOp (lib_delegation-framework_src_EIP7702_EIP7702DeleGatorCore.sol, line 287) calls _validateUserOpSignature (line 534) with the typed operation hash, which calls _isValidSignature (line 539). The Stateless variant overrides it (lib_delegation-framework_src_EIP7702_EIP7702StatelessDeleGator.sol, line 54): line 55 returns the ERC-1271 magic value only when ECDSA.recover(_hash, _signature) equals address(this), and the fallback is a failure. The ERC-1271 isValidSignature (DeleGatorCore, line 307) uses the same override. No stored key stands beside the comparison, so the code accepts only the key at the address it runs at. Under EIP-8151 the recovery returns no address for an account with real code, so the signatures stop counting; as an EIP-7702 delegation it is exempt and keeps working.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy; value 0.
- The address runs its own 9,109 bytes of account logic at the block (eth_getCode).
- The validateUserOp selector of the v0.7 PackedUserOperation shape is in the deployed code.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
