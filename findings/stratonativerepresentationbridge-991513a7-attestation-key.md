---
id: stratonativerepresentationbridge-991513a7-attestation-key
format: 2
title: Representation bridge mints tokens on a Safe's call and an ECDSA attestation
status: confirmed
severity: MEDIUM
justification: A forged attester key, with three of the executor Safe's owner keys, mints unbacked tokens; an upgrade fixes it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  name: "StratoNativeRepresentationBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x991513a7fb8793fc75955821bbef488f0aa0712f#code
  proxy_of: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum attestation signatures before minting.
evidence_level: source
checks:
- id: recover
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 260
  has: "address signer = digest.recover(signatures[i]);"
  says: each attestation signature is recovered with ECDSA and must come from an enabled signer
  for:
  - what
  - evidence-1
  - justification
- id: mint-guard
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 170
  has: ") external onlyRole(MINT_EXECUTOR_ROLE) whenNotPaused whenMintsNotPaused {"
  says: the mint path is callable only by a mint executor
  for:
  - what
  - evidence-2
- id: mint
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 177
  has: "StratoNativeRepresentationToken(attestation.representationToken).mint("
  says: the path mints representation tokens to the attestation's recipient
  for:
  - what
  - evidence-2
  - justification
- id: rotate
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  lines: [374, 378]
  has: "function setAttestationSigner("
  says: setAttestationSigner enables or disables a signer key
  for:
  - notes
- id: rotate-role
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x4110599d2acaa482abb1463b9950b5376506e9043f0ab8ec962aec422695559f", "0x95b47c329286128d9ee628770b13dd4d795cbf55"]
  is: true
  says: Safe 0x95b4…bf55 holds the attestation admin role that setAttestationSigner needs
  for:
  - notes
- id: upgrade
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 446
  has: "function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}"
  says: upgrades need the upgrader role, so the implementation is upgradeable
  for:
  - evidence-3
  - justification
  - action
- id: threshold
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: attestationThreshold()(uint8)
  is: 1
  says: one attestation signature is enough
  for:
  - what
  - evidence-1
- id: signer-set
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: attestationSigners(address)(bool)
  args: ["0x0a4d939b37502cfbef11dca592c005b9753515a1"]
  is: true
  says: the signer list holds one enabled key, 0x0a4d…15a1
  for:
  - what
  - evidence-1
- id: mint-role
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0e2c8d3d0c799879e89202bcf76344a42c099a15051a57a3db48ed0284ab6517", "0x8c458f866e603335ef179a63a2528f357732f5d5"]
  is: true
  says: Safe 0x8c45…f5d5 holds the mint executor role, so the path is live
  for:
  - evidence-2
  - notes
- id: attadmin
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4110599d2acaa482abb1463b9950b5376506e9043f0ab8ec962aec422695559f'
  - '0x95b47c329286128d9ee628770b13dd4d795cbf55'
  is: true
  says: Safe 0x95b47c32 holds the attestation admin role, which enables signers
  for:
  - notes
- id: upgrader
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x95b47c329286128d9ee628770b13dd4d795cbf55'
  is: true
  says: the same Safe holds the upgrader role
  for:
  - evidence-3
- id: adminsafe
  call: '0x95b47c329286128d9ee628770b13dd4d795cbf55'
  fn: getThreshold()(uint256)
  is: '3'
  says: Safe 0x95b47c32 needs 3 owner signatures
  for:
  - notes
- id: execsafe
  call: '0x8c458f866e603335ef179a63a2528f357732f5d5'
  fn: getThreshold()(uint256)
  is: '3'
  says: the executor Safe needs 3 owner signatures
  for:
  - notes
- id: paused
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
  - notes
- id: mints-paused
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: mintsPaused()(bool)
  is: false
  says: mints are not paused
  for:
  - what
  - notes
- id: signer-count
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: attestationSignerCount()(uint8)
  is: 1
  says: exactly one attestation signer is enabled
  for:
  - what
  - evidence-1
  - justification
- id: signer-key
  code: '0x0a4d939b37502cfbef11dca592c005b9753515a1'
  is: empty
  says: the enabled signer is an account without code, so an ECDSA key
  for:
  - what
  - notes
- id: route-1
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0x78af9c667e8c5bc23f202176ba70b8cbd94ef9f0'
  is: false
  says: the first route registered was disabled and is off
  for:
  - notes
