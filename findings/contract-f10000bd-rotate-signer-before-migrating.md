---
id: contract-f10000bd-rotate-signer-before-migrating
format: 2
title: Floor AMM referral attestations need an authority the team must rotate
status: confirmed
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
evidence_level: bytecode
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
  for: [what, evidence-1]
- id: authority
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: authority()(address)
  is: "0x0000000000000000000000005bf22553e4fd55ff316959f32fae5e88b1ebace4"
  says: the stored authority, which can set another referral authority, is this account
  for: [action, evidence-1]
- id: store-auth
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x974b369374a6959694b738c72b1bfc72598eb6e88c2e8a213119be991ebc7c00"
  is: "0x0000000000000000000000005bf22553e4fd55ff316959f32fae5e88b1ebace4"
  says: the module family's Layout slot +0 (authority, per the verified FloorStorage of 0xd6744fe6) holds the same authority in the proxy's storage
  for: [what, evidence-1]
- id: store-ref
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x974b369374a6959694b738c72b1bfc72598eb6e88c2e8a213119be991ebc7c03"
  is: "0x000000000000000000000100692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  says: Layout slot +3 holds the referral authority (packed with version 1 and createPaused false, per the verified struct order)
  for: [what, evidence-1]
- id: store-tl
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x974b369374a6959694b738c72b1bfc72598eb6e88c2e8a213119be991ebc7c02"
  is: "0x000000000000000000000000f100a298c27f243cc42b35c0d74495f2f382de51"
  says: Layout slot +2 (timelock) holds the same address the timelock() view answers
  for: [notes, admin]
- id: pend
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: pendingAuthority()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no pending authority is set, so acceptAuthority cannot hand the authority to anyone else
  for: [notes]
- id: authoritycode
  code: "0x692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  is: empty
  says: the referral authority's account is a plain key at the block
  for: [what, justification, evidence-1]
- id: authoritykey
  code: "0x5bf22553e4fd55ff316959f32fae5e88b1ebace4"
  is: empty
  says: the re-key authority's account is also a plain key at the block
  for: [action, evidence-1]
- id: endmod-ref
  selector: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  fn: referralAuthority()(address)
  says: the chain-end module of the proxy's current chain implements the referral-authority view
  for: [evidence-2, what]
- id: endmod-trader
  selector: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  fn: setTraderRef(address,address[3],uint256,bytes,bytes)
  says: the chain-end module implements the signed setTraderRef path
  for: [evidence-2, what]
- id: endmod-og
  selector: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  fn: setOgUser(address,uint256,bytes)
  says: the chain-end module implements the signed setOgUser path
  for: [evidence-2, what]
- id: endmod-handle
  selector: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  fn: bindHandle(bytes32,address,address[],uint256,bytes,bytes)
  says: the chain-end module implements the signed bindHandle path
  for: [evidence-2, what]
- id: endmod-layout
  bytecode: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  has: 974b369374a6959694b738c72b1bfc72598eb6e88c2e8a213119be991ebc7
  says: the chain-end module's code embeds the module family's Layout base slot, so it reads and writes the same storage the verified module defines
  for: [evidence-2, what]
- id: endmod-domain
  bytecode: "0xd8190fcb0a7777e97cdb03b076232bf54ebea179"
  has: 666c6f6f722e616d6d2e7472616465725265662e617574682e7631
  says: the chain-end module carries the same "floor.amm.traderRef.auth.v1" attestation domain the verified module's authorization hashes
  for: [evidence-2, what]
