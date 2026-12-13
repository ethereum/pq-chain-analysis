---
id: pills-214e98c2-signed-shortcut-lost
format: 2
title: 'Pills token: holders whose accounts take real code lose signed permit'
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  name: Pills
  code: verified
  code_url: https://etherscan.io/address/0x214e98c23d91c8853315ce23c76d6e028181a1e1#code
  copies: 2
  family: aaad20c066471ee733c83a1ea4fcf29e
  upgradeable: 'no'
  admin: '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: set allowances with approve from the account itself before moving the account to real code; relayed
  permit flows need another path.'
evidence_level: source
checks:
- id: permit
  source: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  file: src/pills/ERC4D.sol
  line: 1213
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: cmp
  source: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  file: src/pills/ERC4D.sol
  line: 1237
  has: recoveredAddress != owner_
  says: the recovered address must equal the owner argument, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  file: src/pills/ERC4D.sol
  line: 1029
  has: allowance[msg.sender][spender_] = value_;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: launch
  source: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  file: src/pills/ERC4D.sol
  line: 1721
  has: function launch(uint256 supply721, bool create) external payable onlyOwner
  says: only the owner can launch, which mints the supply
  for:
  - what
- id: name
  call: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  fn: name()(string)
  args: []
  is: Pills
  says: the token is named Pills
  for:
  - what
- id: supply
  call: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no token is minted at the block
  for:
  - what
- id: owner
  call: '0x214e98c23d91c8853315ce23c76d6e028181a1e1'
  fn: owner()(address)
  args: []
  is: '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
  says: the owner is a live address that can call launch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-214e98c2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ''Pills token: holders whose accounts take real code lose signed permit''. A signed shortcut
    (permit or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires recovered == owner_ (ERC4D.sol 1213, 1237), no ERC-1271 branch; approve (1029) stays open; name, supply and owner checks pass."
  claims: "ac4e00a187469d189e8ee97bc6cf23da197bd7ec2d6c56e140476db7402d98b8"
related: []
---

## What happens

Pills is a token whose permit recovers the signer with ecrecover and requires it to equal the owner. A holder whose account takes real code can no longer sign a permit (an EIP-7702 delegation keeps working); approve still works. No token is minted yet; supply is zero until the owner calls launch.

## Evidence

- [permit](https://etherscan.io/address/0x214e98c23d91c8853315ce23c76d6e028181a1e1#code) recovers the signer with ecrecover and reverts unless it equals the owner argument.
- [erc20Approve](https://etherscan.io/address/0x214e98c23d91c8853315ce23c76d6e028181a1e1#code) sets an allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC4D.sol 1191-1245) computes the EIP-712 digest and calls ecrecover directly; line 1237 reverts unless the result equals owner_. There is no ERC-1271 branch. approve/erc20Approve (1019-1034) sets allowance[msg.sender][spender_] with no signature, so the same act stays open. launch (1721) is onlyOwner and mints the supply once; totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 1191-1245).
- Ruled out: funds locked: approve stays open for every holder.
- Ruled out: I did not read token balances or an owner sweep: the card does not claim the contract holds nothing.
- Ruled out: a copy at another address runs the same code; not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
