---
id: dftokenizeddeposit-f3795829-rotate-signer-before-migrating
format: 2
title: Signed profit claims stop if an admin's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin moves its account to real code; the owner can replace admins and holders
  keep a direct claim.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  name: DfTokenizedDeposit
  code: verified
  code_url: https://etherscan.io/address/0xea623d4323a8bb75a841cee793fa72cf0efb5dc3#code
  proxy_of: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbe1a1e7304e397a765ab0837ea2f5cb7b4ca125c'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Have the owner replace any admin key with setAdminPermission before that admin moves its account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  line: 802
  has: address src = ecrecover(
  says: the claim's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: admincheck
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  line: 803
  has: require(admins[src] == true, "Access denied");
  says: the recovered signer must be an admin
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  lines:
  - 797
  - 814
  has: IToken(COMP_ADDRESS).transfer(msg.sender, totalCompProfit);
  says: the signed claim pays the caller USDT and COMP
  for:
  - what
- id: direct
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  lines:
  - 817
  - 823
  has: calcUserProfit(msg.sender, max);
  says: userClaimProfit pays the profit computed on chain, with no signature
  for:
  - justification
  - what
- id: setadmin
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  lines:
  - 137
  - 139
  has: admins[_admin] = _status;
  says: the owner adds or removes an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setadmins
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  lines:
  - 78
  - 79
  has: require(msg.sender == owner, "Permission denied");
  says: onlyOwner lets only the owner call setAdminPermission
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  fn: owner()(address)
  is: '0xdAE0aca4B9B38199408ffaB32562Bf7B3B0495fE'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xdae0aca4b9b38199408ffab32562bf7b3b0495fe'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xdae0aca4b9b38199408ffab32562bf7b3b0495fe'
  is: 2409
  says: the owner has sent 2,409 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notadmin
  call: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  fn: admins(address)(bool)
  args:
  - '0xdAE0aca4B9B38199408ffaB32562Bf7B3B0495fE'
  is: false
  says: the owner itself is not an admin
  for:
  - notes
- id: profit0
  call: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  fn: profits(uint256)(uint64,uint64,uint64)
  args:
  - 0
  is:
  - 10557218
  - 0
  - 1064619
  says: the first profit record
  for:
  - evidence-3
- id: profit1
  call: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  fn: profits(uint256)(uint64,uint64,uint64)
  args:
  - 1
  is:
  - 10573243
  - 0
  - 0
  says: the second profit record
  for:
  - evidence-3
  - what
- id: profit2
  call: '0xf3795829cd1662c089a21568e9d64c145f55445f'
  fn: profits(uint256)(uint64,uint64,uint64)
  args:
  - 2
  reverts: true
  says: there is no third profit record
  for:
  - evidence-3
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3795829cd1662c089a21568e9d64c145f55445f'
  is: 521663
  says: the contract holds 0.521663 USDT
  for:
  - evidence-3
- id: comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3795829cd1662c089a21568e9d64c145f55445f'
  is: 0
  says: the contract holds no COMP
  for:
  - evidence-3
- id: restart
  source: '0xea623d4323a8bb75a841cee793fa72cf0efb5dc3'
  file: DfTokenizedDeposit.sol
  lines:
  - 836
  - 846
  has: profits.push(p);
  says: adminClaimProfit, open to the owner or an admin, adds a new profit record
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3795829, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signed profit path is dormant (only two profit records, the last at block 10,573,243
    in 2020, and no admin shown set); the card should say it is dormant and that the owner could restart it, and
    state whether any admin is set (the card was edited after this answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (admin list not established): dForce tokenized deposit''s signed profit
    claim checks the admins mapping; the live owner can set admins. Corrected after a refuter: the signed claim
    is dormant since block 10,573,243. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "29422207109111fe3186bae2b610767fbfa36f1dbe76e6339ce42956688752ee"
related: []
---

## What happens

Holders claim USDT and COMP profit with an admin's signature, or by a direct claim. The signed claim is dormant, with no profit record since block 10,573,243; the live owner could restart it and set admins. An admin whose account moves to real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [userClaimProfitOptimized](https://etherscan.io/address/0xea623d4323a8bb75a841cee793fa72cf0efb5dc3#code) recovers the signer with ecrecover and requires it to be an admin.
- [setAdminPermission](https://etherscan.io/address/0xea623d4323a8bb75a841cee793fa72cf0efb5dc3#code) lets the owner, an account without code, add or remove admins.
- [The contract](https://etherscan.io/address/0xf3795829cd1662c089a21568e9d64c145f55445f#readProxyContract) holds two profit records, 0.521663 USDT and no COMP.

## Reviewer notes

### Mechanism

The proxy runs DfTokenizedDeposit through its EIP-1967 slot. userClaimProfitOptimized (lines 797-814) requires msg.sender == tx.origin, hashes the contract, the caller, lastIndex and the two amounts, recovers the signer with ecrecover over the eth_sign prefix, and requires admins[src]. It then sets lastProfitDistIndex and pays USDT and COMP from the contract. admins is a stored mapping that the owner sets with either setAdminPermission (lines 137-145). The owner at the block is an account without code with 2,409 transactions. userClaimProfit (lines 817-834) pays the same profit, computed on chain from the deposit token's snapshots, with no signature. There is no pause flag or deadline on either path. The proxy admin can also upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for admins with code: userClaimProfitOptimized compares the ecrecover result with admins[] only (lines 802-803).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards the gas (line 802).
- Ruled out: a signature another party holds and relies on later: the admin's signature is checked and used in the same call, and the direct claim stays open.
- Ruled out: the owner as an admin: admins(owner) is false at the block.

### Questions

- Which addresses are admins at the block? setAdminPermission emits no event, so only the owner's transactions to this proxy show them; if none is set, the signed path is closed until the owner sets one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
