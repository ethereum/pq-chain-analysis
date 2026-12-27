---
id: predepositguarantee-7b49b203-eip2537-preconf
format: 2
title: Lido's PredepositGuarantee gates predeposits on the BLS-era deposit format
status: confirmed
severity: LOW
justification: 'The predeposit path checks a BLS deposit signature; at the post-quantum fork deposits stop being signed. Lido upgrades.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd"
  name:
  project: lido
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd#code
  proxy_of: "0x85cbc70d06cfd02d176c7e8474636cf9fca414ea"
  copies: 2
  family: '0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8'
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Ship a post-quantum predeposit path before the fork; until then keep validator onboarding out of the last weeks.
evidence_level: bytecode
checks:
- id: deposit-sig
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 274
  has: BLS12_381.verifyDepositMessage(
  says: the predeposit path checks the deposit message's BLS12-381 signature
  for: [what, evidence-1, justification, action]
- id: avoid-burn
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 436
  has: // checking BLS signature to avoid burning the predeposit
  says: the check exists so a bad deposit does not burn the 1-ETH predeposit
  for: [what, notes]
- id: domain
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 159
  has: DEPOSIT_DOMAIN = BLS12_381.computeDepositDomain(_genesisForkVersion);
  says: the signature domain is the consensus layer's BLS deposit domain
  for: [what, justification, evidence-2]
- id: beacon-proof
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 257
  has: function validatePubKeyWCProof(ValidatorWitness calldata _witness, bytes32 _withdrawalCredentials) external view {
  says: the contract also proves a validator's pubkey and withdrawal credentials against a beacon block root
  for: [notes]
- id: pairing-precompile
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: BLS.sol
  line: 92
  has: address internal constant BLS12_PAIRING_CHECK = 0x000000000000000000000000000000000000000F;
  says: the signature check runs on the EIP-2537 pairing precompile 0x0f
  for: [what, evidence-1]
- id: balance-zero
  call: "0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd"
  data: '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a bare call to the proxy reverts, and it holds no ETH at the block
  for: [notes]
- id: team
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 Lido'
  says: the source carries Lido's copyright, and the storage names Lido.Vaults.PredepositGuarantee
  for: [project]
- id: proxy-admin
  call: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  fn: implementation()(address)
  is: "0x3a93c17fc82cc33420d1809dda9fb715cc89dd37"
  says: the proxy's admin is itself an upgradeable Lido app proxy
  for: [justification, notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000085cbc70d06cfd02d176c7e8474636cf9fca414ea"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000da24b1fa8a453f5b720c15891dbfbd3b1402592c"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, notes, what]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "cf6db9fd54dc8d5424fccd6ef60a8dda3e3686c0d4e4a0d13ebdba4215cb2065"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: family is the hash of the implementation code 0x85cbc70d; the list's two proxies run it; the census's other three accounts are the implementations, not addresses in use."
  claims: "9765d2ff70f80e58d5d6994e6c1a1f2d180ee9133588d4046503cf0c65fb3041"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "cbc863ebd6a0103c20e2870903992af4436b7a48204ac137a229b0727a63449a"
related:
- predepositguarantee-7b49b203-bls-deposit-signature
---

## What happens

Lido's stVaults onboard validators with a guarantee here: the 1-ETH predeposit goes to the beacon chain only after the contract checks the deposit message's BLS12-381 signature with the EIP-2537 precompiles. At the post-quantum fork deposits stop being signed and the path stops, until Lido upgrades.

## Evidence

- The [predeposit](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) checks the deposit message's BLS12-381 signature through the pairing precompile, to avoid burning the predeposit.
- The signature [domain](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) is computed from the consensus layer's genesis fork version.

## Reviewer notes

### Mechanism

`predeposit` (line 396) locks the node operator's guarantee, then for each validator checks the deposit signature (`verifyDepositMessage`, line 437, through `BLS12_381.verifyDepositMessage` in contracts/common/lib/BLS.sol, which runs MAP_FP2_TO_G2 0x11 and PAIRING 0x0f with the domain from `computeDepositDomain(genesisForkVersion)`, line 159) and marks the validator PREDEPOSITED before sending the deposit to the beacon chain. `validatePubKeyWCProof` (line 263) proves a validator's pubkey and withdrawal credentials against an EIP-4788 beacon block root. At the post-quantum fork both die: deposits are no longer signed (EIP-8530 replaces BLS with XMSS and drops deposit signatures), and validator records change from eight BLS-era fields.

### Checks

- Etherscan shows source for 0x85cbc70d06cfd02d176c7e8474636cf9fca414ea only as a Similar Match of 0xda24b1fa8a453f5b720c15891dbfbd3b1402592c, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,438,999: 2,497 bytes (OssifiableProxy); implementation 0x85cbc70d…14ea; admin 0x3e40d73e…9c8c, itself an upgradeable Lido app proxy (implementation() 0x3a93c17f…dd37).
- The proxy holds no ETH at the block; guarantor balances flow through it only when the vault families use it.
- Copies: the curve census counts 5 accounts running this implementation code (studies/curve-precompile-census, code 5f27e621…) and 2 accounts running an earlier PredepositGuarantee code (0xe7871719… is one, code a0d7dc31…); Blockscout lists three verified PredepositGuarantee deployments (0x85cbc70d, 0xda24b1fa, 0xe7871719). This entry covers the proxy the census example points at; the sibling deployments run the same check.
- Team: the source tree is Lido's (lido-dao contracts, `OssifiableProxy`, stVaults naming); the deployment admin chain sits under Lido's app proxies.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999; filed as a candidate, LOW (the fork breaks the path; a live upgrade path fixes it).
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-25: a BLS deposit signature and beacon-record checks, not a committee of its own) and LOW rating re-judged against the breaks-at-activation rubric (the proxy admin is a live Lido app proxy, so an upgrade fixes it; impact stays liveness — the contract holds no ETH at the block).
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
