---
id: stakedusde-326f633b-signed-shortcut-lost
format: 2
title: stUSDe permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x326f633b70bc39b5b1ee905120e617715638329e'
  name: StakedUSDe
  code: verified
  code_url: https://etherscan.io/address/0x326f633b70bc39b5b1ee905120e617715638329e#code
  copies: 1
  admin: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve stUSDe spenders by calling approve, not by permit, once a holder's account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x326f633b70bc39b5b1ee905120e617715638329e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x326f633b70bc39b5b1ee905120e617715638329e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: 'a zero recovery is reported as InvalidSignature, which recover turns into the revert "ECDSA: invalid signature"'
  for:
  - justification
  - what
- id: zero-msg
  source: '0x326f633b70bc39b5b1ee905120e617715638329e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'InvalidSignature reverts with "ECDSA: invalid signature"'
  for:
  - notes
- id: approve
  source: '0x326f633b70bc39b5b1ee905120e617715638329e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-direct
  source: '0x326f633b70bc39b5b1ee905120e617715638329e'
  file: contracts/StakedUSDe.sol
  lines:
  - 196
  - 199
  has: _deposit(_msgSender(), receiver, assets, shares);
  says: depositWithSlippageCheck deposits from the caller with no signature
  for:
  - notes
- id: name
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: symbol()(string)
  is: stUSDe
  says: the token's symbol is stUSDe
  for:
  - what
- id: supply
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: totalSupply()(uint256)
  is: '401000000000000000000'
  says: 401 stUSDe exist at the block
  for:
  - what
  - whose
- id: owner-of
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: owner()(address)
  is: '0x3Aa3Fd1B762CaC519D405297CE630beD30430b00'
  says: the contract's owner is 0x3aa3...0b00
  for:
  - what
  - whose
- id: owner-bal
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: '401000000000000000000'
  says: the owner holds the whole stUSDe supply
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-admin
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 'true'
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: asset
  call: '0x326f633b70bc39b5b1ee905120e617715638329e'
  fn: asset()(address)
  is: '0x400835DB609170D1c268bF0d8039b3644Cf7793B'
  says: the vault's asset is the token at 0x4008...793B
  for:
  - notes
- id: asset-name
  call: '0x400835db609170d1c268bf0d8039b3644cf7793b'
  fn: name()(string)
  is: USDe
  says: the asset token is named USDe
  for:
  - notes
- id: asset-held
  call: '0x400835db609170d1c268bf0d8039b3644cf7793b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x326f633b70bc39b5b1ee905120e617715638329e'
  is: '401000000000000000000'
  says: the vault holds 401 of its asset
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
- who: r-326f633b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A copy of the stUSDe vault 0x326f (not Ethena''s: its asset is a USDe copy at 0x4008): OZ 4.9
    permit is ECDSA only (''ECDSA: invalid signature'' on a zero recovery); approve stays open; live. The owner
    (no code, nonce 2544) holds all 401 stUSDe and the admin role (whose = operator). No project set. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live ECDSA-only permit and surviving direct approve; pinned checks establish holdings and owner state, and no duplicate is filed."
  claims: "89e1b993d88a8d4416abe241869d007db3eec313f69635d75b3ed09c5d319cc5"
related: []
---

## What happens

This stUSDe vault token lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner, an account without code, holds all 401 stUSDe.

## Evidence

- [permit](https://etherscan.io/address/0x326f633b70bc39b5b1ee905120e617715638329e#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 4.9 ERC20Permit, lines 58-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then reports InvalidSignature (ECDSA.sol lines 139-141) and recover reverts with "ECDSA: invalid signature" (line 27), so that holder's permits fail. approve (ERC20.sol lines 136-140) sets the same allowance for the caller with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. permit has no pause or other guard, so the path is live. At the block totalSupply is 401e18 and the owner (an account without code, which also holds DEFAULT_ADMIN_ROLE) holds all of it; the vault holds 401e18 of its asset, a token named USDe at 0x4008...793B. depositWithPermit calls that asset's own permit; depositWithSlippageCheck does the same deposit after a direct approve of the asset.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 58-67).
- Ruled out: a rated issue: the recovery uses all gas and no party holds a signature this contract checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has only its deadline and nonce as guards, and the owner holding the supply is an account without code.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots; the contract's own source has no upgrade function.
- Ruled out: the asset's permit used by depositWithPermit: that recovery runs in the asset contract, not here; depositWithSlippageCheck stays open after approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
