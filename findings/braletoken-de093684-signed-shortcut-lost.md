---
id: braletoken-de093684-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its own account to real code, and that holder can still call
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde093684c796204224bc081f937aa059d903c52a'
  name: BraleToken
  code: verified
  code_url: https://etherscan.io/address/0xe856714d339ac62cb71242d25e30867a6358778a#code
  proxy_of: '0xe856714d339ac62cb71242d25e30867a6358778a'
  copies: 4
  family: cc96675b4cbfd7d809190374b7ae3b00
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell holders whose accounts take real code to set allowances with approve: permit stops accepting their
  signatures.'
evidence_level: source
checks:
- id: permit-entry
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: contracts/BraleToken.sol
  line: 211
  has: function permit(
  says: the token exposes permit
  for:
  - what
- id: permit-guards
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: contracts/BraleToken.sol
  line: 219
  has: ) public override whenAllowed(owner) whenAllowed(spender) {
  says: permit's only added guards are the access checks on owner and spender
  for:
  - what
- id: permit-recover
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - what
- id: approve-twin
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance through the same _approve as permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-guards
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: contracts/BraleToken.sol
  lines:
  - 155
  - 166
  has: whenAllowed(spender)
  says: the token's approve applies the same access checks as permit, to the caller and the spender
  for:
  - justification
  - what
- id: when-allowed
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: contracts/BraleToken.sol
  lines:
  - 232
  - 245
  has: '!hasRole(CONTROLLED_ACCESS_ROLE, account),'
  says: in deny mode an account passes unless it holds the controlled-access role
  for:
  - what
- id: deny-setter
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: contracts/BraleToken.sol
  lines:
  - 298
  - 310
  has: external onlyRole(MODERATOR_ROLE) {
  says: deny, callable by a moderator, puts accounts on the list in deny mode
  for:
  - what
- id: impl-slot
  storage: '0xde093684c796204224bc081f937aa059d903c52a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e856714d339ac62cb71242d25e30867a6358778a'
  says: the address runs the verified implementation as an EIP-1967 proxy
  for:
  - evidence-2
- id: initialized
  storage: '0xde093684c796204224bc081f937aa059d903c52a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's own initializer has run
  for:
  - evidence-2
- id: access-mode
  storage: '0xde093684c796204224bc081f937aa059d903c52a'
  slot: '0x1f8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: controlledAccessType (slot 504) is Deny
  for:
  - what
- id: access-mode-role
  call: '0xde093684c796204224bc081f937aa059d903c52a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x122c3c5f9caf2fe2940018f2188acecda5c38f4da0bc5e215c7a38055432bb6a'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address lacks the controlled-access role, as initialize leaves it in deny mode
  for:
  - what
- id: signer-nonce
  call: '0xde093684c796204224bc081f937aa059d903c52a'
  fn: nonces(address)(uint256)
  args:
  - '0xb8a064187fab17894d7682582e699b64f05737e9'
  is: 2
  says: 'that holder''s nonce is 2: two permits of that owner went through (only permit consumes a nonce)'
  for:
  - evidence-2
- id: use-nonce
  source: '0xe856714d339ac62cb71242d25e30867a6358778a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 67
  has: _useNonce(owner)
  says: permit consumes the owner's nonce
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de093684, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders whose accounts take real code lose
    this token''s permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses only ECDSA recover == owner (draft-ERC20Permit 71-72); approve (BraleToken.sol 155-166) sets the same allowance; deny mode (slot 504 = 0) and unpaused _approve keep it live"
  claims: "f4d72a083b111d8d1c1dc0fd439b227df1d05effe85600245150aa7f3d5eb9a4"
related: []
---

## What happens

This token sets allowances by a signed permit, checked with ECDSA only, or by the holder calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. At the block permit is open to every holder not on its deny list.

## Evidence

- [permit](https://etherscan.io/address/0xe856714d339ac62cb71242d25e30867a6358778a#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance for its caller.
- [This proxy](https://etherscan.io/address/0xde093684c796204224bc081f937aa059d903c52a#readProxyContract) runs the verified code, was initialized at its address, and took two permits from one holder.

## Reviewer notes

### Mechanism

permit (BraleToken.sol 211-221) applies whenAllowed to owner and spender, then calls the inherited permit (draft-ERC20PermitUpgradeable.sol 56-75): deadline check, nonce consumed by _useNonce, ECDSA recover of the EIP-712 hash, recovered address must equal owner, then _approve. _approve (ERC20Upgradeable.sol 321-331) does not call _beforeTokenTransfer, so the pause does not reach permit or approve. approve (BraleToken.sol 155-166) applies the same whenAllowed guards to the caller and spender and sets the same allowance. whenAllowed (232-245) checks CONTROLLED_ACCESS_ROLE against controlledAccessType (slot 504): in deny mode an account passes unless a MODERATOR_ROLE holder put it on the list with deny (298-310). Upgrades need UPGRADER_ROLE (326-328).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit calls only ECDSAUpgradeable.recover, which calls ecrecover and nothing else (ECDSAUpgradeable.sol 152); no isValidSignature appears in the verified source.
- Ruled out: a closed or dormant path: permit has no pause, window or cap; its only state guards are the per-account access list and the per-owner nonce.
- Ruled out: an unused address: this is the proxy users call; its implementation slot points to the verified code and its own initializer has run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
