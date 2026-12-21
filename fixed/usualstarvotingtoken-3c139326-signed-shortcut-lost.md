---
id: usualstarvotingtoken-3c139326-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit and delegateBySig recover the holder by ECDSA; the holder's own approve and delegate do the
  same acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c139326030cfcce89ca5a9c3dcea7228673596d'
  name: UsualStarVotingToken
  code: verified
  code_url: https://etherscan.io/address/0x5325c14598a7e7063a0e074c76e16bc8dd4af73d#code
  proxy_of: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  copies: 2
  family: 68179f04e16eeb9acd2c80b0ea1eb8ab
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-hdr
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-all
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: permit reverts when the recovered address differs from the owner
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit approves
  for:
  - what
- id: delegatebysig-hdr
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 166
  has: function delegateBySig(
  says: the delegateBySig function header
  for:
  - what
- id: delegatebysig-all
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 166
  - 185
  has: address signer = ECDSA.recover(
  says: the whole delegateBySig body recovers its signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: delegatebysig-act
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered address
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: approve-hdr
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 150
  has: function approve(address spender, uint256 value)
  says: the approve function header
  for:
  - what
- id: approve-act
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: _approve(owner, spender, value);
  says: approve approves for the message sender
  for:
  - justification
  - what
- id: delegate-hdr
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 158
  has: function delegate(address delegatee)
  says: the delegate function header
  for:
  - what
- id: delegate-act
  source: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate delegates for the message sender
  for:
  - justification
  - what
- id: supply
  call: '0x3c139326030cfcce89ca5a9c3dcea7228673596d'
  fn: totalSupply()(uint256)
  is: '360000000000000000000000000'
  says: total supply read through the proxy
  for:
  - evidence-3
  - what
- id: impl
  storage: '0x3c139326030cfcce89ca5a9c3dcea7228673596d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005325c14598a7e7063a0e074c76e16bc8dd4af73d'
  says: the proxy's EIP-1967 slot holds the implementation whose source is read
  for:
  - notes
- id: no-1271
  selector: '0x5325c14598a7e7063a0e074c76e16bc8dd4af73d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code does not contain the ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3c139326, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit and delegateBySig recover the holder by ECDSA; the holder''s own
    approve and delegate do the same acts.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:49-72) and delegateBySig (VotesUpgradeable.sol:166-185) recover via ECDSA.recover; approve and delegate twins read; no isValidSignature in source, 1626ba7e absent."
  claims: "d1bd9dc359d04c0fc262aa4dc01416865b4a000b060242f446d89f77b48d81f9"
related: []
---

## What happens

Permit recovers the signer with ECDSA and requires it to equal the owner; delegateBySig recovers its signer the same way. The caller's own approve and delegate do the same acts. Total supply reads 360000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x5325c14598a7e7063a0e074c76e16bc8dd4af73d#code) recovers its signer with ECDSA and reverts unless it equals the owner.
- [delegateBySig](https://etherscan.io/address/0x5325c14598a7e7063a0e074c76e16bc8dd4af73d#code) recovers its signer with ECDSA and delegates that signer's votes.
- [The proxy](https://etherscan.io/address/0x3c139326030cfcce89ca5a9c3dcea7228673596d#readProxyContract) reports a total supply of 360000000000000000000000000.

## Reviewer notes

### Mechanism

permit-all and permit-cmp: permit recovers with ECDSA and compares the recovered address with the owner argument, then permit-act approves. delegatebysig-all and delegatebysig-act: delegateBySig recovers with ECDSA and delegates for the recovered address. ecrecover: the library's recover reaches the precompile. approve-act and delegate-act: the caller's own calls reach the same internal functions. impl: the proxy's EIP-1967 slot holds the implementation whose source is read. no-1271: the implementation's runtime code does not contain the selector 1626ba7e.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271: the selector 1626ba7e is absent from the implementation's runtime code; permit-all and delegatebysig-all show no isValidSignature call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
