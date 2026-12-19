---
id: deoracleizedfeedistributor-3fcd8d9a-rotate-signer-before-migrating
format: 2
title: DeoracleizedFeeDistributor accepts only its operator's or client's key
status: candidate
severity: INFORMATIONAL
justification: Trusts one stored operator key; nothing breaks unless its account takes real code, and the owner can replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3fcd8d9acac042095dfba53f4c40c74d19e2e9d9"
  name: "DeoracleizedFeeDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fcd8d9acac042095dfba53f4c40c74d19e2e9d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x18fb2400e61b623c3fc55b212c9022b44edd1c18"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Change the operator with changeOperator before its account takes real code; a delegated account keeps working.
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

An ERC-4337 account that moves a fee-distribution deposit on the EntryPoint. validateUserOp accepts an operation only when the signature recovers to the operator or client it stores. If the operator's account takes real code, signatures stop recovering; changeOperator replaces the operator first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x3fcd8d9acac042095dfba53f4c40c74d19e2e9d9#code) recovers the signature with ECDSA and accepts only the operator or the client it keeps in storage.
- [changeOperator](https://etherscan.io/address/0x3fcd8d9acac042095dfba53f4c40c74d19e2e9d9#code) writes the operator; only the owner can call it.
- The operator at the block is [0xefc6…e7a7](https://etherscan.io/address/0xefc6b7af05426a5049727349db6c0c28f9b1e7a7), an account with no code, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

validateUserOp (contracts_feeDistributor_Erc4337Account.sol, line 36) reaches _validateSignature (same file, line 71), which recovers the signature on line 77 and accepts it on lines 79-82 only when the recovered address equals operator() or client(). Both are stored values: changeOperator (contracts_access_OwnableWithOperator.sol, line 79) writes the operator, and only the owner may call it. At the block operator() returns 0xefc6b7af05426a5049727349db6c0c28f9b1e7a7 and client() returns address(0), so the live trusted key is the operator's. The account holds no ERC-1271 isValidSignature. Under EIP-8151 the recovery returns no address once the operator's account takes real code, so its signatures are refused and the account can no longer move its deposit; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The validateUserOp selector of the v0.6 UserOperation shape is in the deployed code.
- The operator was read on chain at the block with operator() and its code was read with eth_getCode.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
