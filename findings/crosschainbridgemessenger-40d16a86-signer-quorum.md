---
id: crosschainbridgemessenger-40d16a86-signer-quorum
format: 2
title: "Paxos bridge mints USDG on two role holders' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "A forged witness key and attestor key mint tokens; the manager behind a one-day timelock can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  name: "CrossChainBridgeMessenger"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40d16a860e295fb4e096cdb5e99c32721194add4#code
  proxy_of: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdd05d7769c622ab60aed26318b2a5b0308b77683"
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the messenger to check post-quantum witness and attestor signatures."
evidence_level: source
checks:
- id: "witness-check"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "contracts/CrossChainBridgeMessenger.sol"
  lines: [228, 229]
  has: "if (!hasRole(WITNESS_ROLE, witness)) revert NotWitness(witness);"
  says: "the recovered witness must hold WITNESS_ROLE"
  for:
  - evidence-1
  - what
- id: "attestor-check"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "contracts/CrossChainBridgeMessenger.sol"
  lines: [245, 246]
  has: "if (!hasRole(ATTESTOR_ROLE, attestor)) revert NotAttestor(attestor);"
  says: "the recovered attestor must hold ATTESTOR_ROLE"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "PaxosToken/contracts/lib/ECRecover.sol"
  line: 37
  has: "address signer = ecrecover(digest, v, r, s);"
  says: "signatures are recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "complete-tx"
  tx: "0x17109377798a8e06c62a1216ccdd02e65bb0876194bc288fbe8961eefa3b9b99"
  to: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  ok: true
  says: "a completeSend call to this proxy succeeded"
  for:
  - evidence-2
- id: "role-admin-w"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7"]
  is: "0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21"
  says: "BRIDGE_MANAGER_ROLE administers WITNESS_ROLE"
  for:
  - evidence-3
  - justification
  - action
- id: "role-admin-a"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4"]
  is: "0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21"
  says: "BRIDGE_MANAGER_ROLE administers ATTESTOR_ROLE"
  for:
  - evidence-3
  - justification
  - action
- id: "grant"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  lines: [151, 152]
  has: "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"
  says: "a role's admin can grant it to a new account"
  for:
  - evidence-3
- id: "manager"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21", "0xdd05d7769c622ab60aed26318b2a5b0308b77683"]
  is: "true"
  says: "0xdd05...7683 holds BRIDGE_MANAGER_ROLE"
  for:
  - evidence-3
- id: "usdg-domain"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "tokenForAssetDomainId(uint32)(address)"
  args: [3]
  is: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  says: "USDG is registered for minting under asset domain 3"
  for:
  - what
- id: "mints-live"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "mintsPaused()(bool)"
  is: false
  says: "completeSend is not paused at the block"
  for:
  - what
  - notes
- id: "fees"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "contracts/base/CrossChainBridgeMessengerAdmin.sol"
  lines: [92, 100]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: "what the messenger keeps leaves only by withdrawFees, a FEE_WITHDRAWER_ROLE call"
  for:
  - whose
  - notes
- id: "team"
  source: "0xb9de5840469185bc07c217077685fa1eec7b362f"
  file: "contracts/CrossChainBridgeMessenger.sol"
  line: 38
  has: "@custom:security-contact smart-contract-security@paxos.com"
  says: "the verified source names Paxos as its team"
  for:
  - notes
- id: "owner-now"
  call: "0x40d16a860e295fb4e096cdb5e99c32721194add4"
  fn: "owner()(address)"
  is: "0xdd05d7769c622ab60aed26318b2a5b0308b77683"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeSend recovers witness and attestor with ecrecover and checks both roles (lines 228-246); mints are not paused and the role admin is the timelock holding BRIDGE_MANAGER_ROLE"
  claims: "011aec1acc3417199c1563382397fa866e78b09325b3cc5ac5edad742bf97c6b"
related:
- crosschainbridgemessenger-40d16a86-rotate-signer-before-migrating
---

## What happens

This Paxos bridge mints tokens such as USDG on Ethereum when a witness and an attestor have both signed the transfer with ECDSA. A quantum attacker who derives both keys can mint tokens with nothing behind them.

## Evidence

- [completeSend](https://etherscan.io/address/0xb9de5840469185bc07c217077685fa1eec7b362f#code) recovers the witness and attestor signatures with ecrecover and requires each role.
- [This transaction](https://etherscan.io/tx/0x17109377798a8e06c62a1216ccdd02e65bb0876194bc288fbe8961eefa3b9b99) completed a USDG transfer into Ethereum through this proxy.
- Witness and attestor roles are granted by the [bridge manager](https://etherscan.io/address/0xdd05d7769c622ab60aed26318b2a5b0308b77683), a timelock with a one-day delay.

## Reviewer notes

### Mechanism

completeSend (CrossChainBridgeMessenger.sol 208-288) stops if mintsPaused, recovers the witness signature over the burn receipt with ECRecover.recover (plain ecrecover, lines 228-229 and ECRecover.sol 37) and requires WITNESS_ROLE, checks version, destination chain and the nonce, then recovers the attestor signature over the receipt plus mint amount and expiry and requires ATTESTOR_ROLE (245-246). It then mints the registered token to the recipient, subject to the inbound rate limit. At the block mintsPaused is false and USDG is registered under asset domain 3, so the signed path is live; the inbound rate limit caps each mint window. PAUSE_ROLE (0x3af3...024b) can pause mints. WITNESS_ROLE and ATTESTOR_ROLE have BRIDGE_MANAGER_ROLE as admin (initialize, 74-75), held by the TimelockController 0xdd05...7683 (min delay 86,400 s), which is also default admin and can upgrade. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb9de5840469185bc07c217077685fa1eec7b362f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xdd05d7769c622ab60aed26318b2a5b0308b77683
- the verified source of 0xb9de5840469185bc07c217077685fa1eec7b362f can upgrade: _authorizeUpgrade in CrossChainBridgeMessenger does not always revert
- Sourcify for 0x40d16a860e295fb4e096cdb5e99c32721194add4: verified, name ERC1155CollectionProxy
- Sourcify for 0xb9de5840469185bc07c217077685fa1eec7b362f: verified, name CrossChainBridgeMessenger
- value at block 26,700,000: 0.00 ETH + 1 priced token = $3
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: $3 of PAXG, with 4.5 USDG (unpriced): fees it keeps, which leave only by withdrawFees (operator). The real stake is the mint: forged signatures mint USDG with nothing behind it.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mint pause read, the unbacked rate-limit figures dropped, whose set from the fee exit.
