---
id: accesspoint-27b90afd-signed-shortcut-lost
format: 2
title: Kinto access point loses signed user operations if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed operations stop if the owner key takes real code; the owner can still call execute directly.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27b90afd62e5fc9b1dd22721f385fe1d4349943a'
  name: AccessPoint
  project: kinto
  code: verified
  code_url: https://etherscan.io/address/0x5acee993bf5a75cc4188e7a283326bafc0a40c02#code
  proxy_of: '0x5acee993bf5a75cc4188e7a283326bafc0a40c02'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa000000eaa652c7023530b603844471294b811c4'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before the owner's account takes real code, plan to send execute from it directly instead of signed operations.
evidence_level: source
checks:
- id: recover
  source: '0x5acee993bf5a75cc4188e7a283326bafc0a40c02'
  file: src/access/AccessPoint.sol
  line: 166
  has: if (owner != ECDSA.recover(hash, userOp.signature)) {
  says: a user operation passes validation only when the ECDSA-recovered signer equals the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x5acee993bf5a75cc4188e7a283326bafc0a40c02'
  file: src/access/AccessPoint.sol
  line: 44
  has: if (!(msg.sender == address(entryPoint()) || msg.sender == owner)) {
  says: the caller gate admits the EntryPoint or the owner itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-gate
  source: '0x5acee993bf5a75cc4188e7a283326bafc0a40c02'
  file: src/access/AccessPoint.sol
  lines:
  - 93
  - 98
  has: onlyFromEntryPointOrOwner
  says: execute carries the EntryPoint-or-owner gate
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x27b90afd62e5fc9b1dd22721f385fe1d4349943a'
  fn: owner()(address)
  is: '0xC3C3c33a671f127c9b5709EA4ACd91364107573a'
  says: the stored owner is 0xc3c3...573a
  for:
  - what
  - whose
- id: owner-eoa
  code: '0xc3c3c33a671f127c9b5709ea4acd91364107573a'
  is: empty
  says: the owner account has no code at the block
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27b90afd62e5fc9b1dd22721f385fe1d4349943a'
  is: '713600'
  says: the account holds 0.7136 USDC, the owner's own wallet balance
  for:
  - whose
- id: project
  source: '0x5acee993bf5a75cc4188e7a283326bafc0a40c02'
  file: src/access/AccessPoint.sol
  line: 17
  has: '@kinto-core/interfaces/IAccessPoint.sol'
  says: the verified source imports Kinto's core package
  for:
  - project
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27b90afd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Kinto smart account behind a beacon; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch.
    The owner''s signed operations are recovered in ERC-4337 validation before its code can vouch; it still calls
    execute itself. The refuter agreed with the card. Reader''s correction: the author read it as covered because
    the owner could bundle its own operation; the lead holds that for the owner''s ruling (#3673), so the card stays
    unfixed.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature compares ECDSA.recover with the stored owner (166) in validation; execute accepts the owner directly (42-46, 97)."
  claims: "2e67a9c69833bec5755a3312f6ec9e79481f318eb53915d8e862aa84d491a192"
related: []
---

## What happens

This Kinto smart account runs a user operation only when its stored owner signs it with ECDSA. If the owner's account takes real code, those signatures stop counting: the check runs before any code of the owner. An EIP-7702 delegation keeps working. The owner can still call execute itself.

## Evidence

- [_validateSignature](https://repo.sourcify.dev/contracts/full_match/1/0x5acee993bf5a75cc4188e7a283326bafc0a40c02/) compares the ECDSA-recovered address with the stored owner.
- [execute](https://etherscan.io/address/0x27b90afd62e5fc9b1dd22721f385fe1d4349943a#code) accepts a call from the EntryPoint or from the owner directly.

## Reviewer notes

### Mechanism

The address is a beacon proxy running AccessPoint. validateUserOp (ERC-4337 v0.7 BaseAccount, called by the EntryPoint 0x0000000071727De22E5E9d8BAf0edAc6f37da032) calls _validateSignature (line 159-170), which recovers the signer of the user operation hash with ECDSA and returns SIG_VALIDATION_FAILED unless it equals the stored owner (line 166). The owner is written once by initialize (line 65-67); the proxy is initialized (Initializable slot = 1). execute and executeBatch carry onlyFromEntryPointOrOwner (lines 42-46, 97), so the owner can send the same call itself. Both paths delegate-call only targets the registry allows (line 124). Under EIP-8151 the owner's signature stops recovering once its account has real code, because validation runs before any code of the owner; the direct call is untouched. The owner could also bundle its own operation and vouch in it; whether that counts as a fix is open, so the card stays unfixed. The owner 0xc3c3...573a has no code and nonce 0 at the block; the account's EntryPoint nonce is 23.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has only ECDSA.recover (line 166).
- Ruled out: a lost exit: execute is open to the owner by a direct call (lines 42-46, 97), so this is a lost signed path, not a locked wallet.
- Ruled out: an owner setter: none in AccessPoint; initialize is the only writer and the proxy is already initialized. A registry-allowed workflow run by delegatecall could write storage; which workflows are allowed was not read.
- Ruled out: a fixed gas amount: the recovery uses ECDSA.recover with all gas forwarded, so nothing fails with nobody migrating.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
