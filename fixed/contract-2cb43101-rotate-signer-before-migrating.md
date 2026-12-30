---
id: contract-2cb43101-rotate-signer-before-migrating
format: 2
title: "UCD ratio reports stop if the reporter key's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Each report must recover to the stored backing key; only the admin module rotates it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  name: "BackingOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2cb431010e2b2254312693f70f349a4cc8f9f7ba#code
  proxy_of: "0x304b12e592fa96beda4342a34016576102b7aae0"
  copies: 1
  family: "0xd8e9cd28cbc242c605494f67acc43c94c3b7841831f33e81c7c120fc116fcdeb"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the report signer by an admin-module upgrade before its account takes real code; keep reports fresh."
evidence_level: "source"
checks:
- id: report-recover
  source: "0x304b12e592fa96beda4342a34016576102b7aae0"
  file: "src/vaults/BackingOracle.sol"
  lines: [172, 178]
  has: "if (err != ECDSA.RecoverError.NoError || recovered != want) revert InvalidSignature();"
  says: a report's signature must recover to the stored backingSigner
  for: [what, evidence-1]
- id: rotate
  source: "0x304b12e592fa96beda4342a34016576102b7aae0"
  file: "src/vaults/BackingOracle.sol"
  lines: [269, 274]
  has: "function setBackingSigner(address newSigner) external onlyAdminModule {"
  says: only the admin module rotates the signing key
  for: [justification, action, evidence-3]
- id: signer
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  data: "0x2c55eca5"
  is: "0x000000000000000000000000d054a75dd3a5e1071f6012e4d0aa7fe056389493"
  says: the stored report signer at the block
  for: [what, evidence-1]
- id: storage
  storage: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  slot: "0x01"
  is: "0x000000000000000000000000d054a75dd3a5e1071f6012e4d0aa7fe056389493"
  says: slot 1 holds the report signer the recovered address is compared against
  for: [what, evidence-1]
- id: signer-code
  code: "0xd054a75dd3a5e1071f6012e4d0aa7fe056389493"
  is: empty
  says: the report signer is a plain key
  for: [justification]
- id: healthy
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  fn: healthy()(bool)
  is: "true"
  says: the ratio is fresh at the block
  for: [what, evidence-2]
- id: maxage
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  fn: maxAge()(uint256)
  is: "129600"
  says: a report older than 36 hours makes healthy() false
  for: [what, evidence-2]
- id: tampered
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  data: "0x899f9218000000000000000000000000000000000000000000000000000000000025888800000000000000000000000000000000000000000000000000000415b02d19900000000000000000000000000000000000000000000000256bb2b9afd46500000000000000000000000000000000000000000000000000000000000000003e83000000000000000000000000000000000000000000000000000000006b154fcb0000000000000000000000000000000000000000000000000000000001957127000000000000000000016f4c821d36f0a216dfe957fa4c27c624956cd3de598bd913d6252afcc953e4180de716a95c22baf7f3222649a96c19f3e60dde9a54d1000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041958d3513654073369b4f453d1be1bdd4287ad5d1535d14a38916a10bd31b8cc00c92c03a63a9ef4e61ef613c1906c907cddd0829729ca1b18814d837799c52ad1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x010adee2823d71c5745b5f818047ea0cb5a3cc87"
  reverts_with: "0x8baa579f"
  says: a report with a tampered signature reverts InvalidSignature
  for: [what, evidence-1]
- id: report-tx
  tx: "0xced3795bf30723f977ba21b2bee53a47a4671c40cb8672217bd1c3758680acd0"
  ok: true
  says: a real report carries the signed calldata to this address
  for: [evidence-1]
- id: domain-const
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  data: "0x1b3311a4"
  is: "0x90959b1f232f8461efb37ca13e152112ce090b7e6d877b0384e11237ad6662ad"
  says: the contract's EIP-712 domain constant (getter 0x1b3311a4)
  for: [what]
- id: admin-module
  call: "0x2cb431010e2b2254312693f70f349a4cc8f9f7ba"
  fn: adminModule()(address)
  is: "0x0023b71b586795ee5fa4e83e384345c1ec8bb946"
  says: upgrades run through the admin module
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a report must recover to the stored backingSigner (slot 1, getter agrees), a tampered report reverts InvalidSignature, and setBackingSigner runs only from the admin module."
  claims: "14429a295a72ffb250de4a546cd03a0c58d9e5044e59b928deb3c6e07f7c1af8"
---

## What happens

This GVNR Diamond Hands oracle stores the BTC-to-UCD collateral ratio; every report carries a signature that must recover to the stored backing key, which only the admin module can rotate. If that key's account takes real code, reports stop and the health flag goes stale after 36 hours.

## Evidence

- [report](https://etherscan.io/address/0x304b12e592fa96beda4342a34016576102b7aae0#code) requires the signature to recover to the stored backingSigner; a tampered signature reverts InvalidSignature.
- [A real report](https://etherscan.io/tx/0xced3795bf30723f977ba21b2bee53a47a4671c40cb8672217bd1c3758680acd0) carries the signed calldata; [healthy](https://etherscan.io/address/0x2cb431010e2b2254312693f70f349a4cc8f9f7ba#readContract) reads true only within 36 hours of it.
- [setBackingSigner](https://etherscan.io/address/0x304b12e592fa96beda4342a34016576102b7aae0#code) runs only from the admin module.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of BackingOracle, the GVNR Diamond Hands contract that stores the ratio of BTC collateral to UCD supply. report (BackingOracle.sol, line 172) takes the report fields and a 65-byte signature, recovers it over the report's EIP-712 digest and requires the recovered address to equal the stored backingSigner (lines 173-178), which sits in slot 1 and is the backing-attestation key. setBackingSigner rotates it, and runs only from the admin module (line 269), whose own operations are signed. healthy() reads true only while the last report is younger than maxAge, 36 hours (lines 201-206). Under EIP-8151 the PKP key's account taking real code stops every report from verifying; the ratio goes stale and healthy() turns false after 36 hours, until the admin module rotates the key.

### Checks

- The team that has to act, read from its own documentation only (docs.gvnr.xyz for UCD/Diamond Hands, docs.tplus.cx for the deposit vault), is named on the task, not on the card.
- Header facts at block 26,590,000; row 205 of the post-snapshot proxy rows (#524, task #559), family `0xd8e9cd28`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: confirmed; the justification said no function could rotate the key, corrected to the admin-module rotation the source shows (setBackingSigner, line 269).
- 2026-12-28: re-read for issue #6132. Holds.