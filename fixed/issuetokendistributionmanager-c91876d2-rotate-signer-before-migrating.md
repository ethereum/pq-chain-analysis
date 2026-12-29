---
id: issuetokendistributionmanager-c91876d2-rotate-signer-before-migrating
format: 2
title: A platform signer key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a platform signer moves to real code; the controller names who counts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  name: IssueTokenDistributionManager
  code: verified
  code_url: https://etherscan.io/address/0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a Registrar key moves its account to real code, have the platform Super add a new Registrar and
  remove the old one.
evidence_level: source
checks:
- id: hdr
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1809
  has: function addReferrerEmailHashAsExpander(
  says: the signed function's header
  for:
  - what
- id: recover
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1851
  has: address signer = ecrecover(ethHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: gate
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1856
  has: isPlatformAdmin(signer, KECCAK_REGISTRAR)
  says: the recovered address is checked with the controller's platform-admin answer for the Registrar hash
  for:
  - evidence-1
  - justification
  - what
- id: regname
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/TreasuryConstants.sol
  line: 162
  has: KECCAK_REGISTRAR = keccak256(bytes("Registrar"))
  says: the role hash is keccak256 of Registrar
  for:
  - what
- id: ctl
  call: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  fn: peerTreasuryController()(address)
  args: []
  is: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  says: the controller asked
  for:
  - notes
- id: reg
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: PLATFORM_CONTROLLER()(address)
  args: []
  is: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  says: the controller answers platform-admin questions itself
  for:
  - what
- id: isa
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 'true'
  says: the first account is a Registrar platform admin
  for:
  - justification
  - what
- id: isb
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 'true'
  says: the second account is a Registrar platform admin
  for:
  - justification
  - what
- id: codea
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: the first account has no code
  for:
  - what
- id: codeb
  code: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: empty
  says: the second account has no code
  for:
  - what
- id: noncea
  nonce: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 1074
  says: the first account has sent transactions
  for:
  - notes
- id: nonceb
  nonce: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: 0
  says: the second account has sent none
  for:
  - notes
- id: expiry
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1815
  has: if (block.timestamp > expiry) revert();
  says: the call reverts when block time is above the expiry argument
  for:
  - what
- id: hdrend
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1814
  has: ) external {
  says: the function header ends with external and no modifier
  for:
  - what
- id: smgate
  source: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1823
  has: isReferrerEmailHashActive(expanderCommitHash)) revert();
  says: the call reverts unless the sale manager lists the expander hash active
  for:
  - what
- id: smfn
  source: '0x19cce50f0bbb8a65f3a24d8bf1ad3185047c40de'
  file: contracts/IssueTokenSaleManager.sol
  line: 1090
  has: function isReferrerEmailHashActive(bytes32 hash) public view returns (bool) {
  says: the sale manager function that answers it
  for:
  - what
- id: smcall
  call: '0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6'
  fn: saleManager()(address)
  args: []
  is: '0x19cce50f0bbb8a65f3a24d8bf1ad3185047c40de'
  says: the sale manager asked
  for:
  - what
- id: super
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: this account is a Super of the controller, which acts as its own platform controller here
  for:
  - action
  - justification
- id: supercount
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  is: 1
  says: the controller's Super list has one entry
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc91876d2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a platform signer moves to real code; the controller names who
    counts. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by its checks (ecrecover line 1851, isPlatformAdmin gate 1856, Registrar hash, two admins true with no code, expiry and sale-manager reverts); open questions on live/closed state are stated, card stays candidate."
  claims: "6cb7639efa01c11fe07a1bf6beafb0b226728348b2e97df940f733b62d2419a7"
related: []
---

## What happens

It recovers an ECDSA signer the controller must name a Registrar admin. Read true for 0xead140af0ec3de7d47c18efc17b1b1e479f2326c and 0x60c45e6db8d82a660cac6de8c90c603b1b174023; no code. Reverts if expiry is under block time or the sale manager lists the expander commit hash parameter inactive.

## Evidence

- [The signed function](https://etherscan.io/address/0xc91876d2b01998f8483b37c0a2d0bd8bfc0244b6#code) recovers the signature with ecrecover and asks the controller about the result.

## Reviewer notes

### Mechanism

recover (line 1851) takes the signer from ecrecover and gate (line 1856) asks the controller's isPlatformAdmin for it with the Registrar hash; reg and regname show that hash and the controller's answer. isa and isb read true for two accounts; codea, codeb, noncea and nonceb read their code and transaction count. expiry and smgate show the two reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover and gate (lines 1851, 1856) show only the ecrecover result passed to the controller; the function body is not read for a second path beyond those lines.

### Questions

- Whether the hash a caller would pass is listed active on the sale manager is per-hash state that is not read here, so the card does not say the path is open or closed for any caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: this contract's peerTreasuryController is self-referential (PLATFORM_CONTROLLER() returns itself, check reg), so addOfficialEntity/removeOfficialEntity (OnlySuper, same mechanism as the sibling card issuetokendistributionmanager-ce4a9ee9) are reachable directly on 0x13eafb2e; 0xead140af is its one Super (checks super, supercount), the same live account (nonce 1074) this card already names a Registrar. The replacing path is gated and reachable; the mechanical pass's probed call (addReferrerEmailHashAsExpander) is the signed business function, not a setter. Holds.
