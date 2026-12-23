---
id: solclub-501c17b2-signed-shortcut-lost
format: 2
title: SolClub's signed sign-ups stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed sign-ups stop if the owner moves to real code; the owner can still add members by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  name: SolClub
  code: verified
  code_url: https://etherscan.io/address/0x501c17b26029f3a129fd9adeb4b642bd35a35248#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
value:
  usd: 185
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Admit new members with createMember, not signed sign-ups, once the owner's account takes real code.
evidence_level: source
checks:
- id: register
  source: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  file: SolClub.sol
  lines:
  - 264
  - 266
  has: require(recover(keccak256(msg.sender, _username, _endowment), _sig) == owner); newMember(msg.sender, _username,
    _endowment);
  says: register admits the caller only when the recovered signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  file: SolClub.sol
  line: 388
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ECDSA through the precompile
  for:
  - evidence-1
  - what
- id: create
  source: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  file: SolClub.sol
  lines:
  - 238
  - 240
  has: function createMember(address _addr, bytes20 _username, uint64 _amount) public onlyMod { newMember(_addr,
    _username, _amount);
  says: the moderator adds a member through the same newMember with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setmod
  source: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  file: SolClub.sol
  lines:
  - 175
  - 177
  has: function setMod(address _newMod) public onlyOwner { moderator = _newMod;
  says: the owner can name any moderator
  for:
  - action
- id: owner
  call: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  fn: owner()(address)
  is: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  says: the stored owner, whose signature register accepts
  for:
  - evidence-2
  - what
- id: mod
  call: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  fn: moderator()(address)
  is: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  says: the moderator is the owner's account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  is: empty
  says: the owner's account holds no code, so its signatures count today
  for:
  - evidence-2
  - what
- id: period
  call: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  fn: currentPeriod()(uint16)
  is: 1
  says: the club is still in its first period
  for:
  - what
- id: epoch
  call: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  fn: epoch()(uint256)
  is: 1521254659
  says: the current period started at 2018-03-17 02:44 UTC
  for:
  - what
- id: newperiod
  source: '0x501c17b26029f3a129fd9adeb4b642bd35a35248'
  file: SolClub.sol
  lines:
  - 200
  - 201
  has: currentPeriod++; epoch = now;
  says: ending a period raises currentPeriod and resets epoch
  for:
  - what
- id: nonce-now
  nonce: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  is: 10
  says: the owner has sent 10 transactions by the block
  for:
  - what
- id: nonce-2021
  nonce: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  at: 12336951
  is: 10
  says: the owner had already sent all 10 by block 12,336,951 (2021-04-29)
  for:
  - what
- id: nonce-before
  nonce: '0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df'
  at: 12336950
  is: 9
  says: the owner's last transaction is in block 12,336,951 (2021-04-29)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-501c17b2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: SolClub''s register accepts only an ECDSA sign-up from the owner
    (also the moderator), who can still add members directly with createMember. Dormant since 2021. INFORMATIONAL
    PQ-19; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register needs an ECDSA sign-up from the owner, who is also the moderator and can admit the same members with createMember; every check re-ran at the block"
  claims: "2a2093665a9ab70800f318e7e794dc53a4764158f666f09f1867131136e04694"
related: []
---

## What happens

SolClub admits an account holding a sign-up its owner signed with ECDSA; the owner, also moderator, can add members directly. No period has ended since March 2018; the owner last sent in April 2021. If the owner's account takes real code, signed sign-ups stop; an EIP-7702 delegation keeps working.

## Evidence

- [register](https://etherscan.io/address/0x501c17b26029f3a129fd9adeb4b642bd35a35248#code) admits the caller only if the ECDSA signer is the owner; createMember lets the moderator add a member unsigned.
- Owner and moderator are the same [account](https://etherscan.io/address/0x8ac56196ec7e358e2d5b69e3b401dbb17c59c2df), which holds no code.

## Reviewer notes

### Mechanism

register(bytes20,uint64,bytes) (lines 264-267) hashes the caller, username and endowment, recovers the signer with ecrecover (recover, lines 362-390) and requires it to equal the stored owner; it then calls newMember for the caller. createMember (lines 238-240), restricted to the moderator, calls the same newMember for any address with no signature. setMod (lines 175-177) lets the owner name any moderator, and transferOwnership (lines 54-58) lets the owner hand ownership to a new key. At block 26,438,999 the owner and the moderator are the same account 0x8ac5...c2df, which holds no code and has nonce 10, reached at block 12,336,951 (2021-04-29). currentPeriod is 1 and epoch is 1521254659 (2018-03-17), so newPeriod (which sets both) has never run. Under EIP-8151 a signature from an owner whose account has real code recovers nothing, so register refuses it; the owner keeps adding members through createMember.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rotate-only notice (stored key): the owner, who is also the moderator, does the same act directly with createMember, so the signed path is a shortcut, not the only way in.
- Ruled out: an ERC-1271 path for an owner with code: register compares the recovered address with owner and asks nothing else (line 265).
- Ruled out: a failure with nobody migrating: recover forwards all gas to the precompile, and no replay is listed for this code.
- Ruled out: a signature others relied on: a sign-up is used in the same call that checks it.
- Ruled out: separate from the signature: newPeriod pays the owner with a 2,300-gas transfer (line 204), so an owner whose new code needs more gas to receive could not end a period; that is not an effect of the recovery change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
