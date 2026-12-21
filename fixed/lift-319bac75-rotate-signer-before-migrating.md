---
id: lift-319bac75-rotate-signer-before-migrating
format: 2
title: Lift mints stop if the team's signer key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  name: Lift
  project: deca
  code: verified
  code_url: https://etherscan.io/address/0xb52332cd6a95dedd774bbc85e8e7a41a3f891488#code
  proxy_of: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  copies: 2
  family: d087b1d8923a52af23d265104829c654
  upgradeable: 'yes'
  admin: '0x70feeec90d37dc73d9ded8cfafd7ede3f697b70b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  lines:
  - 408
  - 413
  has: ECDSAUpgradeable.recover(
  says: verify compares the stored signer with the address recovered by ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  lines:
  - 272
  - 287
  has: revert ProofInvalid();
  says: lift() reverts unless the signature verifies
  for:
  - evidence-1
  - justification
  - what
- id: ourend
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  line: 78
  has: Address used for signing hashes on our end
  says: the signer key is the team's own
  for:
  - action
  - what
- id: setsigner
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  lines:
  - 172
  - 179
  has: signer = _newSigner;
  says: setSignerAddress, restricted to DEFAULT_ADMIN_ROLE, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  lines:
  - 142
  - 153
  has: liftEthPayments = !liftEthPayments;
  says: the admin role toggles the payment flags
  for:
  - what
- id: adminrole
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x70feeec90d37dc73d9ded8cfafd7ede3f697b70b'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x70feeec90d37dc73d9ded8cfafd7ede3f697b70b'
  min: 1
  says: the admin is an account that has sent transactions
  for:
  - notes
- id: signer
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: signer()(address)
  is: '0x025cc1459d0313532332c14dd3c7c4d70dc60ea4'
  says: the stored signer
  for:
  - notes
- id: signercode
  code: '0x025cc1459d0313532332c14dd3c7c4d70dc60ea4'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: ethoff
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: liftEthPayments()(bool)
  is: false
  says: ETH mints are off
  for:
  - what
- id: erc20off
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: liftErc20Payments()(bool)
  is: false
  says: ERC-20 mints are off
  for:
  - what
- id: burnoff
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: liftBurnPayments()(bool)
  is: false
  says: burn mints are off
  for:
  - what
- id: supply
  call: '0x319bac756e07aedf195fb836dc1e17ccf43c4418'
  fn: totalSupply()(uint256)
  is: 0
  says: no Lift has been minted
  for:
  - what
- id: team
  source: '0xb52332cd6a95dedd774bbc85e8e7a41a3f891488'
  file: contracts/Lift.sol
  line: 31
  has: /// @author @llio (Deca)
  says: the verified source names Deca as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-319bac75, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lift, an EIP-1967 proxy used alone, mints only with an ECDSA signature from one stored team signer.
    It is dormant: all three mint paths are off and nothing was minted, and the live admin can turn them on. A signer
    whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL, re-rated from
    LOW: the admin replaces the key with setSignerAddress first. Team named from the verified source (Deca). The
    refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover against stored signer, all three mint switches off and supply 0 (dormant), live admin can reopen and replace signer; team named in source."
  claims: "a61f698c984929b20a4f27588bb14bf999ddf3eae152df492c28312c8e1a76c9"
related: []
---

## What happens

Every Lift mint needs an ECDSA signature from the team's stored signer key. All three mint paths are off and no Lift was minted; the admin can turn them on. If the signer's account takes real code, mints fail until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xb52332cd6a95dedd774bbc85e8e7a41a3f891488#code) recovers the mint signature with ECDSA and compares it with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xb52332cd6a95dedd774bbc85e8e7a41a3f891488#code) lets the admin role replace the signer; the owner holds that role.

## Reviewer notes

### Mechanism

The proxy runs Lift (UUPS). mintLiftEth, mintLiftErc20 and mintLiftBurn each check a payment flag, then call the private lift(), which reverts with ProofInvalid unless verify() returns true. verify() recovers an EIP-191 signature over recipient, etch id, multiplier, gift, media id, expiry and sender with OpenZeppelin ECDSA and compares it with the stored signer (lines 403-414). setSignerAddress (lines 172-179, DEFAULT_ADMIN_ROLE) replaces the signer; upgrades also need that role. At the block the signer 0x025c...0ea4 has no code and nonce 0; the three flags are false; totalSupply is 0; owner() 0x70fe...b70b, an EOA with nonce 931, holds DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 403-414).
- Ruled out: a mint without a signature: the three mint functions all go through lift(), which requires verify (lines 272-287); no admin mint exists in the source.
- Ruled out: a closed path: the flags are off, but the admin role, held by a live EOA, can toggle them on (lines 142-153).
- Ruled out: unused implementation: this address is the ERC-1967 proxy itself, pointing at 0xb52332cd...1488; runs.tsv lists no other proxies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
