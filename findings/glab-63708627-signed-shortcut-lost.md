---
id: glab-63708627-signed-shortcut-lost
format: 2
title: gLAB permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x637086278805cee9204f081bb53891e9e528ce82'
  name: gLAB
  code: verified
  code_url: https://etherscan.io/address/0x637086278805cee9204f081bb53891e9e528ce82#code
  copies: 2
  family: ab560b5c9149b4ac8c64d89ca683c37f
  upgradeable: 'no'
  admin: '0x7a1aed0b6964c5beb8016bf80aa24dacd44a7e53'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly instead of signing permits once their account takes real code.
evidence_level: source
checks:
- id: symbol
  call: '0x637086278805cee9204f081bb53891e9e528ce82'
  fn: symbol()(string)
  is: gLAB
  says: the token's symbol is gLAB
  for:
  - what
- id: lab
  source: '0x637086278805cee9204f081bb53891e9e528ce82'
  file: contracts/gLAB.sol
  lines:
  - 9
  - 12
  has: /// @title A wrapper for single-sided LAB staking
  says: the contract is a wrapper for LAB staking
  for:
  - what
- id: permit-ecdsa
  source: '0x637086278805cee9204f081bb53891e9e528ce82'
  file: contracts/libraries/rariERC20.sol
  lines:
  - 141
  - 145
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit recovers the signer with ecrecover, requires it to equal owner, then writes the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x637086278805cee9204f081bb53891e9e528ce82'
  file: contracts/libraries/rariERC20.sol
  lines:
  - 71
  - 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x637086278805cee9204f081bb53891e9e528ce82'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a direct approve succeeds at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x637086278805cee9204f081bb53891e9e528ce82'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gLAB exists
  for:
  - what
- id: pools
  call: '0x637086278805cee9204f081bb53891e9e528ce82'
  fn: pools()(address)
  is: '0xd59bb0523eea8325B25713bBdCA8dF1Ff33951F7'
  says: the pool contract gLAB stakes in
  for:
  - what
- id: poolcount
  call: '0xd59bb0523eea8325b25713bbdca8df1ff33951f7'
  fn: poolCount()(uint256)
  is: '0'
  says: that pool contract has no pools
  for:
  - what
- id: claim-src
  source: '0x637086278805cee9204f081bb53891e9e528ce82'
  file: contracts/gLAB.sol
  lines:
  - 69
  - 71
  has: pools.claim(poolId);
  says: every stake, unstake and migrateSource first claims from the pool
  for:
  - what
- id: stake-rev
  call: '0x637086278805cee9204f081bb53891e9e528ce82'
  fn: stake(uint256)()
  args:
  - '0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: staking reverts at the block
  for:
  - what
- id: gov
  call: '0xd59bb0523eea8325b25713bbdca8df1ff33951f7'
  fn: governance()(address)
  is: '0xc5876776fD064791715Bb4603eb66e53Ba50221c'
  says: the pool contract's governance
  for:
  - what
- id: create-ok
  call: '0xd59bb0523eea8325b25713bbdca8df1ff33951f7'
  fn: createPool(address)(uint256)
  args:
  - '0xc0002949cC0108c56CEdF5b4d925Dd1837F18355'
  from: '0xc5876776fD064791715Bb4603eb66e53Ba50221c'
  is: '0'
  says: governance can create a pool
  for:
  - what
- id: create-other
  call: '0xd59bb0523eea8325b25713bbdca8df1ff33951f7'
  fn: createPool(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'StakingPools: only governance'
  says: only governance can create pools
  for:
  - what
- id: gov-owners
  call: '0xc5876776fd064791715bb4603eb66e53ba50221c'
  fn: getOwners()(address[])
  is:
  - '0x46F5F2BF5950e98c82a09789888f89709eb8973C'
  - '0xeD6CF0c0a0862FD26982B73D825F177C70d057fC'
  - '0x72862DD1b086e21C40f5B05B5B170A2233cC45bC'
  says: the governance is a multisig with three owners
  for:
  - what
- id: gov-o1
  nonce: '0x46f5f2bf5950e98c82a09789888f89709eb8973c'
  min: 1
  says: the first multisig owner has sent transactions
  for:
  - what
- id: gov-o2
  nonce: '0xed6cf0c0a0862fd26982b73d825f177c70d057fc'
  min: 1
  says: the second multisig owner has sent transactions
  for:
  - what
- id: gov-required
  call: '0xc5876776fd064791715bb4603eb66e53ba50221c'
  fn: required()(uint256)
  is: '2'
  says: two of its three owners must confirm
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-63708627, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: gLAB permit ECDSA-only, approve open; dormant (supply 0, pool contract has no pools),
    2-of-3 governance can add pools. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: glab-63708627-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "2028f5efb2cd647908f683f3ff0cbe623d6329329a14b04fb302dda407a712d7"
related: []
---

## What happens

gLAB, a LAB staking wrapper, lets a holder set an allowance by ECDSA permit or by calling approve. No gLAB exists: staking reverts as its pool contract has no pools; that contract's multisig can add them. A holder whose account takes real code loses permit only; EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x637086278805cee9204f081bb53891e9e528ce82#code) recovers the signer with ecrecover and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

permit (rariERC20.sol, lines 119-149) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls the ecrecover builtin (line 141), requires a non-zero result equal to owner (line 143) and writes the allowance. No ERC-1271 path. approve (lines 71-77) sets the caller's allowance with no signature. At the block totalSupply is 0. stake, unstake and migrateSource all call bumpExchangeRate first, which calls pools.claim(poolId) (gLAB.sol line 71); pools is 0xd59bb052 with poolCount 0, so claim(1) hits an invalid opcode and stake reverts. The gLAB owner cannot change pools without migrateSource, which reverts the same way. The pool contract's governance, a 2-of-3 multisig with EOA owners, can call createPool (a call from it succeeds); creating pools up to id 1 would open staking again, so the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 119-149) has none.
- Ruled out: a fixed gas amount: permit uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: the path closed for good: staking reverts today, but the pool contract's live governance multisig can create pools (createPool from it succeeds in a call).
- Ruled out: a signature another party relies on later: a permit is used at once and the holder can reset any allowance by approve, so this is a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
