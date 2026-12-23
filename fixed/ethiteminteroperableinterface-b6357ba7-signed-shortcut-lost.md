---
id: ethiteminteroperableinterface-b6357ba7-signed-shortcut-lost
format: 2
title: PUMP item holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  name: EthItemInteroperableInterface
  code: verified
  code_url: https://etherscan.io/address/0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3#code
  copies: 247
  family: 77b3789995c53d6f853ed12b8e96652d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  file: EthItemInteroperableInterface.sol
  lines:
  - 985
  - 986
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'INVALID_SIGNATURE');
  says: permit recovers the signer with ecrecover and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-head
  source: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  file: EthItemInteroperableInterface.sol
  line: 977
  has: function permit(address owner, address spender, uint value, uint8 v, bytes32 r, bytes32 s) public override
    {
  says: permit takes no deadline and has no modifier
  for:
  - what
- id: permit-approve
  source: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  file: EthItemInteroperableInterface.sol
  line: 987
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own balance
  for:
  - whose
- id: approve-body
  source: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  file: EthItemInteroperableInterface.sol
  lines:
  - 890
  - 896
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-owner
  selector: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: symbol
  call: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: symbol()(string)
  is: PUMP
  says: the token's symbol is PUMP
  for:
  - what
- id: supply
  call: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: totalSupply()(uint256)
  is: '100000000000000000000'
  says: the token has a supply of 100 units at this address
  for:
  - what
- id: bal-eoa
  call: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76cca1026203ea92ce2504e952e078c2a405d0de'
  is: '15353128713610489436'
  says: an individual account holds about 15.35 PUMP
  for:
  - whose
- id: eoa-code
  code: '0x76cca1026203ea92ce2504e952e078c2a405d0de'
  is: empty
  says: that holder is a plain key account
  for:
  - whose
- id: bal-7702
  call: '0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f6f77c8ecc3828e02cd0bc0d40b24e61291cfbd'
  is: '64824315285003059865'
  says: a delegated account holds about 64.82 PUMP
  for:
  - whose
- id: code-7702
  code: '0x7f6f77c8ecc3828e02cd0bc0d40b24e61291cfbd'
  is: delegation
  says: that holder is a key account with an EIP-7702 delegation
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6357ba7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PUMP item token (''CyberDoge in a CyberTruck''): permit accepts only an ecrecover signature from
    the holder, with no ERC-1271 path, deadline, pause, owner or setter; approve still works directly. Confirmed
    INFORMATIONAL PQ-19, live. whose users: two holders that are not the operator hold 15.35 and 64.82 of the 100
    PUMP. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover only and requires owner (EthItemInteroperableInterface.sol:985-986); direct approve (890-898) remains; permit has no guard, no owner, not upgradeable: live"
  claims: "60b579b69e53d8cd83a6c04d4b851c03d16e0e30f593274939f63fc3192e1cd5"
related: []
---

## What happens

This PUMP item token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit has no pause, deadline or owner check, so it is live and no function can close it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xb6357ba7e2dddd7b0c47c15a7b37f5dd0a8f1db3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 977-987) builds an EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 985), requires it to be non-zero and equal to the holder (line 986), then sets the allowance (line 987). There is no deadline, pause or owner check on the path; init has run (mainInterface is set), and the code is not upgradeable. approve (lines 890-898) sets the caller's own allowance. Neither isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns nothing for such a holder; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 247 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector 1626ba7e nor 20c13b0b is in the runtime code, and permit has no such branch.
- Ruled out: a pause or owner that could close permit: no pause() or owner() selector, and permit reads no flag.
- Ruled out: an unused address: init has run (mainInterface is set) and holders keep balances at the block; the other 246 copies of this code are their own rows.
- Ruled out: a breaking effect with nobody migrating: permit forwards all gas to ecrecover; the family has no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
