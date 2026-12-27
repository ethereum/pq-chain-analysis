---
id: paymastermarket4337-432de8c1-rotate-signer-before-migrating
format: 2
title: PaymasterMarket4337 accepts only each campaign's signer key
status: confirmed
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
unfixed: no-vouch
action: Create replacement campaigns with new signer keys before a campaign signer's account takes real code.
evidence_level: source
checks:
- id: entry
  selector: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the paymaster has the v0.7 ERC-4337 entry validatePaymasterUserOp
  for:
  - what
  - evidence-1
- id: ep
  call: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: it serves the canonical EntryPoint v0.8
  for:
  - what
  - notes
- id: only-ep
  source: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  file: src/PaymasterMarket4337.sol
  line: 126
  has: if (msg.sender != address(entryPoint)) revert Unauthorized();
  says: only the EntryPoint runs the validation, during a bundler's validation phase
  for:
  - what
  - justification
- id: rec
  source: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  file: src/PaymasterMarket4337.sol
  lines:
  - 152
  - 153
  has: recovered != campaign.signer
  says: an operation is sponsored only when the signature recovers the campaign's stored signer
  for:
  - what
  - evidence-1
  - justification
  - action
- id: vault
  call: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  fn: vault()(address)
  is: '0x429e32b897274432601cbf38383883b835d8c994'
  says: the campaigns and their signers live in the GasBudgetVault at 0x429e32b897274432601cbf38383883b835d8c994
  for:
  - evidence-2
  - notes
- id: open
  source: '0x429e32b897274432601cbf38383883b835d8c994'
  file: src/GasBudgetVault.sol
  line: 57
  has: signer.code.length != 0
  says: a campaign opens only with a signer that has no code; the signer is set when the campaign opens
  for:
  - evidence-2
  - action
- id: back
  source: '0x429e32b897274432601cbf38383883b835d8c994'
  file: src/GasBudgetVault.sol
  line: 129
  has: msg.sender != item.sponsor || !item.active || block.timestamp < item.expiresAt
  says: the sponsor takes an expired campaign's budget back by its own call, with no signature
  for:
  - notes
- id: signer-set-once
  source: '0x429e32b897274432601cbf38383883b835d8c994'
  file: src/GasBudgetVault.sol
  line: 63
  has: 'signer: signer,'
  says: a campaign's signer is stored only when the campaign opens
  for:
  - notes
- id: vault-owner-renounced
  call: '0x429e32b897274432601cbf38383883b835d8c994'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the vault has no owner at the block
  for:
  - notes
- id: no-setter-vault
  selector: '0x429e32b897274432601cbf38383883b835d8c994'
  fn: setSigner(bytes32,address)
  absent: true
  says: the vault has no setSigner
  for:
  - notes
- id: no-setter-paymaster
  selector: '0x432de8c137b03588ae7ca36891658faa63f4aca5'
  fn: setSigner(bytes32,address)
  absent: true
  says: the paymaster has no setSigner
  for:
  - notes
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp sponsors only when the recovery equals the campaign signer (PaymasterMarket4337.sol:152-153), run by EntryPoint v0.8 in validation (:126), so no-vouch; the vault fixes a code-free signer at opening (GasBudgetVault.sol:57) and withdrawExpired needs no signature (:129)"
  claims: "45e3e03cf89770280871857bfc12e1935d71b37c33685878bc650aeb7c4c4487"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed no-vouch holds: a campaign's signer is stored only in openCampaign, the vault owner is renounced, no setSigner exists, and a paymaster verifier is not the sender."
  claims: "fa8cc6be75a66558de38ec6a082b40359d3c1fe7f460018da7da3218d7339d87"
related: []
---

## What happens

A sponsorship paymaster: it pays gas for an operation only when its authorization recovers the campaign's stored signer. The check runs in the bundler's validation, where that signer's code cannot run first, so no vouch can be set; a signer with code stops its campaign.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x432de8c137b03588ae7ca36891658faa63f4aca5#code) sponsors an operation only when the signature recovers `campaign.signer`.
- [The GasBudgetVault](https://etherscan.io/address/0x429e32b897274432601cbf38383883b835d8c994#code) sets each campaign's signer when it opens, and only to an account without code.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (src/PaymasterMarket4337.sol, line 122) accepts only the EntryPoint as caller (line 126), loads the campaign from the vault with campaignOf (line 141), recovers the authorization (line 152) and fails validation unless the result equals campaign.signer (line 153). The paymaster serves the canonical EntryPoint v0.8, 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, and its vault is 0x429e32b897274432601cbf38383883b835d8c994. openCampaign (GasBudgetVault.sol, lines 47-58) fixes the signer when a campaign opens and refuses a signer with code; no function changes it. The recovery runs in validation, where the signer is not the sender and its own code cannot run before it, so the amended EIP-8151's vouch cannot help (`no-vouch`). Nothing locks: the sponsor takes an expired campaign's budget back with withdrawExpired, a caller check with no signature (line 129). A campaign whose signer takes real code only stops sponsoring.

### Checks

- Header facts: this address alone, at block 26,660,000; value 0.
- entryPoint() and vault() read on chain at the block.
- The vault's verified source is the same GasBudgetVault.sol as the file in the paymaster's verified bundle.
- Which campaigns are open at the block was not read; the rating does not depend on it.
- Ruled out: a second way to sponsor without the signer: every successful validation passes line 153.
- Ruled out: funds locked: withdrawExpired needs only the sponsor's own call.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: confirmed on a second reading (#3688): the EntryPoint is the canonical v0.8, and `unfixed: no-vouch`.
- 2026-12-27: stays unfixed: no-vouch under the census session ruling of 2026-12-27 (#5704): a campaign's signer is fixed when it opens and nothing replaces it.