- id: route-2
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0x2ca3e170e6714282da77815f7864b17f612f5f83'
  is: true
  says: the route of strato token 0x2ca3e170 is active
  for:
  - what
  - notes
- id: route-3
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0x937efa7e3a77e20bbdbd7c0d32b6514f368c1010'
  is: true
  says: the route of strato token 0x937efa7e is active
  for:
  - what
  - notes
- id: route-4
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0xcdc93d30182125e05eec985b631c7c61b3f63ff0'
  is: true
  says: the route of strato token 0xcdc93d30 is active
  for:
  - what
  - notes
- id: route-5
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0x2c59ef92d08efde71fe1a1cb5b45f4f6d48fcc94'
  is: true
  says: the route of strato token 0x2c59ef92 is active
  for:
  - what
  - notes
- id: route-6
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: routeActive(address)(bool)
  args:
  - '0x22550671fcad04a213697ac7ae4f4366e96446ed'
  is: true
  says: the route of strato token 0x22550671 is active
  for:
  - what
  - notes
- id: route-token
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: stratoToRepresentation(address)(address)
  args:
  - '0x2ca3e170e6714282da77815f7864b17f612f5f83'
  is: '0x4c93b9fbf7fd1777ccbcbc538b1d0a8b58fb1ad6'
  says: that active route mints representation token 0x4c93b9fb
  for:
  - what
  - notes
- id: route-minter
  call: '0x4c93b9fbf7fd1777ccbcbc538b1d0a8b58fb1ad6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  is: true
  says: the bridge holds that token's bridge role, which its mint requires
  for:
  - what
  - evidence-2
  - notes
