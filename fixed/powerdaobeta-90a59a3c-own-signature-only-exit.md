---
id: powerdaobeta-90a59a3c-own-signature-only-exit
format: 2
title: PowerDAO stakers' votes need a vouch once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A staker's vote exists only as an ECDSA signature; real code stops the recovery. Voting or vouching
  first avoids it.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  name: PowerDAOBeta
  project: unipower-network
  code: verified
  code_url: https://etherscan.io/address/0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote before your account takes real code; a wallet that vouches for the vote signature in the same transaction
  also works.
evidence_level: source
checks:
- id: recover
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  line: 143
  has: return ecrecover(prefixedHash, v, r, s);
  says: each vote signature is recovered with the precompile and nothing else; there is no fallback for an account
    that holds code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tally
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  line: 87
  has: require(tally >= ((powerLock.totalStakePower() + staticPower.totalSupply()) * 50) / 100);
  says: a proposal other than the test one needs signatures covering half of the staked POWER and StaticPower supply
  for:
  - justification
  - what
- id: stake-lookup
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  lines:
  - 80
  - 83
  has: tally += powerLock.playersStakePower(user);
  says: each recovered address's PowerLock stake and StaticPower balance are summed as its vote
  for:
  - evidence-2
  - what
- id: batch-revert
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  lines:
  - 75
  - 78
  has: require(user > previousAddress);
  says: signatures must recover in increasing order above zero, so one that recovers nothing reverts the whole execution
  for:
  - what
- id: liquidity-exit
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  lines:
  - 90
  - 94
  has: liquidity.transfer(proposal.recipient, proposal.liquidityRemoved);
  says: the proposal payout is the only transfer of the Uniswap V2 liquidity in this contract
  for:
  - what
- id: sweep-power-only
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  lines:
  - 62
  - 65
  has: power.transfer(recipient, amount);
  says: the operator's sweep function moves POWER only and cannot move the Uniswap V2 liquidity
  for:
  - notes
- id: erc1271
  selector: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code, so there is no signature check for an account
    with code
  for:
  - notes
- id: num-proposals
  call: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  fn: numProposals()(uint256)
  is: 2
  says: two proposals exist
  for:
  - evidence-1
  - what
- id: proposal-0
  call: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  fn: proposals(uint256)(address,uint200,uint40,bool,address,string,string)
  args:
  - 0
  is:
  - '0xc951D3463EbBa4e9Ec8dDfe1f42bc5895C46eC8f'
  - 1000000000000000000
  - 1613755654
  - true
  - '0xC73bb871DBf66958242DeBA79E4dB19bc2934513'
  - Test Proposal
  - Vote yes ⚡
  says: the test proposal is fully executed
  for:
  - evidence-1
  - what
- id: proposal-1
  call: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  fn: proposals(uint256)(address,uint200,uint40,bool,address,string,string)
  args:
  - 1
  is:
  - '0xc951D3463EbBa4e9Ec8dDfe1f42bc5895C46eC8f'
  - 43800000000000000000
  - 1614251934
  - true
  - '0x101210a79e3e0620bCAfb771bCddf1B5EA72584D'
  - Distribute $5600 for trading fees
  - Last week's uniswap fees were roughly $5600, so we want trial distributing this liquidity (1.6 eth + 2.1k power)
    to the dapps this week
  says: the liquidity-distribution proposal is fully executed
  for:
  - evidence-1
  - what
- id: next-removal
  storage: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  slot: 4
  is: 1614338334
  says: the removal cooldown timer reads 1,614,338,334, a 26 February 2021 timestamp
  for:
  - evidence-1
- id: deposit-setting
  storage: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  slot: 1
  is: 100000000000000000000
  says: the proposal deposit stands at 100 POWER
  for:
  - notes
- id: deposit-default
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  line: 13
  has: uint256 proposalDeposit = 50 * (10 ** 18);
  says: the deposit was deployed at 50 POWER
  for:
  - notes
- id: deposit-cap
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  line: 40
  has: require(newCost <= 500 * (10 ** 18));
  says: the operator may raise the deposit to at most 500 POWER
  for:
  - notes
- id: power-balance
  call: '0xf2f9a7e93f845b3ce154efbeb64fb9346fcce509'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  is: 0
  says: the contract holds no POWER at the block
  for:
  - notes
- id: univ2-balance
  call: '0x49f9316eb22de90d9343c573fbd7cc0b5ec6e19f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  is: 100000000000000000
  says: the contract holds 0.1 of the Uniswap V2 liquidity token at the block
  for:
  - notes
- id: staked-total
  call: '0xae7b530be880457523eb46d8ec6484e067c018b4'
  fn: totalStakePower()(uint256)
  is: 21039028500000000000000
  says: the staking contract still reports 21,039 units of stake power
  for:
  - what
- id: static-supply
  call: '0xbab61589f963534460e2764a1c0d840b745a9140'
  fn: totalSupply()(uint256)
  is: 80990604721944657841698
  says: the StaticPower supply is about 80,991 units at the block
  for:
  - what
- id: team
  source: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  file: PowerDAOBeta.sol
  line: 3
  has: UniPower.Network - PowerDAO beta
  says: the contract's header names UniPower.Network as its team
  for:
  - project
