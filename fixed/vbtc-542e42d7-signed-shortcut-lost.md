---
id: vbtc-542e42d7-signed-shortcut-lost
format: 2
title: vBTC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  name: VBTC
  code: verified
  code_url: https://etherscan.io/address/0x542e42d7a880643b17a4e038a51e4687e19ece6e#code
  copies: 2
  family: 3f308682dd618bf8b23a51f19682944e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell vBTC holders to approve spenders with a direct approve call once their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  fn: name()(string)
  is: vBTC Pool
  says: the token calls itself vBTC Pool
  for:
  - what
- id: recover
  source: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  file: VBTC.sol
  line: 1322
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  file: VBTC.sol
  line: 1323
  has: require(signatory != address(0) && signatory == owner, "Invalid signature");
  says: the recovered address must equal the owner named in the call, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  file: VBTC.sol
  lines:
  - 689
  - 691
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  file: VBTC.sol
  line: 1312
  has: require(deadline >= block.timestamp, "Expired");
  says: the only guard before the recovery is the signature's own deadline
  for:
  - notes
- id: paused
  call: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - notes
- id: shutdown
  call: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  fn: stopEverything()(bool)
  is: false
  says: the pool is not shut down at the block
  for:
  - notes
- id: supply
  call: '0x542e42d7a880643b17a4e038a51e4687e19ece6e'
  fn: totalSupply()(uint256)
  is: 744469186998268
  says: vBTC shares are outstanding at the block
  for:
  - notes
- id: wbtc-no-permit
  selector: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the WBTC token has no permit function, so depositWithPermit cannot use a signature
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
- who: r-542e42d7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: vBTC permit ECDSA-only, approve open, not paused; depositWithPermit uses no signature
    (WBTC has no permit). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vbtc-542e42d7-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "20a4bdf9ba0bad112aabaecc08184c23409e95b31db8eb634879a3422569b6b3"
related: []
---

## What happens

The vBTC Pool share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x542e42d7a880643b17a4e038a51e4687e19ece6e#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x542e42d7a880643b17a4e038a51e4687e19ece6e#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (VBTC.sol lines 1303-1326) requires deadline >= block.timestamp (line 1312), builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 1322), requires it to be nonzero and equal to owner (line 1323), then calls _approve(owner, spender, amount). No pause, shutdown or role modifier guards permit; paused and stopEverything are both false at the block anyway. There is no ERC-1271 branch. approve (lines 689-692) calls _approve(_msgSender(), spender, amount) with no signature, so a holder whose account has real code still approves directly. totalSupply is 744,469,186,998,268 (18 decimals) at the block, so shares are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 1303-1326).
- Ruled out: a guard that already closes permit: permit carries no whenNotPaused or whenNotShutdown modifier, and paused() and stopEverything() are false at the block.
- Ruled out: depositWithPermit as a second signed path here: it calls permit on the WBTC token, whose code has no permit selector (0xd505accf), so it does not recover a signature in this contract.
- Ruled out: a rated issue: nothing breaks with nobody migrating; the recovery uses a plain ecrecover call with all gas forwarded by the compiler, and the dossier lists no replays or recent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
