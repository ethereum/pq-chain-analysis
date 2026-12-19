---
id: dfairdrop-f40f6e38-rotate-signer-before-migrating
format: 2
title: Airdrop sign-up stops accepting an admin who moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an admin moves its account to real code; the owner can add a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  name: DfAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with setAdmin before moving an admin's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  line: 507
  has: address src = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v, r, s);
  says: regUser recovers the signer of the registration voucher with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: admins
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  line: 508
  has: require(admins[src] == true);
  says: the recovered address must be an admin
  for:
  - evidence-1
  - justification
  - what
- id: reg
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  line: 510
  has: users[msg.sender].isReg = true;
  says: a valid voucher registers the sender
  for:
  - what
- id: setadmin
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  lines:
  - 530
  - 532
  has: admins[newAdmin] = active;
  says: setAdmin, owner only, adds or removes an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  line: 409
  has: require(msg.sender == owner);
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  fn: owner()(address)
  is: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  is: 28
  says: the owner has sent 28 transactions
  for:
  - notes
- id: owneradmin
  storage: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  slot: '0x643be1d9e2d7b02ba29c32b0a6dca991c11f466b58580af5e44bae447cb5cddc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: admins[owner] (mapping at slot 3) is true
  for:
  - what
- id: open
  call: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  fn: isDealOpen()(bool)
  is: true
  says: the deal is open
  for:
  - notes
- id: max
  call: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  fn: maxCountUsers()(uint256)
  is: 60
  says: 60 places
  for:
  - what
- id: count
  call: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  fn: countRegUsers()(uint256)
  is: 1
  says: 1 user registered
  for:
  - what
- id: final
  call: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  fn: isFinalized()(bool)
  is: false
  says: not finalized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  is: 0
  says: holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  is: 0
  says: holds no USDC, the token it pays profits in
  for:
  - notes
- id: mgr
  call: '0xd757ebb746167495716ef3f11942c429203dbb75'
  fn: dfManagerAddress()(address)
  is: '0xa71fb56349fbec1dedf982b0b43c4b5023bbf4f9'
  says: the finance contract's manager, through which profits are paid
  for:
  - notes
- id: usdtoken
  call: '0xa71fb56349fbec1dedf982b0b43c4b5023bbf4f9'
  fn: usdToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the profit token is USDC
  for:
  - notes
- id: reg-guards
  source: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  file: DfAirdrop.sol
  lines:
  - 500
  - 504
  has: require(countRegUsers < maxCountUsers);
  says: regUser's guards are count, tx.origin, not registered and the voucher's time; no isDealOpen check
  for:
  - what
- id: reg-at
  storage: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: countRegUsers (slot 8) is 1 at the block
  for:
  - what
- id: reg-before
  storage: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  slot: '0x8'
  at: 9871481
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no user was registered before block 9,871,482
  for:
  - what
- id: reg-log
  logs: '0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190'
  topic: '0x89f588d5fb24a2e741349575ab614057fa5376eb8b237e89c775506f98e7a658'
  from: 9871482
  to: 9871482
  count: 1
  says: the only registration (RegNewUser) happened in block 9,871,482 (2020-04-14)
  for:
  - what
- id: owner-before
  nonce: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  at: 12555170
  is: 27
  says: the owner had sent 27 transactions before block 12,555,171
  for:
  - notes
- id: owner-last
  nonce: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  at: 12555171
  is: 28
  says: the owner's 28th and last transaction is in block 12,555,171 (2021-06-02); its nonce is still 28 at the
    pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f40f6e38, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card presents sign-up as open but never states the dormancy: the only registration
    was on 2020-04-14 (block 9,871,482) and the owner last transacted on 2021-06-02 (block 12,555,171); it should
    say the airdrop has been unused since 2020 and that only the owner could revive it (the card was edited after
    this answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DfAirdrop registers a user only with an ECDSA voucher from one of the admins its owner sets (the
    owner is one); no ERC-1271 path. The owner can replace admins, so it breaks only if an admin migrates unprepared:
    a migration notice, PQ-17 INFORMATIONAL (was LOW). Correction from the refuter''s objection: the author wrote
    that sign-up is open, which read as live use; regUser does not check isDealOpen, and the one registration ever
    was at block 9,871,482 (count 0 before, 1 at the pinned block). The card now says only 1 of 60 places was ever
    taken, years ago; the dates are in the notes.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: regUser requires an ecrecover'd admins[] signer (DfAirdrop.sol:507-508); owner setAdmin (530-532) rotates it; node reads owner admin, codeless, 1 of 60 places, deal open"
  claims: "fadec014cd6e46eb4a644c5814dc213e079bbfcaa0983520e0bb2e8bcc1790fd"
related: []
---

## What happens

This airdrop registers a user only with an ECDSA signature from one of the admins its owner sets; the owner is one. Sign-up has room, but only 1 of 60 places was ever taken, years ago. An admin whose account takes real code can no longer sign anyone up; an EIP-7702 delegation keeps working.

## Evidence

- [regUser](https://etherscan.io/address/0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190#code) recovers the signature with ecrecover and requires the signer to be an admin.
- [setAdmin](https://etherscan.io/address/0xf40f6e38703cf25a8eb05f3fb0cd4ee9d7808190#code) lets the owner, an account without code, add or remove admins.

## Reviewer notes

### Mechanism

regUser (DfAirdrop.sol lines 500-514) requires countRegUsers < maxCountUsers, msg.sender == tx.origin, an unused sender and a deadline; it hashes (this, sender, deadline) with sha256, wraps it in the eth_sign prefix, recovers it with ecrecover and requires admins[src]. It then marks the sender registered. Registered users take a share of the contract's USDC through withdrawUserProfit once the owner finalizes. setAdmin (lines 530-532, onlyOwner) sets any address's admin flag; the owner is admins-flagged at the block (mapping slot 3). maxCountUsers is set only by run, which needs the deal closed and not finalized; at the block the deal is open (isDealOpen true, isFinalized false), 60 places, 1 taken. regUser checks the count, tx.origin, prior registration and the voucher's time (lines 500-504), not isDealOpen. countRegUsers (slot 8) was 0 at block 9,871,481 and is 1 at the pinned block; the one RegNewUser log is in block 9,871,482 (2020-04-14). The owner's 28th and last transaction is in block 12,555,171 (2021-06-02).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for an admin with real code: regUser has only ecrecover (lines 506-508), and no other function registers a user.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a rated rechecked signature: a voucher not yet used commits the user to nothing and nothing is paid on it, so an admin voiding it by migrating costs the user no funds.
- Ruled out: a closed path: the deal is open and 59 places remain; the owner is an account without code (nonce 28) that can still add admins.
- Ruled out: other admins: setAdmin emits no event and the mapping is not public, so admins other than the owner cannot be listed; the card names only the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