- id: eip8151-vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended change still recovers an EIP-7702 delegation and lets an account's own code vouch for one signature
    in the same transaction
  for:
  - action
  - justification
  - what
- id: operator-stake
  call: '0xae7b530be880457523eb46d8ec6484e067c018b4'
  fn: playersStakePower(address)(uint256)
  args:
  - '0xc951d3463ebba4e9ec8ddfe1f42bc5895c46ec8f'
  is: 4200000000000000000
  says: the operator account holds 4.2 units of stake power
  for:
  - notes
- id: operator-static
  call: '0xbab61589f963534460e2764a1c0d840b745a9140'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc951d3463ebba4e9ec8ddfe1f42bc5895c46ec8f'
  is: 1525248477767620157797
  says: the operator account holds about 1,525 units of StaticPower
  for:
  - notes
- id: operator-delegation
  code: '0xc951d3463ebba4e9ec8ddfe1f42bc5895c46ec8f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the operator account holds an EIP-7702 delegation, which the change still recovers
  for:
  - what
- id: slot0-blobby
  storage: '0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e'
  slot: 0
  is: 1149331909892156450822818832394848157756310350991
  says: the stored operator address, set at deployment from the transaction sender, is 0xc951…ec8f
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90a59a3c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A PowerDAO staking-and-proposals contract, verified source at the block and dormant-but-restartable:
    a liquidity release needs signatures covering half of live staking power, both recorded proposals read executed,
    and the removal timer still holds its February 2021 value; new proposals can be started and both staking totals
    remain positive. PQ-16, INFORMATIONAL migration notice, impact liveness. The census''s not-covered (third-party)
    reading corrected to covered on the author''s and refuter''s joint reading: the exit''s entry restricts which
    account submits it not at all, so the staker''s own wallet can be the transaction''s entry, vouching for its
    own vote signature first; the exit carries no deadline, a failed submission is retryable, and each signer is
    the loser of their own vote, so no fixed other party''s signature stands in the way. The card therefore carries
    no unfixed reason and waits for the lead''s sweep to move it to fixed/. The refuter agreed after 18 checks.
    Open: whether the contract ever approved a spender for its tokens (a second way out), and how much of the roughly
    102,030 power sits with accounts that can still sign.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The unrestricted entry, the recovery and tally lines, and the executed-proposals state settle the card; the staker's own wallet can vouch first, so the covered reading holds."
  claims: "1c7d6cc5a3f77757a59c577f7b0a19d4adeb121e62ccd4413ae72e80f3eb1e19"
related: []
---

## What happens

Liquidity leaves only through proposals whose signatures cover half of the staked POWER and StaticPower supply. A staker whose account takes real code can no longer vote unless their wallet vouches for the vote in the same transaction. An EIP-7702 delegation still works; no proposal is pending.

## Evidence

- Both proposals read executed at the block and the contract's removal timer still holds its 26 February 2021 value: [the contract's verified code](https://etherscan.io/address/0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e#code)
- Each vote signature is recovered with the precompile and the tally reads the signer's stake live: [the contract's verified code](https://etherscan.io/address/0x90a59a3c0e025a8f9e4c20d4ddcf54ebc5e22e7e#code)

## Reviewer notes

### Mechanism

startProposal records a proposal once the caller has approved and paid the deposit (100 POWER at the block, settable by the operator up to 500), with a recipient, a liquidity amount and an expiration the execution does not compare with the block time. executeProposal recovers each 65-byte signature with the precompile over a prefixed hash of “powerdao” and the proposal id, requires the recovered addresses in increasing order, and sums each one's PowerLock stake and StaticPower balance; a proposal other than the test proposal 0 must reach half of the staked total plus the StaticPower supply. A recovery that returns nothing reverts the whole call: a real-code account's signature cannot be submitted alongside others. If the proposal removes liquidity and the cooldown timer has passed, the Uniswap V2 liquidity goes to the recipient and the deposit returns to the creator. An account that takes real code stops recovering; an EIP-7702 delegation still recovers, and the amended change lets the account's own code vouch for one signature in the same transaction. The operator account, the creator of both proposals, holds about 1,529 of the roughly 102,030 power units and already holds an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An alternative check for an account that holds code: the recover function calls the precompile directly, and the final ERC-1271 selector is absent from the runtime code.
- Ruled out: A signature rechecked after reliance: the recovery and the release happen in the same call, and both recorded proposals were executed at the block.
- Ruled out: A closed path: no proposal is pending, but a new one can be started by paying the deposit, and both staking totals it must reach are still positive.
- Ruled out: A second exit for the liquidity: the proposal payout is this contract's only transfer of it; the operator's sweep moves POWER only, and none is held. An approval to a spender is asked below.
- Ruled out: The census read the amended text as not covering this contract (a third party loses). The party that loses the act is the voting staker, whose own code can vouch for the vote signature in the same transaction, and a failed submission can be retried (nothing binds it to a deadline or consumes it); this card reads as covered.
- Ruled out: No gas amount is fixed on the precompile call, and the dossier lists no replay of this contract's transactions.

### Questions

- Has this contract ever approved a spender for its POWER or Uniswap V2 tokens? An allowance would be another way for tokens to leave.
- How much of the roughly 102,030 power units sits with accounts that can still sign, and how much with accounts that have taken real code? It is readable only address by address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
