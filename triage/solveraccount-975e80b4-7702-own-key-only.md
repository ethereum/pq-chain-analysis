---
id: solveraccount-975e80b4-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: candidate
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x975e80b476cb1d4cd06c292ce36898f2be4159ea"
  name: "SolverAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x975e80b476cb1d4cd06c292ce36898f2be4159ea#code
  proxy_of:
  copies: 6
  family: fd470112c8aa31f6d4563b24ac54c493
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
action: "Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address."
evidence_level: source
checks:
- id: own-key
  source: "0x975e80b476cb1d4cd06c292ce36898f2be4159ea"
  file: "src/apps/intentsv2/SolverAccount.sol"
  line: 129
  has: "return ECDSA.recover(hash, signature) == address(this);"
  says: "the account accepts only its own key"
  for: [what, evidence-1, justification]
- id: validate-entry
  source: "0x975e80b476cb1d4cd06c292ce36898f2be4159ea"
  file: "src/apps/intentsv2/SolverAccount.sol"
  line: 78
  has: "function validateUserOp(PackedUserOperation calldata op, bytes32 userOpHash, uint256 missingAccountFunds)"
  says: "validateUserOp is the ERC-4337 entry point that reaches the same check"
  for: [what, evidence-2]
- id: account-code
  code: "0x975e80b476cb1d4cd06c292ce36898f2be4159ea"
  is: contract
  bytes: 2753
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ERC-4337 account logic for an EIP-7702 solver account: validateUserOp and ERC-1271 accept a signature only when ECDSA.recover equals address(this), the account's own address. As a delegation it keeps working; if the account takes this logic as real code, its signatures stop counting.

## Evidence

- [SolverAccount.sol](https://etherscan.io/address/0x975e80b476cb1d4cd06c292ce36898f2be4159ea#code) returns true only when ECDSA.recover(hash, signature) equals address(this) (line 129).
- [validateUserOp](https://etherscan.io/address/0x975e80b476cb1d4cd06c292ce36898f2be4159ea#code) sends a 65-byte signature through the standard validation, which reaches the same check (lines 78-85).

## Reviewer notes

### Mechanism

src/apps/intentsv2/SolverAccount.sol line 129 returns ECDSA.recover(hash, signature) == address(this) in _rawSignatureValidation. validateUserOp (line 78) sends a 65-byte signature through super.validateUserOp, which reaches that check; the longer-signature path (lines 87-109) validates the solver signature through _rawSignatureValidation as well. No stored key stands beside the comparison. Under EIP-8151 the recovery returns no address for an account with real code, so the signatures stop counting; as an EIP-7702 delegation the account is exempt and keeps working. The account holds no value at the block.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
