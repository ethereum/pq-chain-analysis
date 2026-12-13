---
id: pendlereusdesy-0707523e-signed-shortcut-lost
format: 2
title: SY reUSDe holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder whose account moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0707523e0cd77d8ed714feadbdd200ccd37432e2'
  name: PendleREUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a#code
  proxy_of: '0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a'
  copies: 6
  family: 7fa5be2fa430db350c86c21dc25fba1c
  upgradeable: 'yes'
  admin: '0x4081eed0f360ccca983d779a0a234d93bae5280c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holder account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a'
  file: flattened/PendleREUSDESY_flattened.sol
  line: 4907
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a'
  file: flattened/PendleREUSDESY_flattened.sol
  line: 4908
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the token owner named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a'
  file: flattened/PendleREUSDESY_flattened.sol
  line: 3737
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a'
  file: flattened/PendleREUSDESY_flattened.sol
  lines:
  - 4169
  - 4171
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x0707523e0cd77d8ed714feadbdd200ccd37432e2'
  fn: name()(string)
  is: SY reUSDe
  says: the proxy is initialized as the SY reUSDe token
  for:
  - what
- id: supply
  call: '0x0707523e0cd77d8ed714feadbdd200ccd37432e2'
  fn: totalSupply()(uint256)
  is: '2631113265956778388400'
  says: holders hold 2,631 SY reUSDe at the block
  for:
  - whose
- id: held
  call: '0xddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0707523e0cd77d8ed714feadbdd200ccd37432e2'
  is: '2631113265956778388400'
  says: the token holds reUSDe equal to its supply, backing the holders' shares
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0707523e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x0707523e is a Pendle SY reUSDe proxy (implementation 0x34c0…9b4a, verified): permit recovers
    the signer with ecrecover and requires the owner, with no ERC-1271 path, so a holder whose account takes real
    code loses permit; approve stays open and the token is not paused. It holds reUSDe equal to its SY supply, so
    the money is the holders''. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner (flattened 4907-4908, no ERC-1271 branch) while approve sets the caller's allowance directly (4169-4171): PQ-19 as claimed"
  claims: "cc924afd91086b976ee23c1f5e4177ab51ef5886dfbbc69098ec46858c8d4ae7"
related: []
---

## What happens

This Pendle SY reUSDe token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account moves to real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

The proxy runs PendleREUSDESY. permit (PendleERC20PermitUpg, lines 4892-4911 of the flattened source) builds the EIP-712 hash, recovers the signer with ECDSA.recover (which calls ecrecover, line 3737) and requires it to equal owner (line 4908) before _approve. There is no ERC-1271 branch. approve (lines 4169-4173) sets the allowance of msg.sender directly. At the block the token is initialized (name SY reUSDe), not paused, has 2,631 SY in supply and holds the same amount of reUSDe.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4892-4911).
- Ruled out: a lost right: approve (lines 4169-4173) gives the same allowance by a direct call, so nothing is locked.
- Ruled out: an unused implementation: the proxy is initialized and holds 2,631 reUSDe at the block (name, supply and balance calls).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (line 3737); the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
