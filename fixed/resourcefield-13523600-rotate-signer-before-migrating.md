---
id: resourcefield-13523600-rotate-signer-before-migrating
format: 2
title: 'ResourceField: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Claims are disabled. If the timelock re-enables them, a signer with real code breaks claims; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  name: ResourceField
  code: verified
  code_url: https://etherscan.io/address/0x135236008b5a5b0099e0c2a46882785b619e5dec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11f412403fb8f5cc7d1947763a2d86543103a601'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  file: contracts/staking/ResourceField.sol
  line: 178
  has: address signer = message.recover(signature);
  says: _validateClaimSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  file: contracts/staking/ResourceField.sol
  line: 179
  has: require(signer == _signingAddress, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  file: contracts/staking/ResourceField.sol
  line: 92
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x679b437657763825f834d24fe6894ee1762c72cc'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: enabled-condition
  source: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  file: contracts/staking/ResourceField.sol
  line: 153
  has: require(_enabled, "Disabled");
  says: claimResources, which calls _validateClaimSignature, runs only while _enabled
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: enabled-storage
  storage: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  slot: 3
  is: '0x0000000000000000000000679b437657763825f834d24fe6894ee1762c72cc00'
  says: _enabled packs its byte with _signingAddress in slot 3; the low byte is 0 (false)
  for:
  - what
  - evidence-3
  - notes
- id: enable-setter
  source: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  file: contracts/staking/ResourceField.sol
  line: 99
  has: function enable() external override onlyOwner {
  says: The owner can re-enable claims
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x135236008b5a5b0099e0c2a46882785b619e5dec'
  fn: owner()(address)
  is: '0x11f412403fb8f5cc7d1947763a2d86543103a601'
  says: The owner is a TimelockController, which can re-enable claims and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: proposer-role
  call: '0x11f412403fb8f5cc7d1947763a2d86543103a601'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xc27f939ef906cdd0c7abfd85ce34c012ed147935'
  is: true
  says: PROPOSER_ROLE on the timelock still holds for the Safe proxy granted it at deployment
  for:
  - evidence-3
  - notes
- id: proposer-code
  code: '0xc27f939ef906cdd0c7abfd85ce34c012ed147935'
  is: contract
  says: The proposer is a deployed Safe proxy, not empty or self-destructed
  for:
  - evidence-3
  - notes
- id: executor-open
  call: '0x11f412403fb8f5cc7d1947763a2d86543103a601'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: EXECUTOR_ROLE was granted to the zero address, so execution after the delay is open to anyone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimResources needs _enabled and recover==_signingAddress (ResourceField.sol:153,178-179); _enabled 0; timelock owner with live Safe proposer can enable/updateSigner"
  claims: "73e62cdfa2a5a3f9deb9bc24ec840e953af13d93851c062978c484ca6be3722a"
related: []
---

## What happens

ResourceField's signed claimResources is closed: _enabled is false. A timelock owner, whose proposer is a live Safe, can re-enable it; claims then need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work; the signer can be replaced first.

## Evidence

- [claimResources](https://etherscan.io/address/0x135236008b5a5b0099e0c2a46882785b619e5dec#code) runs only while _enabled and recovers a signer with ECDSA against the stored signing address.
- [updateSigner and enable](https://etherscan.io/address/0x135236008b5a5b0099e0c2a46882785b619e5dec#code) replace the signer and re-enable claims; only the owner can call them.
- _enabled is false; the owner is a [TimelockController](https://etherscan.io/address/0x11f412403fb8f5cc7d1947763a2d86543103a601) whose proposer is a live Safe.

## Reviewer notes

### Mechanism

_validateClaimSignature (contracts/staking/ResourceField.sol, line 170) recovers a signer on line 178 and tests it on line 179 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/staking/ResourceField.sol, line 92) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 3's low byte (packed with _signingAddress) is 0, and claimResources (line 153) needs _enabled. The owner is a TimelockController (0x11F4…3a601); its PROPOSER_ROLE still holds for the Safe proxy granted it at deployment (0xc27f…7935, a deployed contract), and its EXECUTOR_ROLE was granted to the zero address, open to anyone, after the 7-day delay. The path can reopen with enable() (line 99); it is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the disabled claims and the timelock's way to re-enable them; migration notice and rating stand.
