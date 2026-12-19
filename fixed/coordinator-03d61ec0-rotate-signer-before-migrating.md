---
id: coordinator-03d61ec0-rotate-signer-before-migrating
format: 2
title: Card coordinator's signed withdrawals stop if its signing keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the executor or publisher key's account takes real code; the owner can grant the roles to new keys.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  name: "Coordinator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03d61ec03025b579382107a3e4d7e6ebce86e6d4#code
  proxy_of:
  copies: 10
  family: "0xcfe82f0ad7d662226aa208d0508cca448f9a30f229a86cabf5cb940d07c840eb"
  upgradeable: "no"
  admin: "0x6454cf0127a153295435160768c85225cd19bf15"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant the executor and publisher roles to fresh keys before the current keys' accounts take real code.
evidence_level: source
checks:
- id: recover
  source: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  file: lib/blockchainManager/evm/contracts/2.05/Coordinator.sol
  lines: [2436, 2437]
  has: "address recoveredAddress = digest.recover(_signature); bool isExecutor = hasRole(EXECUTOR_ROLE, recoveredAddress);"
  says: a signed operation recovers its signer with ECDSA and requires the executor or publisher role
  for: [what, evidence-1]
- id: withdraw-signed
  source: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  file: lib/blockchainManager/evm/contracts/2.05/Coordinator.sol
  line: 1574
  has: "_verifySignatureAndIncrementNonce("
  says: withdrawAsset checks that signature
  for: [what, evidence-1]
- id: grant
  source: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  file: lib/blockchainManager/evm/contracts/2.05/Coordinator.sol
  line: 598
  has: "onlyOwner"
  says: the owner grants roles
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: executor
  call: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0"]
  is: "0xb92949bdf09f4193599ae7700211751ab5f74acd"
  says: the executor key is 0xb929...4acd
  for: [evidence-2]
- id: publisher
  call: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0x0ac90c257048ef1c3e387c26d4a99bde06894efbcbff862dc1885c3a9319308a", "0"]
  is: "0xcbd8eae56e5d51c82e9b901ff535906077c5ab32"
  says: the publisher key is 0xcbd8...ab32
  for: [evidence-2]
- id: executor-code
  code: "0xb92949bdf09f4193599ae7700211751ab5f74acd"
  is: empty
  says: the executor key's account has no code
  for: [justification]
- id: publisher-code
  code: "0xcbd8eae56e5d51c82e9b901ff535906077c5ab32"
  is: empty
  says: nor does the publisher's
  for: [justification]
- id: owner
  call: "0x03d61ec03025b579382107a3e4d7e6ebce86e6d4"
  fn: owner()(address)
  is: "0x6454cf0127a153295435160768c85225cd19bf15"
  says: the owner is 0x6454...bf15
  for: [evidence-2, action]
- id: owner-threshold
  call: "0x6454cf0127a153295435160768c85225cd19bf15"
  fn: getThreshold()(uint256)
  is: "4"
  says: a Safe with a threshold of 4
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: the signature check recovers with ECDSA and requires executor or publisher; both keys have no code and the owner can regrant."
  claims: "a93734a9941ba77a6fffbe9713df5bef81e6b301bdf52167536ba3e3e3d05b77"
related: []
---

## What happens

This coordinator of card collateral accepts withdrawals and payments signed by its executor or publisher key,
recovered with ECDSA only. If one of those keys' accounts takes real code, its signatures stop counting until the
owner grants the role to another key.

## Evidence

- [The signature check](https://etherscan.io/address/0x03d61ec03025b579382107a3e4d7e6ebce86e6d4#code) recovers the signer with ECDSA and requires the executor
  or publisher role; withdrawAsset relies on it.
- [The coordinator](https://etherscan.io/address/0x03d61ec03025b579382107a3e4d7e6ebce86e6d4#readContract) names one executor and one publisher, both plain
  keys, and an owner that grants roles.

## Reviewer notes

### Mechanism

_verifySignatureAndIncrementNonce (lines 2412-2444) builds an EIP-712 digest, recovers it with OpenZeppelin's ECDSA
(line 2436) and requires EXECUTOR_ROLE or PUBLISHER_ROLE (lines 2437-2441). withdrawAsset (line 1574) and the
payments from collateral (line 1843) use it. Under EIP-8151 a key whose account has real code is not recovered, so
its signed operations stop. grantRole and revokeRole are the owner's (lines 595-640); the owner is a Safe with a
threshold of 4.

### Checks

- Header facts at block 26,590,000; 10 coordinators created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465), all with this owner and none holding anything; this is the first.
- The executor key has nonce 16,177, the publisher key 1,537; neither has code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 27 of the post-snapshot rows).
