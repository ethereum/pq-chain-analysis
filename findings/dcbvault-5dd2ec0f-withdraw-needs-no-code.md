---
id: dcbvault-5dd2ec0f-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 1 account with a stake already has some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96#code
  proxy_of: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009847526aea83fee3a442f1fc77b4eb794c1f0f94'
  says: the proxy runs the code at 0x9847526a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 52
  has: require(!msg.sender.isContract(), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 45
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 218
  - 218
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 121
  - 121
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 240
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: their-code
  code: '0x1591560fc90459467edc2319adaa8438bc13a306'
  is: delegation
  says: the staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
- id: their-stake
  call: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  data: '0xb9d02df400000000000000000000000000000000000000000000000000000000000000000000000000000000000000001591560fc90459467edc2319adaa8438bc13a306'
  is: '0x00000000000000000000000000000000000000000000174b1ca8ab05a8c000000000000000000000000000000000000000000000000000000000000065daa81f00000000000000000000000000000000000000000000174b1ca8ab05a8c000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x1591560f has 110,000 vault shares in pool 0
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a968163f0a57b400000'
  from: '0x1591560fc90459467edc2319adaa8438bc13a306'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a968163f0a57b400000'
  from: '0x1591560fc90459467edc2319adaa8438bc13a306'
  override:
    '0x1591560fc90459467edc2319adaa8438bc13a306':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: exit-harvest
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 249
  has: function harvest(uint256 _pid) public notContract whenNotPaused {
  says: harvest carries the same check
  for:
  - notes
- id: origin
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 53
  has: require(msg.sender == tx.origin, "proxy contract not allowed");
  says: the check also requires the caller to be the transaction's sender
  for:
  - notes
- id: rescue
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 177
  has: bool success = token.transfer(address(owner()), _amount);
  says: the owner's transferToken sends tokens only to the owner
  for:
  - notes
  - evidence-1
- id: masterchef
  call: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  fn: masterchef()(address)
  is: '0x6b96e21f149799c0f8dd0888f032bc6aa15facf7'
  says: the vault stakes in the master contract at 0x6b96e21f
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0x6b96e21f149799c0f8dd0888f032bc6aa15facf7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e23fa346eac4316bc2b070382461cd78c078a9e9'
  says: the master contract is a proxy that runs the code at 0xe23fa346
  for:
  - notes
- id: mc-rescue
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 108
  has: bool success = token.transfer(address(owner()), _amount);
  says: the master contract's transferToken sends tokens only to its owner
  for:
  - notes
  - evidence-1
- id: mc-unstake
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 340
  has: User storage user = users[_pid][msg.sender];
  says: the master contract's unStake pays only the staker that calls it, here the vault
  for:
  - notes
- id: pool-0
  call: '0x6b96e21f149799c0f8dd0888f032bc6aa15facf7'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 90
  - 90
  - 112690230719618319704223
  - 1708503635
  - 1717395300
  - 2000000000000000000000000
  - '0x5c39ef4bda89a9d7edb18a16e53c97d5d32245f6'
  says: pool 0 of the master contract stakes VV (0x5c39ef4b)
  for:
  - notes
- id: held-0
  call: '0x5dd2ec0f456a5dea2080c0cd1f56e8bb67cb2e96'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 112690230719618319704223
  says: the vault's stake in pool 0 is 112,690.23 VV
  for:
  - notes
  - whose
- id: mc-held
  call: '0x5c39ef4bda89a9d7edb18a16e53c97d5d32245f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b96e21f149799c0f8dd0888f032bc6aa15facf7'
  is: 109150060562376617717316
  says: the master contract holds 109,150.06 VV for all its stakers
  for:
  - notes
- id: proxy-owner
  call: '0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4'
  fn: owner()(address)
  is: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  says: the proxy's admin, a ProxyAdmin, is owned by 0x78b4fa34
  for:
  - notes
  - justification
- id: proxy-owner-code
  code: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: proxy-owner-nonce
  nonce: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: head-code
  code: '0x1591560fc90459467edc2319adaa8438bc13a306'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29fd6-ddf4-749b-9ec1-29aacddc4e9c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw; the vault's one staker, delegated, is refused today and passes once its delegation is cleared; transferToken pays only owners; ProxyAdmin owner is live"
  claims: "3e9b314d58332a18b9a3fa1684d06d7464c5e38d812fc54e9de9500187469de3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "866eabc2b5a6e4bf017804d66abf90957252183ce84f5a29f2bd188db99833da"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 1 staker already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x9847526aea83fee3a442f1fc77b4eb794c1f0f94#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x1591560fc90459467edc2319adaa8438bc13a306) with 110,000 vault shares in pool 0 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x9847526a. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0x6b96e21f, itself a proxy, not here: its pool 0 stakes VV, 112,690.23 VV recorded for this vault, the stakers' money; the master contract holds 109,150.06 VV for all its stakers. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 1 account has a stake in 1 pool; that account has code, an EIP-7702 delegation. Taking out 50,000 of its 110,000 shares works once the delegation is cleared; taking out all of them fails today even then, with "Not enough funds in treasury". A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x1591560f is refused as it is, and can leave once its delegation is cleared.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stake, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. The count of 1 staker with code stands.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 1 account; at 26,699,774, 1 has an EIP-7702 delegation: 0x1591560fc90459467edc2319adaa8438bc13a306.
