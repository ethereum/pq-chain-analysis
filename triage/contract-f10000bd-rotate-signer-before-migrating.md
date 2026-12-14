---
id: contract-f10000bd-rotate-signer-before-migrating
format: 2
title: Floor AMM referral attestations need an authority the team must rotate
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the referral authority's account takes real code; the stored authority can set another.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf10000bd05c2c01793c6d55f027346469683d225"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf10000bd05c2c01793c6d55f027346469683d225#code
  proxy_of: "0x3cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf100a298c27f243cc42b35c0d74495f2f382de51"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh referral authority with setReferralAuthority, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  says: the proxy runs the implementation 0x3cefe1d0, whose fallback delegates along a module chain
  for: [what, evidence-1]
- id: referral
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: referralAuthority()(address)
  is: "0x000000000000000000000000692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  says: the proxy answers the module's referral-authority view with a stored, non-zero authority; the signed referral path is live here
  for: [what, evidence-2]
- id: authority
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: authority()(address)
  is: "0x0000000000000000000000005bf22553e4fd55ff316959f32fae5e88b1ebace4"
  says: the stored authority, which can set another referral authority, is this account
  for: [action, notes]
- id: authoritycode
  code: "0x692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  is: empty
  says: the referral authority's account is a plain key at the block
  for: [what, justification]
- id: recover
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 236
  has: signer != _s().referralAuthority
  says: the gov module's authorization must recover to the referral authority stored on chain
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 235
  has: ECDSA.tryRecover
  says: the referral signature is recovered with plain ECDSA, with no ERC-1271 branch for the signer
  for: [what, justification]
- id: setref
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 83
  has: function setReferralAuthority(address r) external onlyAuthority
  says: the stored authority can replace the referral authority key
  for: [action]
- id: timelock
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: timelock()(address)
  is: "0x000000000000000000000000f100a298c27f243cc42b35c0d74495f2f382de51"
  says: the timelock that the implementation's upgrade path requires is this contract
  for: [notes, admin]
- id: wiring
  ref: https://github.com/gudtekdonkey/floor-verified/blob/463a837113725b9bb178a033ad2a1ff172a5d2b9/contracts/script/DeployCore.sol
  says: the team's deployment script wires the module chain to end at FloorAmmGovV2 and initializes the authority and referral authority
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- floorammgovv2-d6744fe6-rotate-signer-before-migrating
- floorammgovv2-4da129b5-rotate-signer-before-migrating
---

## What happens

This proxy runs a referral-governance module's code by delegatecall. Its attestation functions accept a signature only when it recovers to a stored referral authority, so if that key's account takes real code, the referral functions revert until the stored authority sets another key.

## Evidence

- The [module's verified code](https://etherscan.io/address/0xd6744fe6c991fc14fb96a199b3b745816f030c07#code) reverts unless a referral signature recovers to the stored referral authority, and this proxy runs that code.
- [The proxy](https://etherscan.io/address/0xf10000bd05c2c01793c6d55f027346469683d225) answers the module's referral-authority view with a stored authority, and both it and the re-key authority are plain keys at block 26,590,000.

## Reviewer notes

### Mechanism

The floor team's deployment script (their repository, floor-verified at commit 463a8371) creates the AMM proxy 0xf10000bd behind a UUPS implementation 0x3cefe1d0 and a chain of CREATE2 modules. The implementation's fallback delegatecalls an immutable next module, each module delegates to its own next, and the chain ends at FloorAmmGovV2 (0xd6744fe6), so any selector the earlier modules do not handle runs the gov module's code in the proxy's context. The gov module defines initialize(authority, timelock, referralAuthority, holderDest), which the implementation does not, and the deployment's upgrade-and-initialize call therefore writes those four settings into the proxy's storage. At the block the proxy answers referralAuthority() with 0x692f40b3 and authority() with 0x5bf22553, both plain keys. The module's `_authorized` recovers the referral signature with ECDSA.tryRecover and requires it to equal the stored referral authority; its setTraderRef, setOgUser and bindHandle all call it. Under EIP-8151 an account with real code stops verifying, so those three functions revert while the referral authority's account holds code, until the stored authority calls setReferralAuthority. Only this module in the chain implements the referral functions (checked in the team's sources for the other modules), so the proxy's live answers identify the gov module as the code that runs.

### Checks

- The EIP-1967 implementation slot holds 0x3cefe1d0 (impl).
- The proxy answers referralAuthority() and authority() from stored state at the block (referral, authority), and the referral authority's account is a plain key (authoritycode).
- The signature check and the re-key setter are read from the verified source of 0xd6744fe6, the gov module copy the deployment wires in (recover, ecdsa, setref); that copy's own storage is zero and its initializers are disabled, as its entry records.
- The timelock that can authorize implementation upgrades is 0xf100a298 (timelock); the team's repository source gates upgrades on it (wiring).
- Blockscout's internal-transaction listing for the module was unavailable while this was written, so the delegatecall chain rests on the live calls and the deployment source, not a trace.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: filed as the proxy's card while settling triage/floorammgovv2-d6744fe6-rotate-signer-before-migrating (task #2434): the bare module's code runs at this proxy through the module chain, and the signed referral path is live here.

### Questions
