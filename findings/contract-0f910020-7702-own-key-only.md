---
id: contract-0f910020-7702-own-key-only
format: 2
title: CryptoPay7702Account account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  code: verified
  code_url: https://etherscan.io/address/0x45126d6de83cba2d2cb01cd6aba6a6063accf079#code
  copies: 26
  family: '0x02d9cefdab6e3d76d6da8e35e3e2eb1d9bc7e471e936be8bb6ec1b69209dcbb1'
value:
  usd: 109
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: delegation
  target: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  says: the account's code is an EIP-7702 delegation to 0x45126d6d
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: 4
  says: 'the account''s nonce is 4: it has sent transactions with its own key'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: '21568464335182077'
  says: the account holds 0.0216 ETH
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: '70195322'
  says: the account holds 70.195322 USDC
  for:
  - evidence-2
- id: ep
  call: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  fn: entryPoint()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: the account's logic trusts EntryPoint v0.8
  for:
  - evidence-3
- id: tx
  tx: '0xb8eac497fa44bea9c792b0ec505c6215a33e7c479ef9bdac3f041f73881af50d'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps call to the EntryPoint carrying this account's user operation succeeded
  for:
  - evidence-3
- id: name
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 19
  has: contract CryptoPay7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is CryptoPay7702Account
  for:
  - what
- id: own
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 47
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only when it recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 39
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: a user operation validates only through that check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 43
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the account's ERC-1271 answer uses the same check
  for:
  - what
- id: exec
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  lines:
  - 50
  - 55
  has: msg.sender == address(this) || msg.sender == address(entryPoint()),
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-1
  - what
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f910020, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: an identical user operation of a copy (same logic, bundler, paymaster and gas
    limits) reverts in a replay under EIP-8151 alone; the card treats this account as breaking only if it migrates,
    and a rated activation finding (cause, likely the tight verification gas limits, to be established) is missing'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to CryptoPay7702Account, which accepts only signatures recovering
    the account itself; its 0.0216 ETH and 70 USDC would lock if it took that logic as real code. PQ-20, INFORMATIONAL
    (re-rated from LOW), funds-locked. Refuter''s objection (a user operation of copy 0x0b890475 reverts under EIP-8151
    alone) is a different issue at a different address: it is added as row sender-gas-limits|0x0b890475 rather than
    folded into this notice; this address''s own sender-gas-limits row was settled removed earlier by reader-2.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CryptoPay7702Account.sol:47 accepts only ECDSA.recover == address(this) for userOps and ERC-1271; execute limited to self/EntryPoint (50-55); node confirms delegation, balances and USDC userOp tx."
  claims: "a822076542009f9ca5338fae91ebdea78c5b00501e8402d99f40fc83b73c0896"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 26, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "62d223a7e171c6429bba4e4ab838fad927807c017fb3e7ddcc00bd58797a6c43"
related: []
---

## What happens

This account runs CryptoPay7702Account through an EIP-7702 delegation, which keeps working. Its user operations and signature checks accept only a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x45126d6de83cba2d2cb01cd6aba6a6063accf079#code) accepts a signature only when ECDSA recovers the account's own address; execute runs only for the account or the EntryPoint.
- The [account](https://etherscan.io/address/0x0f91002050055beb999df9ed3a1bb201767410f7) delegates to this logic, has nonce 4 and holds 0.0216 ETH and 70.20 USDC.
- In a [recent transaction](https://etherscan.io/tx/0xb8eac497fa44bea9c792b0ec505c6215a33e7c479ef9bdac3f041f73881af50d) the EntryPoint runs a user operation of this account that sends USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to CryptoPay7702Account 0x45126d6de83cba2d2cb01cd6aba6a6063accf079 (verified, no admin, immutable EntryPoint v0.8 0x4337084d...). validateUserOp (BaseAccount lines 80-89) calls _validateSignature (line 39), which accepts only when ECDSA.recover(userOpHash, sig) == address(this) (line 47); isValidSignature (line 43) uses the same check. execute and executeBatch (BaseAccount lines 47-77) run only when msg.sender is the account itself or the EntryPoint (lines 50-55). fallback and receive only accept value; the ERC-721/1155 holder hooks only accept tokens; _payPrefund pays the EntryPoint only inside a validation the EntryPoint then rejects when the signature fails. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, the recovery would return nothing for it, no user operation would validate, and EIP-3607 would stop it sending its own transactions: the ETH and USDC it holds lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 accounts delegate to this code.
- Ruled out: another key, owner or module: the only signature check compares the recovered address with address(this) (line 47); there is no stored signer or admin.
- Ruled out: a direct path for an account with real code: execute needs msg.sender to be the account itself or the EntryPoint (lines 50-55), and the EntryPoint needs a valid signature; the account's own transactions stop under EIP-3607.
- Ruled out: the family's replay 0x1ad06fd7b9d4446458caab510359535e4f1559e2a71e21b794778f857b4c04cd belongs to another copy, 0x0b8904750a73d633c13b736d004a7f027625e27a, and is not cited: it also fails under EIP-8151 alone with the account still delegated, which points to a gas limit of that user operation rather than to this notice; the reader may want to look at whether a sender-gas-limits row belongs to the EntryPoint call. The user operation in this account's own transaction 0xb8eac497 sets a verification gas limit of 36,942 (0x904e), not tested here.
- Ruled out: 28 other addresses run this code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 29 -> 26, every account on the delegate at block 26,438,999 (#3670).
