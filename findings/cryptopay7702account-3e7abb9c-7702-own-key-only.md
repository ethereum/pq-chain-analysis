---
id: cryptopay7702account-3e7abb9c-7702-own-key-only
format: 2
title: CryptoPay7702Account account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  name: CryptoPay7702Account
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x45126d6de83cba2d2cb01cd6aba6a6063accf079#code
  proxy_of: null
  copies: 26
  family: '0x02d9cefdab6e3d76d6da8e35e3e2eb1d9bc7e471e936be8bb6ec1b69209dcbb1'
  upgradeable: null
  admin: null
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  is: delegation
  target: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  says: the account's code is an EIP-7702 delegation to 0x45126d6d
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  is: '18484630'
  says: the account holds 18.48 USDC
  for:
  - evidence-3
- id: name
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: CryptoPay7702Account.sol
  has: contract CryptoPay7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is CryptoPay7702Account
  for:
  - name
  - what
  line: 19
- id: own
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: CryptoPay7702Account.sol
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 47
- id: uop
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: CryptoPay7702Account.sol
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated with that own-key check
  for:
  - evidence-1
  - what
  line: 39
- id: erc1271
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: CryptoPay7702Account.sol
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
  line: 43
- id: self
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: CryptoPay7702Account.sol
  has: msg.sender == address(this) || msg.sender == address(entryPoint()),
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-2
  - what
  line: 52
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: ep
  call: '0x3e7abb9ceca1785d00ced4901b1db2b135c3488e'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account's EntryPoint is the canonical v0.8 EntryPoint
  for:
  - evidence-2
  - notes
- id: vuo
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: BaseAccount.sol
  has: _requireFromEntryPoint();
  says: validateUserOp runs only for the EntryPoint
  for:
  - notes
  line: 85
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature recovers only address(this) (CryptoPay7702Account.sol:47) for uops and ERC-1271; execute only self or EntryPoint v0.8 (line 52); 18.48 USDC confirmed"
  claims: "813817ac842ccd4a7e23229154dfe02b99ee936887a95d908eac7f16d6092ef1"
related: []
---

## What happens

This account runs CryptoPay7702Account through an EIP-7702 delegation, which keeps working. It accepts user operations and ERC-1271 requests only when they recover to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x45126d6de83cba2d2cb01cd6aba6a6063accf079#code) validates user operations and ERC-1271 requests only when ECDSA recovers the account itself.
- Its [execute](https://etherscan.io/address/0x45126d6de83cba2d2cb01cd6aba6a6063accf079#code) runs only for the account itself or the EntryPoint; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x3e7abb9ceca1785d00ced4901b1db2b135c3488e) delegates to this logic, has nonce 1 and holds 0 ETH and 18.48 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to CryptoPay7702Account 0x45126d6de83cba2d2cb01cd6aba6a6063accf079 (verified). _checkSignature (line 47) returns ECDSA.recover(hash, signature) == address(this); user operations (line 39) and isValidSignature (line 43) use it, and execute and executeBatch require msg.sender to be the account or the EntryPoint (52). No owner, stored key or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x45126d6de83cba2d2cb01cd6aba6a6063accf079; type-4 authorizations since 2026-10-20 show 7 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: _checkSignature compares with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: other entry points. The selectors are execute and executeBatch (self or EntryPoint), validateUserOp (EntryPoint only, own key), isValidSignature (own key), getNonce, entryPoint, supportsInterface, the token-receiver hooks, receive and fallback (move nothing). The EntryPoint is the canonical v0.8 one, whose validation calls this own-key check.
- In use: it holds 18.48 USDC.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 2 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every entry point needs the own key, the account itself or the v0.8 EntryPoint; it holds USDC.
- 2026-12-24: copies 2 -> 26, every account on the delegate at block 26,438,999 (#3670).
