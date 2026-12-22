---
id: kronfarm-f13ca739-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their KRON back from KronFarm'
status: candidate
severity: INFORMATIONAL
justification: 'Unstaking is the only way to the staked KRON, and it refuses an account with code; one staker already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf13ca7396a844929b34ecf6ff8555fef1c1efb62"
  name: "KronFarm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf13ca7396a844929b34ecf6ff8555fef1c1efb62#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x53139b858df8ede57862b91fd2126b07c988b704"
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Unstake before the account moves to code; a delegated account can clear its delegation first and then unstake.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  file: KronFarm.sol
  line: 1307
  has: 'require(Address.isContract(_from) == false, "KRON Farm: Contracts are not allowed to unstake!");'
  says: unstakeTokens refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: pay
  source: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  file: KronFarm.sol
  line: 1333
  has: kronToken.mint(address(this), _amount);
  says: unstakeTokens mints the staked KRON back and sends it to the caller
  for:
  - what
  - notes
- id: stake
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  fn: stakingBalance(address)(uint256)
  args:
  - '0x221bc159ad348352d75c61399a8749f5d78ef414'
  is: 14625000000000000000000000
  says: 0x221bc159 has 14,625,000 KRON staked
  for:
  - evidence-2
  - notes
- id: staker-code
  code: '0x221bc159ad348352d75c61399a8749f5d78ef414'
  is: delegation
  says: that staker already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  data: '0x608e4dd00000000000000000000000000000000000000000000c18f6d6b0751352a00000'
  from: '0x221bc159ad348352d75c61399a8749f5d78ef414'
  reverts_with: 'KRON Farm: Contracts are not allowed to unstake!'
  says: that staker's unstaking is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: total
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  fn: totalStakedTokens()(uint256)
  args: []
  is: 129586575830000000290707717
  says: 129,586,575.83 KRON are staked in all
  for:
  - notes
- id: plain
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  data: '0x608e4dd00000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0x5149e991a4953af45d81b8c5b1cffaeb73dd8e64'
  is: 0x
  says: a staker without code can unstake its 2 KRON
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  data: '0x608e4dd00000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0x5149e991a4953af45d81b8c5b1cffaeb73dd8e64'
  override:
    '0x5149e991a4953af45d81b8c5b1cffaeb73dd8e64':
      code: '0x00'
  reverts_with: 'KRON Farm: Contracts are not allowed to unstake!'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

KronFarm takes KRON from stakers and gives it back only when the staker itself calls unstakeTokens. That call refuses an account that has code. A staker whose account moves to code can no longer get its KRON back, and nobody else can release it. One staker's account already has code.

## Evidence

- [unstakeTokens](https://etherscan.io/address/0xf13ca7396a844929b34ecf6ff8555fef1c1efb62#code) checks the caller's code size and refuses any account that has code. No other function returns staked KRON.
- [A staker](https://etherscan.io/address/0x221bc159ad348352d75c61399a8749f5d78ef414) with 14,625,000 KRON staked already has code, a delegation. Its unstaking is refused today.

## Reviewer notes

### Mechanism

stakeTokens burns the staker's KRON, records the amount and mints it xKRON as a receipt; it refuses accounts with code too. unstakeTokens requires that the caller has no code, burns the xKRON (which the staker must have approved) and mints the same KRON back to the caller. The owner has no function that releases a stake.

What it holds for accounts that already have code: 14,625,000 of the 129,586,575.83 staked KRON, about 11%, all for 0x221bc159. Its code is an EIP-7702 delegation, which its key can clear before it unstakes; code adopted in place under EIP-8298 would stay. The other four stakers with a stake (0x7fcca0ed, 0xc0eeeba2, 0x88bc50e2 and 0x5149e991) have no code at the block.

The staked KRON is burned, not held, so the header's value is only the contract's 0.0021 ETH, which is paid out in reward rounds. What a KRON is worth was not established.

The reward rounds, which also stop when a staker's code refuses a small transfer, are another entry of this contract.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x221bc159's unstaking is refused; 0x5149e991, which has no code, can unstake its 2 KRON, and is refused once it has one byte of code.
- Every successful staking transaction was listed, and each staker's stake and code read at the block; the stakes add up to the total.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: found while reading contracts that pay by 2,300-gas transfer; filed as a PQ-26 candidate on the lead's word.
