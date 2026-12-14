---
id: worldlibertyfinancialv4-da5e1988-rotate-signer-before-migrating
format: 2
title: World Liberty Financial signer key must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; its owner-only setter can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  name: WorldLibertyFinancialV4
  code: verified
  code_url: https://etherscan.io/address/0x73fe14ff5a25e4363a72828cccd8444f0748fde7#code
  proxy_of: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
value:
  usd: 12222
  basis: held
activity: {}
impact: liveness
action: Replace the authorized signer with ownerSetAuthorizedSigner before its key holder moves that account to
  real code.
evidence_level: source
checks:
- id: ecdsa2
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV2.sol
  line: 469
  has: if (authorizedSigner() != ECDSA.recover(hash, _signature)) {
  says: the activation signature must recover to the authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa3
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV3.sol
  line: 73
  has: if (authorizedSigner() != ECDSA.recover(hash, _signature)) {
  says: the vesting election signature must recover to the authorized signer
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV2.sol
  line: 111
  has: function ownerSetAuthorizedSigner(address _authorizedSigner) external onlyOwner {
  says: only the owner can set the authorized signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: owner()(address)
  is: '0x5be9a4959308A0D0c7bC0870E319314d8D957dBB'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: authorizedSigner()(address)
  is: '0x006dAD584e68225Dae2A45731224B3B48AC57184'
  says: the stored authorized signer at the block
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x006dad584e68225dae2a45731224b3b48ac57184'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - what
- id: signernonce
  nonce: '0x006dad584e68225dae2a45731224b3b48ac57184'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: nm
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV4.sol
  line: 18
  has: contract WorldLibertyFinancialV4 is
  says: the implementation's contract is WorldLibertyFinancialV4
  for:
  - name
- id: impl
  storage: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000073fe14ff5a25e4363a72828cccd8444f0748fde7'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
  - upgradeable
- id: adm
  storage: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007f533afa9e994b7e44673188034f9ce52886a0c0'
  says: the EIP-1967 admin slot names the proxy admin
  for:
  - admin
  - upgradeable
- id: elect
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV3.sol
  line: 66
  has: function electVestingUpdate(uint256 deadline, bytes calldata _signature) external whenNotPaused {
  says: the vesting election is blocked only while the contract is paused
  for:
  - what
- id: paused
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-87, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (candidate: whose money the held value is stays a question): activation and
    vesting election accept only an ECDSA recovery equal to the stored authorized signer (no ERC-1271 branch); the
    owner can replace the signer; the contract is not paused for the election; refuter unsure only because no EIP-8151
    replay of a real transaction exists; the activation path''s registry state is not read.'
- who: "reader-87"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WorldLibertyFinancialV2.sol:469 and V3.sol:73 compare ECDSA.recover to authorizedSigner(); setter is onlyOwner (V2:111); electVestingUpdate is only whenNotPaused (V3:66) and paused() is false."
  claims: "4ffea78be0ebd4225f0e7b691d1a4237876838f79f16632be3b56a314228ba56"
related: []
---

## What happens

The token accepts an account activation or a vesting election only when ECDSA recovers the stored authorized signer. If that signer's account takes real code, these signatures stop working until the owner sets a new signer. The contract is not paused, so the vesting election can reach that check.

## Evidence

- [Activation](https://etherscan.io/address/0x73fe14ff5a25e4363a72828cccd8444f0748fde7#code) compares the ECDSA recovery with the stored signer and has no ERC-1271 branch.
- [Vesting election](https://etherscan.io/address/0x73fe14ff5a25e4363a72828cccd8444f0748fde7#code) compares the ECDSA recovery with the stored signer in the same way.

## Reviewer notes

### Mechanism

ecdsa2 and ecdsa3 compare the recovered address with the stored signer, and the contract reads it as shown by signer. setter and owner show who can replace it. signercode and signernonce show the signer's account at the block. elect and paused show the election's only pause guard and that it is off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ecdsa2 and ecdsa3 show a plain ECDSA comparison only.

### Questions

- Whose money is the value this address holds at the block (the held tokens): no check shows for whom they are held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
