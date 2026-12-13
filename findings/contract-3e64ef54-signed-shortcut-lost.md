---
id: contract-3e64ef54-signed-shortcut-lost
format: 2
title: Signed USDC funding of Aztec deposits stops for funders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a funder's account takes real code; that funder can still deposit through the router directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Funders whose accounts take real code deposit through the router with their own USDC instead of signing a funding authorization.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  has: "f4565b838052039060015afa"
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: no-erc1271
  bytecode: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  has: "1626ba7e"
  absent: true
  says: the code never asks a funder's account for ERC-1271
  for: [what]
- id: typehash
  call: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  fn: FUNDING_AUTHORIZATION_TYPEHASH()(bytes32)
  is: "0x924f4fb07f90fde04f0315fd46473842575243fa10abea2fd2e81cfd638988b2"
  says: the portal defines a typed funding authorization
  for: [what]
- id: signed-funding
  call: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  data: "0xbbb58b27000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106e3beb45e7c4fdba7876d83d3abd5ddfac4a094edfcdbeccb5d1779627da5543e3f0bc3f7694a16407f9995fd506ea17f0ef0b5afd4cf1da8fc3b8b4bccbae21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ERC20: transfer amount exceeds allowance"
  says: a funding authorization signed by the named funder's key passes the signature check and stops only at the funder's USDC allowance
  for: [what, evidence-1]
- id: signed-funding-other-caller
  call: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  data: "0xbbb58b27000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106e3beb45e7c4fdba7876d83d3abd5ddfac4a094edfcdbeccb5d1779627da5543e3f0bc3f7694a16407f9995fd506ea17f0ef0b5afd4cf1da8fc3b8b4bccbae21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x9b5ade71"
  says: the same authorization is refused from any caller other than the one it names
  for: [what, evidence-1]
- id: router
  call: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  fn: router()(address)
  is: "0x51948A244aB4f1ad658756c41449A8B98CA8ce16"
  says: the portal's router is 0x5194...ce16
  for: [evidence-2]
- id: direct-deposit
  tx: "0x9b6b823dcef5bd14149f5d22471daa958841222fb65f4060a7bf61bc4bbf5c8b"
  to: "0x51948A244aB4f1ad658756c41449A8B98CA8ce16"
  ok: true
  says: a user deposited 1 USDC by calling the router directly, with no signature
  for: [evidence-2, justification, action]
- id: for-router-only
  call: "0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5"
  data: "0x5965dce4000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x91655201"
  says: depositToAztecPrivateFor is refused to callers other than the router
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a260a0 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: the signed funding path recovers the funder with ecrecover and no ERC-1271; the router direct deposit needs none; matches signed-shortcut-lost."
  claims: "f692be06cde90d02b2ce7997efa0b9402a7ba4be68122c047ab92f1d60a57d83"
related: []
---

## What happens

This unverified USDC portal to the Aztec network lets a caller that a funder names in a signed authorization pull the
funder's USDC; the portal recovers the funder with ECDSA. A funder whose account takes real code loses this path and
can still deposit through the portal's router directly.

## Evidence

- [The portal](https://etherscan.io/address/0x3e64ef543f9f6eaaf00553f2b01fec68fa1b15f5#code) recovers the funder with
  the ecrecover precompile; an authorization from the named funder passes and stops only at its USDC allowance.
- [A real deposit](https://etherscan.io/tx/0x9b6b823dcef5bd14149f5d22471daa958841222fb65f4060a7bf61bc4bbf5c8b) went
  through the router from the user's own USDC, with no signature.

## Reviewer notes

### Mechanism

The code is unverified; names come from the public signature database. Selector `0xbbb58b27` takes (funder, amount,
nonce, deadline, signature) and hashes FUNDING_AUTHORIZATION_TYPEHASH with the funder, the caller, the amount, the
nonce and the deadline under the portal's EIP-712 domain ("InferenceMoneyTokenPortal", version 1). It recovers the
funder with OpenZeppelin's ECDSA (`0x9b5ade71` on a mismatch) and then calls USDC's transferFrom for the funder. The
code holds no ERC-1271 selector, so a funder whose account has real code cannot authorize under EIP-8151. Deposits
for others (depositToAztecPrivateFor, depositToAztecPublicFor) are the router's alone; users reach them by calling the
router, which takes their USDC and forwards it (two such deposits at blocks 26,455,476 and 26,586,246). In a control-flow
reading of the dispatcher only `0xbbb58b27` reaches the ecrecover precompile; withdraw does not.

### Checks

- Header facts at block 26,590,000; row 1879 of the post-snapshot rows (#465, task #604).
- The probe authorization is signed by a public test key (funder `0xf39fd6e5`, caller `0xdead`, 1 USDC, nonce 7,
  deadline 2,000,000,000); built from the struct hash seen in a traced call on a local fork at the block.
- The portal holds about $3 of USDC at the block.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
