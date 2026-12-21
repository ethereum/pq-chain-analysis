---
id: ptokencape-ddde3869-signed-shortcut-lost
format: 2
title: pcAPE permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddde38696fbe5d11497d72d8801f651642d62353'
  name: PTokenCApe
  project: paraspace
  code: verified
  code_url: https://etherscan.io/address/0x8c17beb69971e127e78c2e60f0408232f7d6340f#code
  proxy_of: '0x8c17beb69971e127e78c2e60f0408232f7d6340f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x11ce60fc2f66a16deabaae38a45f588d1ba9f436'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell pcAPE holders to approve spenders with a direct approve call, not permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit
  source: '0x8c17beb69971e127e78c2e60f0408232f7d6340f'
  file: contracts/protocol/tokenization/PToken.sol
  line: 277
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8c17beb69971e127e78c2e60f0408232f7d6340f'
  file: contracts/protocol/tokenization/base/IncentivizedERC20.sol
  line: 175
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x8c17beb69971e127e78c2e60f0408232f7d6340f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: mint
  source: '0x8c17beb69971e127e78c2e60f0408232f7d6340f'
  file: contracts/protocol/tokenization/PToken.sol
  line: 104
  has: external virtual override onlyPool returns (bool)
  says: pcAPE is minted by the pool to the users who supply cAPE
  for:
  - whose
- id: held
  call: '0xc5c9fb6223a989208df27dcee33fc59ff5c26fff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddde38696fbe5d11497d72d8801f651642d62353'
  is: '16260392279876500678207'
  says: the proxy holds about 16,260 cAPE supplied by users
  for:
  - whose
- id: supply
  call: '0xddde38696fbe5d11497d72d8801f651642d62353'
  fn: totalSupply()(uint256)
  is: '86197760857003147561290'
  says: 'the token is in use: about 86,198 pcAPE outstanding'
  for:
  - what
- id: name
  call: '0xddde38696fbe5d11497d72d8801f651642d62353'
  fn: name()(string)
  is: ParaSpace Derivative Token cAPE
  says: the token names ParaSpace as its project
  for:
  - project
  - what
- id: admin
  call: '0xddde38696fbe5d11497d72d8801f651642d62353'
  fn: admin()(address)
  from: '0x11ce60fc2f66a16deabaae38a45f588d1ba9f436'
  is: '0x11cE60Fc2F66A16DeAbAaE38a45f588D1BA9F436'
  says: the proxy's immutable admin is 0x11ce60fc...
  for:
  - admin
  - upgradeable
- id: upgrade
  selector: '0xddde38696fbe5d11497d72d8801f651642d62353'
  fn: upgradeTo(address)
  says: the proxy has an admin-only upgradeTo
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ddde3869, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the ParaSpace pcAPE proxy (verified) accepts permit only
    when ecrecover returns the owner (PToken.sol line 277), with no ERC-1271 path; approve gives the same allowance
    directly. About 86,198 pcAPE outstanding; its cAPE belongs to users but is unpriced. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e86a27dc1a83e7ee58826e6ad75b4f369e27242fad6d7a4f4edc9a34bfad02ae"
related: []
---

## What happens

ParaSpace's pcAPE token lets a holder approve a spender either by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8c17beb69971e127e78c2e60f0408232f7d6340f#code) accepts a signature only if ecrecover returns the owner; it asks no contract signer.
- [approve](https://etherscan.io/address/0x8c17beb69971e127e78c2e60f0408232f7d6340f#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a ParaSpace InitializableImmutableAdminUpgradeabilityProxy whose EIP-1967 slot points to PTokenCApe. permit (PToken.sol, lines 248-280) builds the EIP-712 digest with the owner's nonce and requires owner == ecrecover(digest, v, r, s) (line 277), then sets the allowance. There is no ERC-1271 branch. approve (IncentivizedERC20.sol, lines 169-177) sets the caller's allowance directly, so a holder whose account has real code keeps the same act by a direct call. Solidity's ecrecover forwards all remaining gas, so no fixed gas amount is involved. The proxy's immutable admin 0x11ce60fc... answers admin() and can call upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares only the ecrecover result (line 277), and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: unused address: the proxy is initialized and has a pcAPE supply of about 86,198 at the block, and holds about 16,260 cAPE.
- Ruled out: a fault without migration: ecrecover is Solidity's built-in, which forwards all gas, so the higher price alone breaks nothing.
- Ruled out: rescueTokens (PToken.sol line 370) lets the pool admin move tokens out; it does not bear on the permit notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
