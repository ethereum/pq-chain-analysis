---
id: tokenpocketsimple7702account-126322e3-7702-own-key-only
format: 2
title: TokenPocket account's funds lock if it takes its wallet logic as real code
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
  address: '0x126322e35e56c84debddb0d7490c7ec16814b953'
  name: TokenPocketSimple7702Account
  project: tokenpocket
  code: verified
  code_url: https://etherscan.io/address/0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b#code
  copies: 35127
  family: '0x6194ac0f48d1bef1b0960da4dc4ef347fcffea92b6780cc028d3a5f5374211af'
value:
  usd: 11010285
  whose: users
  basis: held
activity:
  txs_90d: 85
impact: funds-locked
action: Tell TokenPocket account holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x126322e35e56c84debddb0d7490c7ec16814b953'
  is: delegation
  target: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  says: the account's code is an EIP-7702 delegation to the verified TokenPocketSimple7702Account logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x126322e35e56c84debddb0d7490c7ec16814b953'
  is: 58
  says: 'the account has a nonce of 58: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x126322e35e56c84debddb0d7490c7ec16814b953'
  is: '3343009601428358537726'
  says: the account holds 3,343.01 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x126322e35e56c84debddb0d7490c7ec16814b953'
  is: '4978884143964'
  says: the account holds 4,978,884.14 USDC
  for:
  - evidence-3
- id: name
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: src/TokenPocketSimple7702Account.sol
  line: 6
  has: contract TokenPocketSimple7702Account is Simple7702Account {
  says: the verified logic is TokenPocket's Simple7702Account
  for:
  - action
  - name
  - what
- id: own
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 40
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 32
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 36
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  lines:
  - 43
  - 48
  has: msg.sender == address(entryPoint()),
  says: execute and executeBatch accept only calls from the account itself or the EntryPoint
  for:
  - evidence-2
  - what
- id: tpbatch
  source: '0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b'
  file: src/TokenPocketSimple7702Account.sol
  lines:
  - 10
  - 11
  has: _requireForExecute();
  says: TokenPocket's executeBatchAndSkipFailures passes the same self-or-EntryPoint gate
  for:
  - evidence-2
  - what
- id: ep
  call: '0x126322e35e56c84debddb0d7490c7ec16814b953'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the account trusts is EntryPoint v0.8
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-126322e3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 58; 3,343.0 ETH and 4,978,884 USDC) delegated by EIP-7702 to TokenPocket''s verified
    TokenPocketSimple7702Account 0xcc0c...f17b. Its only signature check (line 40) requires ECDSA.recover == address(this)
    and backs user operations and ERC-1271; execute* run only for self or EntryPoint v0.8; no stored key or owner.
    Re-rated LOW -> INFORMATIONAL PQ-20 migration notice, impact funds-locked (no signed exit with real code, EIP-3607
    stops sending). Name and project from the verified logic; the explorer label (which belongs to the logic) left
    off. Action: keep the delegation or move to logic with another key first. Refuter agreed with no objection;
    reader read the sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (35,128 to 35,127) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "b90287a0fcdcbc210ba8852d66cea0cc6cac97474328e0d4005546e4aa6356c1"
related: []
---

## What happens

This account runs TokenPocket's wallet logic through an EIP-7702 delegation, which keeps working. User operations and ERC-1271 replies count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b#code) accepts a signature only when ECDSA recovers the account's own address; no stored key stands beside it.
- Its [execute functions](https://etherscan.io/address/0xcc0c946eecf01a4bc76bc333ea74ceb04756f17b#code) run calls only for the account itself or the EntryPoint after that check.
- The [account](https://etherscan.io/address/0x126322e35e56c84debddb0d7490c7ec16814b953) delegates to this logic and holds 3,343.0 ETH and 4.98 million USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 58) whose code is the EIP-7702 indicator to TokenPocketSimple7702Account 0xcc0c...f17b (verified, no storage, no admin). It extends eth-infinitism's Simple7702Account: _checkSignature (line 40) is true only when ECDSA.recover of the hash equals address(this). _validateSignature uses it for user operations (line 32; validateUserOp runs only for EntryPoint v0.8 0x4337...f108, a pure constant), and isValidSignature answers from it (line 36). execute and executeBatch (BaseAccount) and TokenPocket's executeBatchAndSkipFailures (lines 10-11) pass _requireForExecute (lines 43-48): a call from the account itself or from the EntryPoint. As a delegation the account keeps signing under EIP-8151. If it took this logic as real code, ECDSA.recover would return no address for it, so no user operation or ERC-1271 signature could pass, and EIP-3607 stops an account with code from sending transactions: what it holds would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 35,127 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: _checkSignature (line 40) compares only with address(this), and the logic keeps no owner or signer.
- Ruled out: unused-implementation: this address is a live account (nonce 58, 3,343.0 ETH, 4.98 million USDC; 20 own-key recoveries by it in the two-week trace window, 85 transactions calling it in 90 days), not the logic; the other 35,127 accounts delegating to this logic are their own rows and are not described here.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas; no fixed amount.
- Ruled out: breaks-by-itself, replay 0x6cfbd08b...6dae (handleOps for account 0x2627...0daa of this logic, another account): under EIP-8151 alone it succeeds (+3,300 gas, the higher recovery price); this logic recovers only in validation, where a failure would revert handleOps. Not cited: it is another account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 35,128 -> 35,127, every account on the delegate at block 26,438,999 (#3670).
