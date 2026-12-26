---
id: aqrurouter-7fcd7489-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot leave the AQRU vaults'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 1 account with a stake already has some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7fcd748926db454e892b25fe5112f161d414f847"
  name: "AQRURouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fcd748926db454e892b25fe5112f161d414f847#code
  proxy_of: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x93f0e5f1aeb10c3ba10bf07ce97576abcc6d6f8f"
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
  storage: '0x7fcd748926db454e892b25fe5112f161d414f847'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  says: the proxy runs the code at 0xa7d02b4a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  line: 46
  has: require(!AddressUpgradeable.isContract(_msgSender()) || allowList[_msgSender()], "Only user can use this function");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: flatHelper.sol
  line: 563
  has: size := extcodesize(account)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  lines:
  - 112
  - 112
  has: onlyUser
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  lines:
  - 119
  - 119
  has: onlyUser
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  line: 134
  has: uint256 withdrawed = vaults[_vid].withdraw(_amount, _msgSender());
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x93f1a40b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f93733860aee7649534ec09eb98272275532fc6f'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xf9373386 has 0.01 aqruEth shares deposited
  for:
  - notes
- id: plain
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  override:
    '0xf93733860aee7649534ec09eb98272275532fc6f':
      code: '0x00'
  reverts_with: Only user can use this function
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x93f1a40b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000b1a2bc2ec50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xd5bfcba7 has 0.05 aqruEth shares deposited
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  reverts_with: Only user can use this function
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  override:
    '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: allowlist-setter
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  line: 84
  has: function addToAllowList(address _contract, bool flag) external onlyAdmin{
  says: only the router's admin role can put an account on the list
  for:
  - notes
  - evidence-1
- id: not-listed
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  fn: allowList(address)(bool)
  args:
  - '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: false
  says: the depositor with a delegation is not on the list
  for:
  - notes
  - evidence-2
- id: role-1
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdfd9ce31ea6e831304777df4a0f759e7a30c2561'
  is: true
  says: 0xdfd9ce31 holds the router's admin role
  for:
  - notes
- id: role-2
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x069e13bf0d24570be25609b577a0207b9b149d3e'
  is: true
  says: 0x069e13bf holds the router's admin role
  for:
  - notes
- id: role-2-code
  code: '0x069e13bf0d24570be25609b577a0207b9b149d3e'
  is: empty
  says: 0x069e13bf has no code
  for:
  - notes
- id: held-eth
  call: '0x2bddd525da2ae4916d468112acc9450788270cd4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fcd748926db454e892b25fe5112f161d414f847'
  is: 60000000000000000
  says: the router holds 0.06 aqruEth
  for:
  - notes
  - whose
- id: held-wbtc
  call: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fcd748926db454e892b25fe5112f161d414f847'
  is: 71500
  says: the router holds 0.000715 aqruWbtc
  for:
  - notes
  - whose
- id: held-usdc
  call: '0xce0f6cf626e4ee9e3ebee677216fc48f28d54dbe'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fcd748926db454e892b25fe5112f161d414f847'
  is: 29028253
  says: the router holds 29.028253 aqruUsdc
  for:
  - notes
  - whose
- id: proxy-owner
  call: '0x93f0e5f1aeb10c3ba10bf07ce97576abcc6d6f8f'
  fn: owner()(address)
  is: '0xdfd9ce31ea6e831304777df4a0f759e7a30c2561'
  says: the proxy's admin, a ProxyAdmin, is owned by 0xdfd9ce31
  for:
  - notes
  - justification
- id: proxy-owner-code
  code: '0xdfd9ce31ea6e831304777df4a0f759e7a30c2561'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: proxy-owner-nonce
  nonce: '0xdfd9ce31ea6e831304777df4a0f759e7a30c2561'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: head-code
  code: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: usdc-short
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000001baef9d'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  reverts: true
  says: '0xf9373386 cannot take out its 29.03 aqruUsdc today, although it has no code'
  for:
  - notes
- id: usdc-idle
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce0f6cf626e4ee9e3ebee677216fc48f28d54dbe'
  is: 0
  says: 'the aqruUsdc vault holds no USDC itself'
  for:
  - notes
- id: usdc-funded
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000001baef9d'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xc907f62f4fe9c649c5d269ea261fcf599f805dd49d69d3cc899d5ce4ca7564bd': '0x000000000000000000000000000000000000000000000000000000003b9aca00'
  is: 0x
  says: 'with 1,000 USDC in the vault, the same withdrawal goes through'
  for:
  - notes
- id: usdc-funded-coded
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000001baef9d'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xc907f62f4fe9c649c5d269ea261fcf599f805dd49d69d3cc899d5ce4ca7564bd': '0x000000000000000000000000000000000000000000000000000000003b9aca00'
    '0xf93733860aee7649534ec09eb98272275532fc6f':
      code: '0x00'
  reverts_with: Only user can use this function
  says: 'with that USDC, the withdrawal still refuses the account once it has code'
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
  note: "tools/verify_card.py, another model, from --prepare: onlyUser gates withdraw and withdrawAll; a depositor with code is refused, one without passes; 0xd5bfcba7 (delegated) is refused and not on allowList; router holds exactly the shares"
  claims: "dc0a96a546b6ff0527589c74fa0a262871e6336bb9618edef314a1b7b3c3831a"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "c44000be1494c59e3957ed430dac15fc6210730bfa1f4c300750e1318f332218"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The 29.03 aqruUsdc withdrawal reverts because the vault holds no USDC, passes with USDC added, and refuses the account once it has code."
  claims: "a957b1d0c6070d040ebd4399d32669f3bf07bb5fc8310170d2471623cbbfa644"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and the header facts re-ran ok at the card's block. The 12-23 correction since its last outside confirmation adds checks that show what the exit does today for an account with no code (it reverts only for lack of funds, or the other payout refuses code too), and the account census is History. Only the holder who moves its account to code loses, so INFORMATIONAL holds."
  claims: "a957b1d0c6070d040ebd4399d32669f3bf07bb5fc8310170d2471623cbbfa644"
related: []
---

## What happens

This router keeps users' shares in the AQRU vaults and pays them out only when the user itself calls. That call refuses an account that has code. A user whose account moves to code can't leave until the router's admin lets it. 1 staker already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac#code) refuse a caller that has code, unless the admin has put it on a list. No other function returns a deposit.
- [A staker](https://etherscan.io/address/0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69) with 0.05 aqruEth shares deposited already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xa7d02b4a. withdraw and withdrawAll carry onlyUser, which reads the caller's code size, and redeem the caller's vault shares to the caller. The router holds the shares, so a user can't redeem them at the vault itself. onlyUser has no tx.origin half. The router's admin role can put an account on allowList with addToAllowList, and the proxy's admin can replace the code; nothing obliges either to. The role is held by 0xdfd9ce31 and 0x069e13bf, both accounts without code, and 0xd5bfcba7 is not on the list. The proxy's admin is a ProxyAdmin owned by 0xdfd9ce31, an account without code that has sent transactions. No other function of the router moves a deposit.

At the block, two accounts have deposits: 0.06 aqruEth, 0.000715 aqruWbtc and 29.03 aqruUsdc in all, exactly the shares the router holds, the depositors' money. One of them, with 0.05 aqruEth, has code, an EIP-7702 delegation. Some withdrawals revert today, with or without code, because the vault is short of the token: the aqruUsdc vault holds no USDC, and with 1,000 USDC in it the 29.03 aqruUsdc go out to an account without code. Anyone can send the vault tokens. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the accounts with code still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xf9373386, which has no code, can leave, and is refused once it has one byte of code. 0xd5bfcba7 is refused as it is.
- Every account that ever sent the router a transaction was listed, and its deposits in the vaults and its code read at the block; they add up to the shares the router holds.
- The router's events up to the block grant the admin role twice, to 0xdfd9ce31 and 0x069e13bf, and revoke none; no transaction to it called addToAllowList.
- Read at the block: the role holders, the list entry, the router's shares, the ProxyAdmin's owner and that owner's code and nonce.

### History
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, the list's role holders and the proxy's owner added. The counts of 2 depositors and 1 with code stand.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-23: #4825: the withdrawals that revert were replayed with the vault's token balance raised: they pay; one sentence corrected, four checks added.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69.
