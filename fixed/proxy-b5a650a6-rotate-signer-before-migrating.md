---
id: proxy-b5a650a6-rotate-signer-before-migrating
format: 2
title: Account refuses its user's signatures once that user moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if its user moves to real code; an admin can first add a backup key that the user signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  name: Proxy
  label: 'created by Nuo Network: Account Factory v2'
  code: verified
  code_url: https://etherscan.io/address/0x78b37409628e10df0b661c6b205b872a4df8dd6e#code
  proxy_of: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  copies: 4360
  family: 076aeff3307ff9ed98702a2679274030
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the user moves to real code, relay its signed addUser for a backup key, or its transferByUser to
  move funds out.
evidence_level: source
checks:
- id: recover
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  line: 358
  has: return ecrecover(_hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: tbu-recover
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  line: 497
  has: address signer = _recoverSigner(actionHash, _signature);
  says: transferByUser recovers the signer of the transfer
  for:
  - evidence-1
- id: tbu-isuser
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  lines:
  - 497
  - 504
  has: if(!isUser[signer]) {
  says: transferByUser transfers only when the recovered signer is a user of the account
  for:
  - action
  - evidence-1
  - what
  - whose
- id: adduser
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  lines:
  - 536
  - 548
  has: isUser[_user] = true;
  says: addUser adds a new user only when the recovered signer is already a user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: changeimpl
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  lines:
  - 667
  - 677
  has: this.changeMasterCopy(_to);
  says: changeImpl replaces the account's code when a user's recovered signature approves it
  for:
  - upgradeable
  - what
- id: onlyadmin
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  line: 426
  has: require(config.isAdminValid(msg.sender), "Account::_ INVALID_ADMIN_ACCOUNT");
  says: these functions are called only by an admin of the Config
  for:
  - action
  - justification
  - what
- id: impl
  call: '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  fn: implementation()(address)
  is: '0x78B37409628e10df0B661C6B205B872a4DF8DD6E'
  says: the account runs the verified Account master copy
  for:
  - evidence-2
  - proxy_of
- id: slot0
  storage: '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  slot: '0x0'
  is: '0x00000000000000000000000078b37409628e10df0b661c6b205b872a4df8dd6e'
  says: the proxy's masterCopy slot holds the Account master copy
  for:
  - proxy_of
- id: users
  call: '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  fn: getAllUsers()(address[])
  is:
  - '0x77e9d79E61A23AB7f63fe2F311ed26ecb9302427'
  says: the account has one user
  for:
  - evidence-2
  - what
  - whose
- id: user-code
  code: '0x77e9d79e61a23ab7f63fe2f311ed26ecb9302427'
  is: empty
  says: the user's address has no code
  for:
  - evidence-2
- id: admin-valid
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: isAdminValid(address)(bool)
  args:
  - '0x3E990e787a88cD4426fB3AF9B90DD1D951E2cb87'
  is: 'true'
  says: 0x3e99... is a valid admin of the account's Config
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x3e990e787a88cd4426fb3af9b90dd1d951e2cb87'
  is: empty
  says: that admin has no code, so it can still send transactions
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  is: '0'
  says: the account holds no WETH
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  is: '0'
  says: the account holds no DAI
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5a650a68f8328090135ea96b4a1455debf72b0e'
  is: '0'
  says: the account holds no USDC
  for:
  - what
- id: tbs
  source: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  file: Account.sol
  lines:
  - 454
  - 469
  has: onlyHandler
  says: transferBySystem moves tokens for an account handler, with no signature
  for:
  - what
- id: tbs-selector
  selector: '0x78b37409628e10df0b661c6b205b872a4df8dd6e'
  fn: transferBySystem(address,address,uint256)
  says: transferBySystem is in the running code
  for:
  - what
- id: cfg-authority
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: authority()(address)
  is: '0xDe4A88ef731cc55450C76E9307A64e94146006f7'
  says: the Config has an authority that can set account handlers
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
- who: r-b5a650a6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: tokens also move without any signature through transferBySystem by a Config account handler;
    the card should say signatures gate user transfers, adding users and code changes, while account handlers can
    move tokens directly (the card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nuo Network account proxy running the Account master copy 0x78b37409: user transfers, new users
    and code changes need an admin to relay an ECDSA signature from its one user, with no ERC-1271. PQ-17 notice,
    INFORMATIONAL: an admin can relay the user''s signed addUser for a backup key first. proxy_of and upgradeable
    are set from implementation(), slot 0 and changeImpl, each with a check. Reader correction from the refuter:
    the card now says account handlers can also move tokens directly through transferBySystem (checks added). Holds
    nothing at the block; the old row''s value did not match.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account requires an admin relaying the user's ECDSA signature; transferBySystem lets handlers move tokens; implementation() and changeImpl back proxy_of and upgradeable"
  claims: "b66ccd2a6a9f4d8e63fda34bcbd533ea826af661007d227c98156944976adf90"
related: []
---

## What happens

Transfers, new users and code changes need an admin to relay a signature from its one user; account handlers can also move tokens directly. If that user's account takes real code, its signatures stop counting; a delegation keeps working. It holds no ETH, WETH, DAI or USDC.

## Evidence

- [transferByUser and addUser](https://etherscan.io/address/0x78b37409628e10df0b661c6b205b872a4df8dd6e#code) recover the signature with ECDSA and act only when the signer is a user of the account.
- The [account](https://etherscan.io/address/0xb5a650a68f8328090135ea96b4a1455debf72b0e#readProxyContract) runs that code and lists a single user, an address with no code.

## Reviewer notes

### Mechanism

The address is a masterCopy proxy (slot 0) to the verified Account at 0x78b37409. transferByUser, addUser, removeUser and changeImpl are onlyAdmin (config.isAdminValid(msg.sender), line 426); each recovers the signer of an eth-signed hash of the action with ecrecover (ECRecovery.recover, line 358) and acts only if isUser[signer] (lines 497-499, 536-548, 667-677); on a miss it logs an error and returns. The account was initialized for one user, 0x77e9d79e, an address with no code and nonce 0 at the block. Its Config 0x431f429035 has seven admins and admin control is not disabled; admin 0x3e990e78 is a valid admin with no code. So before the user moves to real code, an admin can relay a user-signed addUser for a backup key, or a transferByUser that empties the account.

### Checks

- Header facts: this address alone, at block 26,438,999; 4,360 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: recover calls ecrecover only, and the result is compared with isUser directly (lines 358, 499, 538, 669).
- Ruled out: a direct call by the user: every user action is onlyAdmin (line 426), so the user has no call of its own that replaces the signed path.
- Ruled out: transferBySystem: it moves tokens for an account handler of the Config, not for the user (line 431); the Nuo Reserve is not a handler at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: unused implementation: this address is an initialized proxy with its own user, not the master copy.
- Ruled out: 4,359 other accounts run the same master code with their own users and holdings; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