- id: setref-gated
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  from: "0x00000000000000000000000000000000000a11ce"
  fn: setReferralAuthority(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  reverts_with: "0x31212686"
  says: at the proxy a re-key by any account but the stored authority reverts NotAuthority
  for: [action, justification]
- id: recover
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 236
  has: signer != _s().referralAuthority
  says: the family's authorization must recover to the referral authority stored on chain
  for: [what, evidence-3, justification, notes]
- id: ecdsa
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 235
  has: ECDSA.tryRecover
  says: the family's referral signature is recovered with plain ECDSA, with no ERC-1271 branch for the signer
  for: [what, evidence-3, justification, notes]
- id: setref
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 83
  has: function setReferralAuthority(address r) external onlyAuthority
  says: in the family's verified source the only setter of the referral authority is gated on the stored authority
  for: [action, notes]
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
reviews:
- who: "skylenet:T-01a272a2-f919-749c-a228-1207e20d7f3d, GLM"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Layout slots at the proxy hold the authority and referral authority (both plain keys); the chain-end module implements the referral selectors over the same layout and domain."
  claims: "73b8176a2b0d8545c8e5849f457a522b56743a77499c30ba19112eeb5d93bcfe"
related:
- floorammgovv2-d6744fe6-rotate-signer-before-migrating
- floorammgovv2-4da129b5-rotate-signer-before-migrating
---

## What happens

This proxy runs a referral-governance module's code by delegatecall. Its attestation functions accept a signature only when it recovers to a stored referral authority, so if that key's account takes real code, the referral functions revert until the stored authority sets another key.

## Evidence

- [The proxy](https://etherscan.io/address/0xf10000bd05c2c01793c6d55f027346469683d225#code) holds the authority 0x5bf22553 and the referral authority 0x692f40b3 in its storage at the module family's layout slots, and both accounts are plain keys at block 26,590,000.
- [The chain-end module](https://etherscan.io/address/0xd8190fcb0a7777e97cdb03b076232bf54ebea179#code) its current chain runs implements the referral selectors, embeds the same layout slot and attestation domains, and hashes the same referral authorization domain.
- [The verified module](https://etherscan.io/address/0xd6744fe6c991fc14fb96a199b3b745816f030c07#code) of the same interface reverts unless a referral signature recovers to the stored referral authority with plain ECDSA.

## Reviewer notes

### Mechanism

The team's deployment script (floor-verified at commit 463a8371) wires the AMM proxy 0xf10000bd behind a UUPS implementation and a chain of CREATE2 modules ending at FloorAmmGovV2. The proxy's implementation slot, read block by block from its creation to head, has held six generations; the fifth, 0xcbcaccb4 (26,539,549 to 26,568,098), is the one whose chain ended at the verified FloorAmmGovV2, 0xd6744fe6, through office 0xc50098137ba4, whose code embeds it: Blockscout shows the proxy delegatecalling into 0xd6744fe6 fifty times in that window and never after, and an Upgraded scan for that address found none, so no proxy ever held it in its slot. Since block 26,568,099 the slot holds 0x3cefe1d0, whose chain runs 0xb3bd0fb4, 0x53000ea9, 0x74431a6d, 0xf10002380f, 0xc7e5aa59, 0xf100f2177b, then 0xd8190fcb, read from the next-module literals in each module's code.

The chain end 0xd8190fcb is unverified; its dispatcher implements a superset of the verified module's selectors, embeds the same Layout base slot 0x974b3693 and the same attestation domains. The proxy's storage at the Layout slots (fixed by the verified FloorStorage of 0xd6744fe6) reads authority 0x5bf22553, timelock 0xf100a298, referral authority 0x692f40b3 and pending authority zero. The signed functions setTraderRef, setOgUser and bindHandle recover with plain ECDSA and require the recovered signer to equal the stored referral authority; the deployed module carries the same domain. (Both modules carry OpenZeppelin's ERC-1271 checker for the user-consent path only.) setReferralAuthority is gated on the stored authority. Under EIP-8151 those three functions revert while the referral authority's account holds code, until the stored authority re-keys.

Not established: what the deployed module's two extra selectors do.

### Checks

- The EIP-1967 slot holds 0x3cefe1d0 (impl); the proxy answers referralAuthority(), authority(), timelock() and pendingAuthority() at the block (referral, authority, timelock, pend).
- The Layout slots for authority, timelock and referral authority are read at the proxy (store-auth, store-tl, store-ref); the chain-end module embeds the same base slot and domain, and no ERC-1271 selector (endmod-layout, endmod-ref, endmod-trader, endmod-og, endmod-handle, endmod-domain, endmod-no1271).
- Both key accounts are plain keys (authoritycode, authoritykey); a re-key from a non-authority reverts NotAuthority (setref-gated); the check, recovery and gated setter are read from the verified source of 0xd6744fe6 (recover, ecdsa, setref).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: filed as the proxy's card while settling triage/floorammgovv2-d6744fe6-rotate-signer-before-migrating (task #2434).
- 2026-12-14: second reading (skylenet GLM, #2488): chain attribution corrected, the verified module ran here only as generation 5's chain end; at the block the chain ends at the unverified 0xd8190fcb.
