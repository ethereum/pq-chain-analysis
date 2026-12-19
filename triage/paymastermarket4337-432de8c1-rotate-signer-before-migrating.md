---
id: paymastermarket4337-432de8c1-rotate-signer-before-migrating
format: 2
title: PaymasterMarket4337 accepts only each campaign's signer key
status: candidate
severity: INFORMATIONAL
justification: Sponsorship needs a signature from the stored campaign signer; it stops working if that account takes real code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x432de8c137b03588ae7ca36891658faa63f4aca5"
  name: "PaymasterMarket4337"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x432de8c137b03588ae7ca36891658faa63f4aca5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc6884508fec39349a8d3e5a0ff7d133c877e5a75"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Create replacement campaigns with new signer keys before a campaign signer's account takes real code.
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

A sponsorship paymaster: it pays gas for operations that carry a signed authorization for one of its campaigns. validatePaymasterUserOp accepts an operation only when the signature recovers to the campaign's stored signer. If that signer's account takes real code, the campaign stops sponsoring.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x432de8c137b03588ae7ca36891658faa63f4aca5#code) recovers a signature over the sponsorship authorization and refuses it unless it recovers to campaign.signer.
- The campaign and its signer are read from the [GasBudgetVault](https://etherscan.io/address/0x432de8c137b03588ae7ca36891658faa63f4aca5#code) the paymaster points at, with campaignOf.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (src_PaymasterMarket4337.sol, line 122) reads the campaign id from the paymaster data, loads the campaign from the vault with campaignOf (line 137), recovers the signature over the authorization hash on line 152, and refuses the operation on line 153 unless the recovered address equals campaign.signer, a stored value in the vault contract. A campaign is created with its signer, so the signer is replaceable only by creating a new campaign. At the block neither canonical EntryPoint holds a deposit for the paymaster; it serves a custom EntryPoint at 0x4337084d9e255ff0702461cf8895ce9e3b5ff108. Under EIP-8151 the recovery returns no address once a campaign signer's account takes real code, so that campaign's sponsorships fail for its users.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy; value 0.
- The validatePaymasterUserOp selector of the v0.7 PackedUserOperation shape is in the deployed code.
- balanceOf on both canonical EntryPoints returns 0 for the paymaster at the block.

### Questions

- Whether any campaign is active at the block: the campaign state lives in the vault contract and was not read, so the live signer keys are not known.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