- id: token-mint
  source: '0x92008b210e3d5e03370e5d372843a6439196d37f'
  file: contracts/bridge/StratoNativeRepresentationToken.sol
  line: 53
  has: function mint(address to, uint256 amount) external onlyRole(BRIDGE_ROLE) {
  says: the representation token mints only for a holder of its bridge role
  for:
  - notes
- id: route-guard
  source: '0x92008b210e3d5e03370e5d372843a6439196d37f'
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 237
  has: if (!routeActive[attestation.stratoToken]) revert RouteDisabled();
  says: a mint needs the attestation's route to be active
  for:
  - what
  - notes
- id: exec-owners
  call: '0x8c458f866e603335ef179a63a2528f357732f5d5'
  fn: getOwners()(address[])
  is:
  - '0x0584e81b38755c3df17238cd3a8004aee2af4cf5'
  - '0x4008be1b0438504bd6767c60c04b431a1dcc1cad'
  - '0x8aa3ea93767f34135343bd8021bdcefeec102f71'
  - '0xe016550553ec5b429d1c164d2dc3ae1cc65d970b'
  - '0x17085f1887aa05aff2c1e6526d938d9765fc2e72'
  - '0x1be6150e8dd00180fa2bf267d765c8491e0bfa96'
  - '0x5b2bd6b3846ee609c688ac95f19ee1566d211054'
  says: the executor Safe has seven owners
  for:
  - what
  - justification
  - notes
- id: admin-owners
  call: '0x95b47c329286128d9ee628770b13dd4d795cbf55'
  fn: getOwners()(address[])
  is:
  - '0x0584e81b38755c3df17238cd3a8004aee2af4cf5'
  - '0x4008be1b0438504bd6767c60c04b431a1dcc1cad'
  - '0x8aa3ea93767f34135343bd8021bdcefeec102f71'
  - '0xe016550553ec5b429d1c164d2dc3ae1cc65d970b'
  - '0x17085f1887aa05aff2c1e6526d938d9765fc2e72'
  - '0x1be6150e8dd00180fa2bf267d765c8491e0bfa96'
  - '0x5b2bd6b3846ee609c688ac95f19ee1566d211054'
  says: Safe 0x95b47c32 has the same seven owners
  for:
  - notes
- id: owner-1
  code: '0x0584e81b38755c3df17238cd3a8004aee2af4cf5'
  is: empty
  says: Safe owner 0x0584e81b is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-2
  code: '0x4008be1b0438504bd6767c60c04b431a1dcc1cad'
  is: empty
  says: Safe owner 0x4008be1b is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-3
  code: '0x8aa3ea93767f34135343bd8021bdcefeec102f71'
  is: empty
  says: Safe owner 0x8aa3ea93 is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-4
  code: '0xe016550553ec5b429d1c164d2dc3ae1cc65d970b'
  is: empty
  says: Safe owner 0xe0165505 is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-5
  code: '0x17085f1887aa05aff2c1e6526d938d9765fc2e72'
  is: empty
  says: Safe owner 0x17085f18 is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-6
  code: '0x1be6150e8dd00180fa2bf267d765c8491e0bfa96'
  is: empty
  says: Safe owner 0x1be6150e is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: owner-7
  code: '0x5b2bd6b3846ee609c688ac95f19ee1566d211054'
  is: empty
  says: Safe owner 0x5b2bd6b3 is an account without code, so an ECDSA key
  for:
  - what
  - justification
  - notes
- id: admin-no-exec
  call: '0x991513a7fb8793fc75955821bbef488f0aa0712f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0e2c8d3d0c799879e89202bcf76344a42c099a15051a57a3db48ed0284ab6517'
  - '0x95b47c329286128d9ee628770b13dd4d795cbf55'
  is: false
  says: Safe 0x95b47c32 does not hold the mint executor role itself
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-c709-71e5-91c0-11c8f64aabde, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintRepresentationWithAttestation (170-177) needs the executor Safe and one ECDSA signer (threshold 1, count 1); five routes read active, nothing paused, so live; the upgrader Safe can change it"
  claims: "843e373d3f2a3c0783d8dc641f721dcf089453482239b4d7262393d140731a56"
related: []
---

## What happens

This bridge mints representation tokens of another chain's assets to a recipient when its mint executor, a 3-of-7 Safe, submits an attestation that its one enabled signer signed with ECDSA. A quantum attacker who derives that key and three of the Safe's owner keys can mint any amount of them.

## Evidence

- [_verifyAttestationSignatures](https://etherscan.io/address/0x92008b210e3d5e03370e5d372843a6439196d37f#code) recovers each signature with ECDSA; one enabled signer is enough.
- [mintRepresentationWithAttestation](https://etherscan.io/address/0x92008b210e3d5e03370e5d372843a6439196d37f#code), callable by the executor Safe, then mints to the attestation's recipient.
- [_authorizeUpgrade](https://etherscan.io/address/0x92008b210e3d5e03370e5d372843a6439196d37f#code) needs the upgrader role, held by a Safe, so the bridge can change its verification.

## Reviewer notes

### Mechanism

Proxy 0x991513a7 runs StratoNativeRepresentationBridge 0x92008b21. mintRepresentationWithAttestation (167-192) is onlyRole(MINT_EXECUTOR_ROLE), held by Safe 0x8c458f86, and runs when the bridge and mints are not paused; neither is. _validateMintAttestation checks the chain, the deadline window and that the token's route is active (237): five strato tokens have an active route, and the first one registered is disabled. _verifyAttestationSignatures recovers each signature with ECDSA (260) and needs attestationThreshold enabled signers: the threshold is 1 and one signer, 0x0a4d939b, is enabled. The bridge then mints the representation token to the recipient (177); it holds the bridge role on token 0x4c93b9fb. So the signed path is live. The executor Safe needs 3 of 7 owners, all accounts without code. setAttestationSigner (374-396, no delay) is ATTESTATION_ADMIN_ROLE, held by Safe 0x95b47c32, which has the same seven owners and threshold, so three forged owner keys can also enable a signer of their own and mint without the attester key. _authorizeUpgrade (446) needs UPGRADER_ROLE, which that Safe holds too. Pattern: the contract checks one key's signature (a signer set of one, threshold 1); the Safe's owners gate who may submit, as its caller, and attest nothing, so this is one operator key and not a committee. Rated MEDIUM (exposure rubric, step 3): setAttestationSigner installs only another ECDSA key, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x92008b210e3d5e03370e5d372843a6439196d37f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x991513a7fb8793fc75955821bbef488f0aa0712f: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x92008b210e3d5e03370e5d372843a6439196d37f: verified, name StratoNativeRepresentationBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- The explorer's logs of the proxy: six TokenMappingRegistered, one TokenMappingDisabled (the first route), no TokenMappingEnabled or TokenMappingMigrated; one grant of MINT_EXECUTOR_ROLE, to Safe 0x8c458f86, and no RoleRevoked. Each route's flag and each role is read as a check.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reader (task #1578): the same 3-of-7 Safe owners hold the executor and attestation admin roles; title narrowed, kept a candidate with the questions below.
- 2026-12-11: third reader (task #1694): the path is live (five active routes, nothing paused); pattern kept, since one signer with threshold 1 is checked and the Safe's owners only gate the caller; MEDIUM kept; questions closed.
