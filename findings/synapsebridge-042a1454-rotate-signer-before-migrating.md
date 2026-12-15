---
id: synapsebridge-042a1454-rotate-signer-before-migrating
format: 2
title: Signer accounts must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from a signer role holder stop counting once its account takes real code; the role can
  be changed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x042a1454d67bb77780d6b434da9a47926b8364c0'
  name: SynapseBridge
  code: verified
  code_url: https://etherscan.io/address/0x855559825d36b4ef7acce461d95462af8a8600ef#code
  proxy_of: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  copies: 4
  family: 703dcd2dcb37feb2d6b42b9ba959380e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer role holder with the admin-only setSigner and removeSigner before its account takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 15
  has: contract SynapseBridge is
  says: the implementation contract is named SynapseBridge
  for:
  - name
- id: impl
  storage: '0x042a1454d67bb77780d6b434da9a47926b8364c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000855559825d36b4ef7acce461d95462af8a8600ef'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: upg
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  lines:
  - 494
  - 496
  has: function _authorizeUpgrade(
  says: the implementation has an upgrade authorisation function
  for:
  - upgradeable
- id: rec1
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 223
  has: address signer = ECDSAUpgradeable.recover(
  says: withdrawERC20 recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 299
  has: address signer = ECDSAUpgradeable.recover(
  says: withdrawNative recovers the signer with ECDSA
  for:
  - what
- id: rec3
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 405
  has: address signer = ECDSAUpgradeable.recover(
  says: renounceClaim recovers the signer with ECDSA
  for:
  - what
- id: role1
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 229
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSigner();
  says: withdrawERC20 requires the recovered address to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: role2
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 305
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSigner();
  says: withdrawNative requires the recovered address to hold the signer role
  for:
  - what
- id: role3
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 411
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSigner();
  says: renounceClaim requires the recovered address to hold the signer role
  for:
  - what
- id: setter
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 465
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setSigner grants the signer role and is admin-only
  for:
  - action
  - justification
  - what
- id: remover
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  lines:
  - 473
  - 475
  has: function removeSigner(
  says: removeSigner revokes the signer role and is admin-only
  for:
  - action
  - what
- id: paused
  call: '0x042a1454d67bb77780d6b434da9a47926b8364c0'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the pause flag reads false
  for:
  - what
- id: wcount
  call: '0x042a1454d67bb77780d6b434da9a47926b8364c0'
  fn: withdrawalsCounter()(uint256)
  args: []
  is: '10'
  says: the withdrawal counter reads 10
  for:
  - what
- id: pausedsrc
  source: '0x855559825d36b4ef7acce461d95462af8a8600ef'
  file: contracts/SynapseBridge.sol
  line: 199
  has: ) external nonReentrant whenNotPaused {
  says: withdrawERC20 runs only while not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from a signer role holder stop counting once its account takes
    real code; the role can be changed. (candidate); the refuter was unsure, with these remarks the reader accepted
    as wording or stated limits: setter: DEFAULT_ADMIN_ROLE holder not shown; the action depends on a live admin;
    what-1/state: no current signer holder was identified, so that any signer is an EOA is not shown.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is backed: rec1-3 and role1-3 read the ECDSA recover and SIGNER_ROLE lines, setter/remover the onlyRole(DEFAULT_ADMIN_ROLE) lines, paused false, wcount 10."
  claims: "f1ec34af36da3e581cab1efddcf6c6bb2f73ca20295ae30abac17cbefb6b1214"
related: []
---

## What happens

Three signed functions recover an ECDSA signer and require that it holds the signer role. An account that takes real code stops being recovered. The role is changed by setSigner and removeSigner, admin-only. At the block the pause flag reads false and the withdrawal counter reads 10.

## Evidence

- [withdrawERC20](https://etherscan.io/address/0x855559825d36b4ef7acce461d95462af8a8600ef#code) recovers the signer with ECDSA and checks the signer role.

## Reviewer notes

### Mechanism

rec1, rec2 and rec3 recover the signer from the signature; role1, role2 and role3 require the signer role; setter and remover show the admin-only change of that role.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 branch: rec1, rec2 and rec3 call ECDSA recover directly and role1, role2 and role3 test the recovered address.

### Questions

- Who holds the signer role and the admin role is not read here (role members cannot be listed without logs), so whether any signer account has code or has sent a transaction is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
