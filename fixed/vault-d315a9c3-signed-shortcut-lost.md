---
id: vault-d315a9c3-signed-shortcut-lost
format: 2
title: Vault relayer signatures stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user moving its account to real code loses the signed relayer route; direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xd315a9c38ec871068fec378e4ce78af528c76293#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1028
  whose: users
  basis: held
activity:
  txs_90d: 14939
impact: liveness
action: Before granting a relayer, tell users whose accounts take real code to approve it by setRelayerApproval;
  an EIP-7702 delegation still signs.
evidence_level: source
checks:
- id: recover
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the appended signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: it counts only if the recovered address is the user the call acts for
  for:
  - evidence-1
  - justification
  - what
- id: authfor
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-vault/contracts/VaultAuthorization.sol'
  lines:
  - 115
  - 124
  has: _validateExtraCalldataSignature(user, Errors.USER_DOESNT_ALLOW_RELAYER);
  says: a caller acting for another user must hold the authorizer's permission and either the user's approval or
    the user's appended signature
  for:
  - evidence-1
  - what
- id: self
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-vault/contracts/VaultAuthorization.sol'
  line: 116
  has: if (msg.sender != user) {
  says: a user calling for itself needs no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller-check
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-vault/contracts/VaultAuthorization.sol'
  line: 118
  has: _authenticateCaller();
  says: the relayer's permission is checked before the signature
  for:
  - what
- id: auth-caller
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/Authentication.sol'
  lines:
  - 56
  - 59
  has: _require(_canPerform(actionId, msg.sender), Errors.SENDER_NOT_ALLOWED);
  says: the caller must be allowed the function's action id
  for:
  - what
- id: canperform
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-vault/contracts/VaultAuthorization.sol'
  line: 137
  has: return _authorizer.canPerform(actionId, user, address(this));
  says: that permission is asked of the authorizer
  for:
  - what
- id: setrelayer
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: '@balancer-labs/v2-vault/contracts/VaultAuthorization.sol'
  lines:
  - 96
  - 103
  has: _approvedRelayers[sender][relayer] = approved;
  says: setRelayerApproval records a user's approval of a relayer; a user calling it for itself needs no signature
  for:
  - action
  - justification
  - what
- id: swap-entry
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: contracts/Swaps.sol
  line: 69
  has: authenticateFor(funds.sender)
  says: swap acts for funds.sender through this check
  for:
  - what
- id: batch-entry
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: contracts/Swaps.sol
  line: 122
  has: authenticateFor(funds.sender)
  says: batchSwap acts for funds.sender through this check
  for:
  - what
- id: joinexit-entry
  source: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  file: contracts/PoolBalances.sol
  line: 114
  has: authenticateFor(sender)
  says: joinPool and exitPool act for sender through this check
  for:
  - what
- id: authorizer
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getAuthorizer()(address)
  is: '0xCA19Ed3182E6e591207E959de633a14825Cc123c'
  says: the Vault asks authorizer 0xca19ed31 for permissions
  for:
  - evidence-2
  - what
- id: id-swap
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0x52bbbe29'
  is: '0xcf971c2de80e20e24a4b4bf90e5048619cf23cab504450396a1c9907aeaa0503'
  says: the action id of selector 0x52bbbe29 on this Vault
  for:
  - evidence-2
- id: none-swap
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xcf971c2de80e20e24a4b4bf90e5048619cf23cab504450396a1c9907aeaa0503'
  is: '0'
  says: no account holds the permission for selector 0x52bbbe29, so no relayer can call it for another user at the
    block
  for:
  - evidence-2
  - what
- id: id-batchswap
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0x945bcec9'
  is: '0x4d595fbc29abe3f29b38999a49e3051221fca77cf729ca51ca5d0b45c35a6849'
  says: the action id of selector 0x945bcec9 on this Vault
  for:
  - evidence-2
- id: none-batchswap
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x4d595fbc29abe3f29b38999a49e3051221fca77cf729ca51ca5d0b45c35a6849'
  is: '0'
  says: no account holds the permission for selector 0x945bcec9, so no relayer can call it for another user at the
    block
  for:
  - evidence-2
  - what
- id: id-join
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0xb95cac28'
  is: '0x84b2a74b535bf3de2a252ebccc73ab38e409c5df6ae66299509bbdda0b990eb9'
  says: the action id of selector 0xb95cac28 on this Vault
  for:
  - evidence-2
- id: none-join
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x84b2a74b535bf3de2a252ebccc73ab38e409c5df6ae66299509bbdda0b990eb9'
  is: '0'
  says: no account holds the permission for selector 0xb95cac28, so no relayer can call it for another user at the
    block
  for:
  - evidence-2
  - what
- id: id-exit
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0x8bdb3913'
  is: '0x2a4933a6914916d9dcf1f08473dce094c2ff15177bed9c663a26e6c63477fd0d'
  says: the action id of selector 0x8bdb3913 on this Vault
  for:
  - evidence-2
- id: none-exit
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2a4933a6914916d9dcf1f08473dce094c2ff15177bed9c663a26e6c63477fd0d'
  is: '0'
  says: no account holds the permission for selector 0x8bdb3913, so no relayer can call it for another user at the
    block
  for:
  - evidence-2
  - what
- id: id-setrelayer
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0xfa6e671d'
  is: '0xe547593fb36559b1993e32ea90381178768693e9a1362364720e6f1ccd3bef57'
  says: the action id of selector 0xfa6e671d on this Vault
  for:
  - evidence-2
- id: none-setrelayer
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe547593fb36559b1993e32ea90381178768693e9a1362364720e6f1ccd3bef57'
  is: '0'
  says: no account holds the permission for selector 0xfa6e671d, so no relayer can call it for another user at the
    block
  for:
  - evidence-2
- id: role-admin
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xcf971c2de80e20e24a4b4bf90e5048619cf23cab504450396a1c9907aeaa0503'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the swap permission is administered by the default admin role
  for:
  - what
- id: admin-count
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the authorizer's default admin role has one holder
  for:
  - notes
- id: admin
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xd6Ff6aBb93EF058A474769f0d05C7fEf440920F8'
  says: that holder is 0xd6ff6abb
  for:
  - action
  - what
- id: grant
  selector: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: grantRole(bytes32,address)
  says: the authorizer has grantRole, so its admin can grant a relayer permission
  for:
  - action
  - what
- id: safe-threshold
  call: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
  fn: getThreshold()(uint256)
  is: '4'
  says: the admin is a Safe that needs 4 owner signatures
  for:
  - notes
- id: paused
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - 'false'
  - '1711534835'
  - '1719310835'
  says: the Vault is not paused and its pause window ended in March 2024, so it can no longer be paused
  for:
  - what
- id: no-1271
  bytecode: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  has: 1626ba7e
  absent: true
  says: the Vault's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd315a9c38ec871068fec378e4ce78af528c76293'
  is: '484839280'
  says: the Vault holds 484.839280 USDC
  for:
  - whose
- id: vault-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd315a9c38ec871068fec378e4ce78af528c76293'
  is: '123041121460642963'
  says: the Vault holds 0.123041 WETH
  for:
  - whose
- id: p1-usdc
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getPoolTokenInfo(bytes32,address)(uint256,uint256,uint256,address)
  args:
  - '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03000200000000000000000000'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - '259397056'
  - '0'
  - '22450140'
  - '0x0000000000000000000000000000000000000000'
  says: pool 0x5ee945d9 owns 259.397056 of the Vault's USDC
  for:
  - whose
- id: p1-weth
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getPoolTokenInfo(bytes32,address)(uint256,uint256,uint256,address)
  args:
  - '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03000200000000000000000000'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - '113327147160745684'
  - '0'
  - '22450140'
  - '0x0000000000000000000000000000000000000000'
  says: and 0.113327 of its WETH
  for:
  - whose
- id: p2-usdc
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getPoolTokenInfo(bytes32,address)(uint256,uint256,uint256,address)
  args:
  - '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789000200000000000000000001'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - '179060302'
  - '0'
  - '22055435'
  - '0x0000000000000000000000000000000000000000'
  says: pool 0xa441cf75 owns 179.060302 of the Vault's USDC
  for:
  - whose
- id: p1-name
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: name()(string)
  is: Swaap USDC-WETH Safeguard
  says: the pool is Swaap's USDC-WETH Safeguard pool
  for:
  - whose
- id: p1-supply
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: totalSupply()(uint256)
  is: '2280921203038477935356'
  says: 2,280.92 BPT are outstanding
  for:
  - whose
- id: p1-owner
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: getOwner()(address)
  is: '0xBA1BA1ba1BA1bA1bA1Ba1BA1ba1BA1bA1ba1ba1B'
  says: the pool owner is the delegate-owner placeholder
  for:
  - whose
- id: p1-owner-bal
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
  is: '0'
  says: the team's admin Safe holds none of the BPT
  for:
  - whose
- id: lp-9f88
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f885643734848acb417ea3afce0b7d1160d3561'
  is: '525517281646250341367'
  says: an outside account holds 525.52 BPT
  for:
  - whose
- id: lp-6e4d
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e4d867b0b9da23d0b15e28d1ddc8f382e9e3a5b'
  is: '13834953860366948884'
  says: another holds 13.83 BPT
  for:
  - whose
- id: lp-1343
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1343460682d3dbcc7f6aeac74f209e1e8b712361'
  is: '9642480600111720282'
  says: another holds 9.64 BPT
  for:
  - whose
- id: lp-cb53
  call: '0x5ee945d9bfa5ad48c64fc7acfed497d3546c0d03'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb53a818042db647cb01672751b0e4efca29cf55'
  is: '5285135483631623678'
  says: another holds 5.29 BPT
  for:
  - whose
- id: lp-9f88-code
  code: '0x9f885643734848acb417ea3afce0b7d1160d3561'
  is: delegation
  says: the largest of them is an EIP-7702-delegated user account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d315a9c3, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: not ''not established''. Most of the $1,028 is two Swaap Safeguard pools'' balances (USDC-WETH
    0x5ee945d9: 259.40 USDC, 0.1133 WETH; USDC-USDT 0xa441cf75: 179.06 USDC, 241.99 USDT; the Vault holds 484.84
    USDC, 0.1230 WETH), owned by their BPT holders; four outside accounts hold 554.28 of the USDC-WETH pool''s 2,280.92
    BPT and the pool owner none. Set whose to users (pool LPs) with these checks. (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer V2-style Vault (Swaap): a permitted relayer may act for a user with the user''s approval
    or ECDSA signature (no ERC-1271); users acting for themselves need no signature; no relayer permission is granted
    (dormant, the 4-of-6 admin Safe can grant one); balances are mostly two Swaap pools'' LP funds (users). LOW
    -> INFORMATIONAL PQ-19, liveness. Refuter objected only to whose; the reader set users with its checks and resubmitted
    ACCEPTED.'
related: []
---

## What happens

A relayer the authorizer permits can swap, join or exit for a user who approved it or signed with ECDSA; no relayer holds that permission at the block. A user whose account takes real code loses the signature but can still call the Vault or approve a relayer directly.

## Evidence

- [_authenticateFor](https://etherscan.io/address/0xd315a9c38ec871068fec378e4ce78af528c76293#code) lets a permitted relayer act for a user that approved it or whose appended signature ecrecover matches; the user's own call skips it.
- The Vault's [authorizer](https://etherscan.io/address/0xca19ed3182e6e591207e959de633a14825cc123c#readContract) counts no holder of the swap, batchSwap, joinPool, exitPool or setRelayerApproval permission at the block.

## Reviewer notes

### Mechanism

swap and batchSwap (Swaps.sol 69, 122), joinPool and exitPool (PoolBalances.sol 114) and setRelayerApproval (VaultAuthorization.sol 96-103) run authenticateFor(user). _authenticateFor (115-124) does nothing when msg.sender is the user. Otherwise the caller must hold the function's action id in the authorizer (_authenticateCaller, Authentication.sol 56-59; canPerform, 137), and then either the user approved it by setRelayerApproval or the calldata carries the user's EIP-712 signature with a deadline; EOASignaturesValidator (88-91) recovers it with ecrecover and requires the user's address. Under EIP-8151 that recovery returns nothing for a user whose account has real code, so the signed relayer route fails for it; an EIP-7702 delegation still recovers. The same acts stay open by a direct call, and the user can approve a relayer by calling setRelayerApproval itself. At the block the authorizer (0xca19ed31, Balancer's Authorizer code: same bytecode as 0xa331d84e apart from metadata) has no holder of the five action ids, so no relayer can act for anyone today; its default admin, a 4-of-6 Safe 1.3.0 at 0xd6ff6abb, can grant one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: _isValidSignature calls only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all but 1/64 of the gas; no fixed amount.
- Ruled out: a pause closing the direct path: getPausedState is false and the pause window ended in March 2024, so setPaused(true) reverts.
- Ruled out: manageUserBalance: it lets a relayer act only on the user's setRelayerApproval, with no signature (UserBalance.sol 245-251).
- Ruled out: the path closed for good: no relayer holds a permission at the block, but the authorizer's live admin Safe can grant one, so the card states the dormancy.
- Ruled out: a replay: the dossier lists none, and no recovery by this address is in its traces.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
