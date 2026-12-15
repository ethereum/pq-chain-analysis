---
id: advancedrealityclashweapon-20bd491f-signed-shortcut-lost
format: 2
title: Weapon NFT holders lose signed transfers if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; direct transfers and approvals still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  name: AdvancedRealityClashWeapon
  label: 'Reality Clash Weapon: RC GUN Token'
  code: verified
  code_url: https://etherscan.io/address/0x20bd491fee75b6af6c2100c83b83312d620f2958#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9686f97daecdfc07e8d567ad0546f1c12b12804'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; their signed transfers
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 1333
  has: address signer = ecrecover(prefixedHash,v,r,s);
  says: getSigner recovers the signer of the prefixed message with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 1306
  has: require (signer != address(0));
  says: provable_transfer reverts when no signer is recovered
  for:
  - evidence-1
  - what
- id: signed-transfer
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  lines:
  - 1308
  - 1314
  has: removeTokenFrom(signer, tokenId);
  says: provable_transfer checks the signed message against the signer's nonce and moves the signer's own token
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-approval
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 1281
  has: operatorApprovals[signer][spender] = approved;
  says: provable_setApprovalForAll sets the signer's operator approval
  for:
  - what
- id: direct-transfer
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 537
  has: _spender == owner ||
  says: transferFrom and safeTransferFrom accept the token's holder as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 418
  has: operatorApprovals[msg.sender][_to] = _approved;
  says: setApprovalForAll sets the caller's own operator approval
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-gate
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  lines:
  - 1301
  - 1303
  has: require (opLevel != 0 && opLevel < 3);
  says: unless normal users are allowed, only an operator of level 1 or 2 may submit a signed transfer
  for:
  - what
- id: pause-guard
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  lines:
  - 1297
  - 1299
  has: whenNotPaused
  says: provable_transfer runs only when the contract is not paused
  for:
  - what
- id: allow-setter
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  lines:
  - 1247
  - 1252
  has: isNormalUserAllowed = _perm;
  says: the owner (onlyOwner, line 1249) decides whether anyone may submit signed calls
  for:
  - notes
- id: unpause
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  lines:
  - 227
  - 229
  has: _paused = false;
  says: the pauser (onlyPauser) can unpause
  for:
  - notes
- id: pauser-set
  source: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  file: AdvancedRealityClashWeapon.sol
  line: 188
  has: pauser = msg.sender;
  says: the pauser is set in the constructor; no other line assigns it
  for:
  - notes
- id: not-paused
  call: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: normal-off
  call: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  fn: isNormalUserAllowed()(bool)
  args: []
  is: false
  says: only operators may submit signed calls at the block
  for:
  - what
- id: operators
  call: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  fn: getOperators()(address[])
  args: []
  is:
  - '0xb9686f97daecdfc07e8d567ad0546f1c12b12804'
  - '0xadf108e265c82b1603d59e63f6b1f0ea5575b650'
  says: two operators are registered at the block, the owner first
  for:
  - what
- id: op-level
  call: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  fn: getOperatorLevel(address)(uint8)
  args:
  - '0xb9686f97daecdfc07e8d567ad0546f1c12b12804'
  is: 1
  says: the owner is an operator of level 1, so it may submit signed calls
  for:
  - what
- id: owner
  call: '0x20bd491fee75b6af6c2100c83b83312d620f2958'
  fn: owner()(address)
  args: []
  is: '0xb9686f97daecdfc07e8d567ad0546f1c12b12804'
  says: the owner at the block, who sets operators and isNormalUserAllowed
  for:
  - what
- id: owner-eoa
  code: '0xb9686f97daecdfc07e8d567ad0546f1c12b12804'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20bd491f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Weapon NFT holders lose signed transfers
    if their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: provable_transfer/provable_setApprovalForAll need ecrecover of the signer (lines 1297-1320, 1333); transferFrom/transfer/setApprovalForAll (447, 1090, 418) do the same acts directly"
  claims: "e2a93f1dbc49711355c8aa5faf6cf472252881c408f495c4ba987e3b806ee0ab"
related: []
---

## What happens

This weapon NFT lets a holder transfer a token or approve an operator by ECDSA signature, or do both by a direct call. It is not paused; only operators, the owner among them, submit signed calls. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [provable_transfer](https://etherscan.io/address/0x20bd491fee75b6af6c2100c83b83312d620f2958#code) recovers the signer with ecrecover and moves the signer's own token.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x20bd491fee75b6af6c2100c83b83312d620f2958#code) let the holder do the same acts from its own account.

## Reviewer notes

### Mechanism

provable_transfer and provable_setApprovalForAll (lines 1266-1320) are whenNotPaused; while isNormalUserAllowed is false the caller must be an operator of level 1 or 2. getSigner (line 1333) recovers the EIP-191 hash with ecrecover; the call requires a non-zero signer and that the message equal the hash of selector word, this address, the signer's nonce and the arguments, then sets the signer's approval or moves the signer's token (removeTokenFrom requires the signer to own it). A signer whose account has real code recovers nothing and the call reverts. transferFrom, transfer and setApprovalForAll do the same acts for the holder by direct call. The owner sets isNormalUserAllowed and the operators; the pauser, fixed at deployment, pauses and unpauses; while paused the owner's setters stop too. At the block: not paused, isNormalUserAllowed false, two operators, the owner (an account without code) at level 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature; getSigner only calls ecrecover (line 1333).
- Ruled out: a stored or replaceable signer key: the recovered address is the acting holder itself.
- Ruled out: a signature relied on later: each signature is checked in the call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
