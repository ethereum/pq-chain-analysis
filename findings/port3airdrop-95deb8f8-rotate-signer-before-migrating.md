---
id: port3airdrop-95deb8f8-rotate-signer-before-migrating
format: 2
title: Port3 airdrop claims stop if its manager key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the manager key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  name: Port3Airdrop
  code: verified
  code_url: https://etherscan.io/address/0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5#code
  proxy_of: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  copies: 2
  family: eb1f664e1d320e06f0b5f5b86519d787
  upgradeable: 'yes'
  admin: '0x176d72fdf188119a375eacf01ec82605a5b3c0ff'
value:
  usd: 13
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new manager key with setManager before moving the current manager's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  line: 77
  has: address signer = ECDSA.recover(digest, signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  line: 78
  has: 'require(signer == manager, "Port3Airdrop: invalid signer");'
  says: the recovered address must equal the stored manager
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  line: 175
  has: onlySigner(uint8(_listType), _amount, _signature)
  says: claimToken runs only with a manager-signed claim
  for:
  - what
- id: send
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  line: 207
  has: airdropToken.safeTransfer(msg.sender, claimAmount);
  says: a claim pays the airdrop token to the claiming user
  for:
  - what
- id: setmgr
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  lines:
  - 288
  - 291
  has: manager = _manager;
  says: setManager replaces the manager key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5'
  file: contracts/Port3Airdrop.sol
  line: 71
  has: require(msg.sender == owner, "only admin is allowed");
  says: admin functions such as setManager are for the owner
  for:
  - action
  - evidence-2
- id: mgr
  call: '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  fn: manager()(address)
  is: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  says: the manager key set at the block
  for:
  - what
- id: mgrcode
  code: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  is: empty
  says: the manager account has no code at the block
  for:
  - what
- id: owner
  call: '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  fn: owner()(address)
  is: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  says: the owner that can call setManager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  min: 155
  says: the owner has sent transactions
  for:
  - notes
- id: pool
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  is: '5884240998381395168'
  says: the pool holds about 5.88 PORT3
  for:
  - notes
- id: token
  call: '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  fn: airdropToken()(address)
  is: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  says: the airdrop token is PORT3
  for:
  - notes
- id: stake
  call: '0x95deb8f818f0f01805451fa6bf391b0f97b4d033'
  fn: port3Stake()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no staking contract is set, so transferToStake reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95deb8f8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $13 is 0.0074 ETH that no claim pays and only the owner could move by an upgrade;
    the card should say operator, with the users'' pool being 5.88 unpriced PORT3 that the owner can withdraw; what-2:
    the card calls the path open but does not say that claims have been dormant since early 2025 (last recovery
    at block 21,736,571; 0 calls in 90 days) (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Port3Airdrop (verified, upgradeable proxy): a claim pays PORT3 only when its signature recovers
    (OpenZeppelin ECDSA) to the stored manager; no ERC-1271. The owner (codeless, 155 txs) replaces the manager
    with setManager. It breaks only if the manager''s holder moves that account to real code: migration notice,
    LOW to INFORMATIONAL, same pattern. Reader corrections after the refuter: What happens now says claims are idle
    (no calls in 90 days; the dossier''s last recovery is at block 21,736,571, 2025-01-30) but open; whose users
    removed and left as a question, since the 3 counted is 0.0074 ETH that no claim pays out and whose sender is
    not established (the refuter''s operator reading rests on who can move it, not whose it is). Candidate until
    that question is answered.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimToken carries onlySigner, which requires ECDSA.recover == manager (Port3Airdrop.sol:77-78,175); owner-only setManager (288-291, 71); manager set, no code, pool holds 5.88 PORT3"
  claims: "a595974e654f256b56032442dde00b7e508875667be0af60a7f51477bce9af53"
related: []
---

## What happens

Port3's airdrop pays PORT3 to a listed user whose claim is signed by one manager key (ECDSA). Claims are idle (no calls in 90 days) but open: the manager key is set and has no code. If that account takes real code, claims stop; an EIP-7702 delegation still works. The owner can set a new key.

## Evidence

- [onlySigner](https://etherscan.io/address/0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5#code) recovers the claim signature and requires it to equal the stored manager.
- [setManager](https://etherscan.io/address/0xd4af44041214d97bee2070d7f2ecfcff58e2d5b5#code) lets the owner, an account without real code at the block, replace the manager.

## Reviewer notes

### Mechanism

claimToken and transferToStake (Port3Airdrop.sol, lines 175 and 214) carry the onlySigner modifier (lines 75-80): it builds an EIP-712 digest of the caller, list type and amount, recovers the signer with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 157) and requires it to equal the stored manager. claimToken then pays the vested share in the airdrop token to the caller (line 207). transferToStake needs port3Stake, which is zero at the block, so it reverts; claimToken is the live signed path. setManager (lines 288-291) is onlyAdmin, which checks msg.sender == owner (line 71). At the block the manager is 0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3, an account without code; the owner is 0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8, an account without code that has sent 155 transactions and also owns the proxy admin. The pool holds about 5.88 PORT3 and 0.0074 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a manager with code: onlySigner has none (lines 75-80).
- Ruled out: a closed path: there is no pause, the manager is set, and claimToken has no deadline; the vesting schedules have ended, so a listed user with an unclaimed share can still claim.
- Ruled out: a gas or protocol fault breaking it by itself: ECDSA.recover forwards all gas to the precompile, and no replays are listed for this code.
- Ruled out: a direct path: the owner can move the pool's tokens with withdraw (line 278), but no user can claim without the manager's signature.
- Ruled out: the other address running this code: it is its own row and its state is not described here.

### Questions

- Whose is the 0.0074 ETH it holds (all of the value counted)? No claim pays ETH and withdraw sends only the airdrop token, so only an upgrade could move it; who sent it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
