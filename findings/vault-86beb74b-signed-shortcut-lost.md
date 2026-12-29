---
id: vault-86beb74b-signed-shortcut-lost
format: 2
title: "Vault users with real code lose signed approvals of contracts"
status: confirmed
severity: INFORMATIONAL
justification: "Only the user's own move to real code stops its signed approvals; it still moves its funds by a direct call."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x86beb74ba86107910277c9245fdf372367444245"
  name: "Vault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86beb74ba86107910277c9245fdf372367444245#code
  proxy_of: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 125
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Revoke approvals of unlisted contracts before moving an account to real code; the owner can list contracts for direct approval."
evidence_level: source
checks:
- id: recover
  source: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  file: "contracts/Vault.sol"
  lines: [130, 131]
  has: "require(recoveredAddress == _user, \"INVALID_SIGNATURE\");"
  says: "the signed path needs ecrecover to return the user"
  for: [what, evidence-1, justification, notes]
- id: direct
  source: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  file: "contracts/Vault.sol"
  lines: [97, 105]
  has: "require(allowedContracts[_contract], \"NOT_WHITELISTED\");"
  says: "the direct path works only for contracts the owner listed"
  for: [what, evidence-2, action, notes]
- id: own
  source: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  file: "contracts/Vault.sol"
  lines: [32, 35]
  has: "msg.sender == _from || userApprovedContracts[_from][msg.sender] == true"
  says: "a user always acts on its own funds by a direct call"
  for: [what, justification, notes]
- id: no-1271
  bytecode: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x659c674774e47cf042b608f4b0594be48afdcfa2"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  data: "0x3f21c1b4000000000000000000000000eb0a163a440a079c34275ba22e7760887fff650000000000000000000000000000000000000000000000000000000000000000ee0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b369003dcee9f1d0b4137ccfcc128e1291dbfe488b6b30fc185277d371ad47015473556b43c1f5ee06e077ac077b98060b7f04607e1229e9994e36b4e44920626"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "a test user's signed approval of a contract nobody listed is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  data: "0x3f21c1b4000000000000000000000000eb0a163a440a079c34275ba22e7760887fff650000000000000000000000000000000000000000000000000000000000000000ee0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c3259430779e41486f9fae51ba1bd6b9163736659548803e53a43528131b834c42fd02d2cb7fc24c2e10fec172d284294659206bf772810da66c2810450a5b974"
  from: "0x00000000000000000000000000000000000000dd"
  reverts_with: "INVALID_SIGNATURE"
  says: "the same approval signed by another key is refused"
  for: [evidence-1, justification, notes]
- id: list
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  data: "0xd78af5f100000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x53b070178d0dc05ddf84088f164267633c4d40e5"
  is: "0x"
  says: "the owner lists a contract for direct approval"
  for: [evidence-2, action, notes]
- id: list-other
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  data: "0xd78af5f100000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  fn: "owner()(address)"
  is: "0x53b070178d0dc05ddf84088f164267633c4d40e5"
  says: "the owner"
  for: [notes]
- id: owner-key
  code: "0x53b070178d0dc05ddf84088f164267633c4d40e5"
  is: "empty"
  says: "the owner has no code"
  for: [notes]
- id: owner-key-live
  nonce: "0x53b070178d0dc05ddf84088f164267633c4d40e5"
  min: 121
  says: "it has sent transactions"
  for: [notes]
- id: paused
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused"
  for: [notes]
- id: logic
  storage: "0x86beb74ba86107910277c9245fdf372367444245"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000659c674774e47cf042b608f4b0594be48afdcfa2"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x86beb74ba86107910277c9245fdf372367444245"]
  is: "125456354"
  says: "the vault holds 125.46 USDC, all of the value"
  for: [whose, notes]
- id: owed
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  fn: "totals(address)(uint256,uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: ["125456354", "125456354"]
  says: "the vault's books owe depositors exactly that"
  for: [whose, notes]
- id: owner-share
  call: "0x86beb74ba86107910277c9245fdf372367444245"
  fn: "balanceOf(address,address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0x53b070178d0dc05ddf84088f164267633c4d40e5"]
  is: "0"
  says: "the owner has no deposit here"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: approveContract's signed branch needs ecrecover to return the user and its direct branch only for owner-listed contracts; whose=users backed by held-usdc, owed (125.46 USDC) and owner-share 0."
  claims: "e2f6ac8da0cc68781806f74a1c7c01d951e657bcb4e52f27b2b37b437dd09ef1"
related: []
---

## What happens

Users of this vault let a contract move their funds by an ECDSA signature, or by a direct call only for contracts the owner listed. A user whose account takes real code can't approve or revoke unlisted contracts; it still moves its own funds directly. An EIP-7702 delegation keeps working.

## Evidence

- approveContract in [the code](https://etherscan.io/address/0x659c674774e47cf042b608f4b0594be48afdcfa2#code) accepts a signed approval only when ecrecover returns the user.
- Its direct path needs a contract the owner listed; [the owner](https://etherscan.io/address/0x53b070178d0dc05ddf84088f164267633c4d40e5) can list one with allowContract.

## Reviewer notes

### Mechanism

The proxy runs 0x659c674774e47cf042b608f4b0594be48afdcfa2. approveContract (lines 86 to 137) takes a signature or, with none, a direct call. The signed branch rebuilds the approval with the user's nonce and requires ecrecover to return the user (line 131). The direct branch refuses plain accounts (line 101) and contracts the owner hasn't listed (line 105). Deposits, withdrawals and transfers check only the caller (line 34), so no funds depend on a signature.

### Checks

- eth_getCode at block 26,732,540: 556 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x659c674774e47cf042b608f4b0594be48afdcfa2
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x86beb74ba86107910277c9245fdf372367444245: verified, name UUPSProxy
- Sourcify for 0x659c674774e47cf042b608f4b0594be48afdcfa2: verified, name Vault
- value at block 26,732,540: 0.00 ETH + 1 priced token = $125
- The code the proxy runs has an entry of its own, `vault-659c6747-signed-shortcut-lost`; the owner here is this address's own.
- The approval was signed with a key made for the test, for this address's own signing domain.
- An approval already given to an unlisted contract stays in force after the user migrates: revoking it needs the user's signature or the owner's listing. The user can move its funds out instead.
- Whose it is: every USDC is credited to a depositor, and none to the owner.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
