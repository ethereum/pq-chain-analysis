---
id: sureswap7702account-c869bb98-7702-own-key-only
format: 2
title: SureSwap account loses its own signatures if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; then only SureSwap's bots could move its
  funds.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  name: SureSwap7702Account
  project: sureswap
  code: verified
  code_url: https://etherscan.io/address/0x0055079c877f564f9f624a7b81a3479d8fd05500#code
  copies: 3
  family: '0xb24a6463be0db3b690ce93aab1d8e44c1013cec606f0b3cbe71f64165a249881'
value:
  usd: 12
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out first, before this account takes this logic as real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  is: delegation
  target: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  says: the account's code is an EIP-7702 delegation to the verified SureSwap7702Account logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  is: 1
  says: 'the account has a nonce of 1: an EOA whose key signed its delegation'
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  is: '642401'
  says: the account holds 0.642401 USDC
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  is: '6059305163736492'
  says: the account holds 0.00606 WETH
  for:
  - evidence-3
- id: namesrc
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: contracts/SureSwap7702Account.sol
  line: 7
  has: contract SureSwap7702Account is Simple7702Account {
  says: the verified logic is SureSwap's SureSwap7702Account
  for:
  - name
  - project
  - what
- id: own
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 45
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only if it recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uop
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 37
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by that own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 41
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the account's ERC-1271 reply uses the same own-key check
  for:
  - evidence-1
  - what
- id: ecdsaver
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: (last updated v5.6.0) (utils/cryptography/ECDSA.sol)
  says: the recovery is OpenZeppelin ECDSA v5.6.0, which recovers with ecrecover only
  for:
  - evidence-1
- id: bots
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: contracts/SureSwap7702Account.sol
  lines:
  - 20
  - 26
  has: botRegistry.isAllowedBot(msg.sender),
  says: execution is allowed to the account itself, the EntryPoint, or a bot the registry allows
  for:
  - evidence-2
  - justification
  - what
- id: exec
  source: '0x0055079c877f564f9f624a7b81a3479d8fd05500'
  file: lib/account-abstraction/contracts/core/BaseAccount.sol
  lines:
  - 48
  - 55
  has: _requireForExecute(); bool ok = Exec.call(target, value, data, gasleft());
  says: execute runs any call once _requireForExecute passes
  for:
  - evidence-2
  - what
- id: regimm
  call: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  fn: botRegistry()(address)
  is: '0x000055001393c5b0ea0b8092cf6386a104074d00'
  says: the account's logic trusts the bot registry 0x00005500
  for:
  - evidence-2
  - what
- id: regowner
  call: '0x000055001393c5b0ea0b8092cf6386a104074d00'
  fn: owner()(address)
  is: '0x6d92993a58f6e3708df0f921065c16db826f439a'
  says: the bot registry's owner
  for:
  - evidence-2
- id: ownbot
  call: '0x000055001393c5b0ea0b8092cf6386a104074d00'
  fn: isAllowedBot(address)(bool)
  args:
  - '0x6d92993a58f6e3708df0f921065c16db826f439a'
  is: true
  says: the registry's owner is itself an allowed bot
  for:
  - evidence-2
- id: ownnonce
  nonce: '0x6d92993a58f6e3708df0f921065c16db826f439a'
  is: 198
  says: the registry's owner is a key in use, with a nonce of 198
  for:
  - evidence-2
- id: setbot
  source: '0x000055001393c5b0ea0b8092cf6386a104074d00'
  file: contracts/BotRegistry.sol
  line: 22
  has: function setBotStatus(address bot, bool status) external onlyOwner {
  says: only the registry's owner adds or removes bots
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
- id: ep
  call: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: user operations come through the EntryPoint 0x43370900
  for:
  - notes
- id: epcode
  code: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: contract
  says: the EntryPoint has code, so the signed path is live
  for:
  - notes
- id: deltx
  tx: '0xae62af1fdd996b78ecc7043e4ba426692b48cac1b8146cffbb2fba420a7ab3e2'
  to: '0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd'
  ok: true
  says: the delegation transaction to the account succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c869bb98, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SureSwap 7702 account: own-key OZ ECDSA only, registry bots can still execute; PQ-20 INFORMATIONAL,
    impact liveness. Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account delegates to SureSwap7702Account, whose signatures must recover to address(this) with OZ ECDSA 5.6 only; it breaks only if the account takes this logic as real code, so PQ-20 INFORMATIONAL fits. Impact liveness is right because registry bots can still execute, as the bots, exec and regimm checks show."
  claims: "e90f510cf9d1022bb45d5e2e843f6641a31d52fbe2a5d8927158fe9bfcd97b38"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 3) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "4b8f91d695b4b68ee61acd09c22e9d4abd16a63f1e14366d83bf119e5ff548d7"
related: []
---

## What happens

This account runs SureSwap's account logic through an EIP-7702 delegation, which keeps working. The logic accepts signatures only from the account's own key; bots that SureSwap's registry allows can also run calls. As real code its signatures stop counting; only those bots could then move its funds.

## Evidence

- Its [user operations and ERC-1271 replies](https://etherscan.io/address/0x0055079c877f564f9f624a7b81a3479d8fd05500#code) need a signature that OpenZeppelin ECDSA recovers to the account's own address.
- [execute](https://etherscan.io/address/0x0055079c877f564f9f624a7b81a3479d8fd05500#code) also runs for registry bots; the registry's owner, a key with a nonce of 198, is itself an allowed bot.
- The [account](https://etherscan.io/address/0xc869bb98d295adde2f0beba3f92e7c4c5a7080dd) delegates to this logic, has a nonce of 1 and holds 0.64 USDC and 0.006 WETH.

## Reviewer notes

### Mechanism

The address is an EOA with a nonce of 1 whose code is the EIP-7702 indicator to SureSwap7702Account 0x0055079c (verified). Simple7702Account._checkSignature (line 45) returns ECDSA.recover(hash, signature) == address(this), with OpenZeppelin ECDSA v5.6.0 (ECDSA only, no SignatureChecker, no code-first ERC-1271 path). validateUserOp (line 37, EntryPoint v0.8 0x43370900 only) and isValidSignature (line 41) use it. execute and executeBatch (BaseAccount lines 48-78) run after _requireForExecute, which SureSwap overrides (lines 20-26) to allow the account itself, the EntryPoint, or any address the immutable BotRegistry 0x00005500 allows. The registry's owner 0x6d92993a (an EOA, nonce 198) is an allowed bot and can add or remove bots (setBotStatus, onlyOwner). The signed path is live: no pause, no flag; the EntryPoint has code. As a delegation it keeps recovering under EIP-8151. As real code its own key would recover nothing, EIP-3607 would stop it sending, so only an allowed bot could call execute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key other than the account's own: _checkSignature compares only with address(this) (line 45); there is no stored signer.
- Ruled out: an ERC-1271 or code-first check: the logic uses OpenZeppelin ECDSA.recover (v5.6.0) only; it is the ERC-1271 responder, not a caller of one.
- Ruled out: a direct call by the holder after migrating (signed-shortcut-lost): an account with real code cannot send (EIP-3607), so msg.sender == address(this) is out of reach; the bots' path belongs to SureSwap's operator, not the holder.
- Ruled out: locked funds: the registry's owner is an allowed bot (isAllowedBot true at the block), and the delegation-submitting transaction 0xae62af1f and later batches (for example 0x854d03f5, block 26,291,687) came from that address, so funds stay movable by SureSwap's bots; impact is liveness for the holder.
- Ruled out: breaks-by-itself: the recovery forwards all gas (OpenZeppelin ECDSA, staticcall to the precompile with gasleft); nothing fails with nobody migrating.
- Ruled out: unused-implementation: this row is the account in use (nonce 1, holds USDC and WETH), not the logic 0x0055079c, which is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 3, every account on the delegate at block 26,438,999 (#3670).
