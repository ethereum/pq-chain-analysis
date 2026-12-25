---
id: vote-eebbae14-signer-key
format: 2
title: "Bridge vote settings rest on one admin key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key weakens the bridge's vote; the proxy admin's owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13"
  name: "Vote"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13#code
  proxy_of: "0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum admin signature."
evidence_level: source
checks:
- id: "setenv"
  source: "0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  file: "contracts/Vote.sol"
  lines: [49, 67]
  has: "Bridge = IBridge(bridgeAddress_);"
  says: "adminSetEnv sets the bridge, expiry and threshold after the admin signature check"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  source: "0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  file: "contracts/Vote.sol"
  lines: [74, 84]
  has: "relayerThreshold = newThreshold;"
  says: "adminChangeRelayerThreshold sets the threshold after the admin signature check"
  for: [evidence-1, what, notes]
- id: "recover"
  source: "0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  file: "contracts/Vote.sol"
  lines: [398, 405]
  has: "bool res = recoverAddress == superAdminAddress;"
  says: "the signature is recovered with ECDSA and compared with the stored admin key"
  for: [evidence-1, what, justification, action, notes]
- id: "initdone"
  storage: "0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13"
  slot: "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the proxy is initialized, so initialize cannot run again"
  for: [what, notes]
- id: "signer"
  storage: "0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13"
  slot: "0x2"
  is: "0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836"
  says: "the stored admin key is 0x0be3...5836"
  for: [what, notes]
- id: "pa"
  call: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  fn: "getProxyAdmin(address)(address)"
  args: ["0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13"]
  is: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  says: "0x56ae...9c02d is the ProxyAdmin of this proxy"
  for: [what, notes]
- id: "pa-upgrade"
  selector: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  fn: "upgradeAndCall(address,address,bytes)"
  says: "the ProxyAdmin can upgrade the proxy"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000056ae29bca00b3d9d7377b64872bb0554efb9c02d"
  says: "the proxy's admin contract is 0x56ae…c02d"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  fn: "owner()(address)"
  is: "0xf71a3a38e5c9159885ae7298d013185f495c1971"
  says: "the admin contract's owner is 0xf71a…1971"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  data: "0x99a88ec4000000000000000000000000eebbae1445ad3c1a7d98f51ae12e8d1132553f13000000000000000000000000023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  from: "0xf71a3a38e5c9159885ae7298d013185f495c1971"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf71a…1971 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  data: "0x99a88ec4000000000000000000000000eebbae1445ad3c1a7d98f51ae12e8d1132553f13000000000000000000000000023d7404c0ac6a88dd1c23d5ea9f0debdba5a925"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge vote settings rest on one admin key's forgeable signature."
  claims: "b24e8c73a152f82b7b4db52fe141b26f44a908eb83e98eb69772ca9edff736a5"
related:
- vote-eebbae14-signer-upgrade-only
---

## What happens

This vote contract decides which bridge deposits its relayers may execute. It changes the bridge address, the vote threshold and the expiry on an ECDSA signature of one fixed admin key. A quantum attacker who derives that key can lower the threshold to one vote.

## Evidence

- [adminSetEnv and adminChangeRelayerThreshold](https://etherscan.io/address/0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925#code) accept only a signature that recovers to the admin key fixed in initialize.

## Reviewer notes

### Mechanism

adminSetEnv (49-67) and adminChangeRelayerThreshold (74-84) need a caller with ADMIN_ROLE and a signature over sigNonce and the new values; checkAdmin*Signature recovers it with OpenZeppelin ECDSA and compares superAdminAddress, written only by initialize. The signer holds ADMIN_ROLE itself. Relayers' votes are their own transactions. The signed path is live: initialize has run, the admin signer is set, and adminSetEnv needs the admin role plus its signature. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925
- EIP-1967 admin slot at block 26,700,000: 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d
- Sourcify for 0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13: verified, name TransparentUpgradeableProxy
- Sourcify for 0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925: verified, name Vote
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a signature alone being enough: the caller needs the admin role, which the same key holds.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
