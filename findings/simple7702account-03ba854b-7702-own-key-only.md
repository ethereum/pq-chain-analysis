---
id: simple7702account-03ba854b-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Simple7702Account logic as real code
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
  address: '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  name: Simple7702Account
  code: verified
  code_url: https://etherscan.io/address/0xe6cae83bde06e4c305530e199d7217f42808555b#code
  copies: 370483
  family: '0x7181cae9612f1e0b0f24eefb3490cc24c8e92494fca6a85e732dd24eb96f63d2'
value:
  usd: 467373
  whose: users
  basis: held
activity:
  txs_90d: 4117
impact: funds-locked
action: Tell Simple7702Account holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  is: delegation
  target: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  says: the account's code is an EIP-7702 delegation to the verified Simple7702Account logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  is: 1658
  says: 'the account has a nonce of 1,658: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  is: '54174947023893605338'
  says: the account holds 54.17 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  is: '317837519680'
  says: the account holds 317,837.52 USDC
  for:
  - evidence-3
- id: name
  source: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  file: contracts/accounts/Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - action
  - name
  - what
- id: own
  source: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  file: contracts/accounts/Simple7702Account.sol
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
  source: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  file: contracts/accounts/Simple7702Account.sol
  line: 32
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  file: contracts/accounts/Simple7702Account.sol
  line: 36
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  file: contracts/accounts/Simple7702Account.sol
  lines:
  - 43
  - 48
  has: msg.sender == address(entryPoint()),
  says: execute and executeBatch accept only calls from the account itself or the EntryPoint
  for:
  - evidence-2
  - what
- id: ep
  call: '0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the account trusts is EntryPoint v0.8
  for:
  - evidence-2
- id: uoptx
  tx: '0x64b7ec82d199c5793b0c3a74e0b09c16c5b3d815115ca43ad7189a12ffac8fa4'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps transaction to EntryPoint v0.8 succeeded
  for:
  - evidence-3
- id: uoplog
  logs: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26378064
  to: 26378064
  topics:
  - null
  - '0x00000000000000000000000003ba854bafc8ad509d6cd9dce0d8e52e1fbaa436'
  count: 1
  says: in that block EntryPoint v0.8 logged one user operation whose sender is this account
  for:
  - evidence-3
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
- who: r-03ba854b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 1,658; 54.17 ETH and 317,838 USDC, $467,373 for this address alone) delegated
    to the verified Simple7702Account 0xe6ca...555b (EntryPoint v0.8). The logic accepts a signature only when ECDSA
    recovers the account''s own address (user operations and ERC-1271), and execute/executeBatch run only for the
    account itself or the EntryPoint. Re-rated LOW -> INFORMATIONAL PQ-20 notice, impact funds-locked: as real code
    it could neither sign nor send (EIP-3607); no EntryPoint deposit to withdraw separately. Fix: keep the delegation.
    Consistent with the accepted TokenPocket card on the same code. Refuter agreed with no objection (minor notes:
    the action does not name who tells holders, as in the sibling cards; evidence-2''s ''after that check'' is exact
    for the EntryPoint path).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (370,883 to 370,483) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "836a73bf37283587f764aa7234969df25122701f5b5e5b996a4a0ebd526332e5"
related: []
---

## What happens

This account runs Simple7702Account logic through an EIP-7702 delegation, which keeps working. User operations and ERC-1271 replies count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe6cae83bde06e4c305530e199d7217f42808555b#code) accepts a signature only when ECDSA recovers the account's own address; no stored key stands beside it.
- Its [execute functions](https://etherscan.io/address/0xe6cae83bde06e4c305530e199d7217f42808555b#code) run calls only for the account itself or the EntryPoint after that check.
- The [account](https://etherscan.io/address/0x03ba854bafc8ad509d6cd9dce0d8e52e1fbaa436) delegates to this logic, holds 54.17 ETH and 317,838 USDC, and [ran a user operation](https://etherscan.io/tx/0x64b7ec82d199c5793b0c3a74e0b09c16c5b3d815115ca43ad7189a12ffac8fa4).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1,658) whose code is the EIP-7702 indicator to eth-infinitism's Simple7702Account 0xe6ca...555b (verified, no storage, no admin). _checkSignature (line 40) is true only when ECDSA.recover of the hash equals address(this). _validateSignature uses it for user operations (line 32; validateUserOp runs only for EntryPoint v0.8 0x4337...f108, a pure constant, line 20), and isValidSignature answers from it (line 36). execute and executeBatch (BaseAccount 47-77) pass _requireForExecute (lines 43-48): a call from the account itself or from the EntryPoint. The fallback and receive functions only accept incoming value. As a delegation the account keeps signing under EIP-8151: in the study's two-week window 32 recoveries in its user operations returned its own address. If it took this logic as real code, ecrecover would return nothing for it, no user operation or ERC-1271 reply would pass, and EIP-3607 stops it sending: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 370,483 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: _checkSignature (line 40) compares only with address(this), and the logic keeps no owner or signer.
- Ruled out: a direct path for another party: execute and executeBatch accept only the account itself or EntryPoint v0.8 (lines 43-48); a plain caller reverts.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas; the family replays are other accounts' handleOps transactions (0x1238...843a reverts only with the logic as real code): not cited.
- Ruled out: unused-implementation: a live account (nonce 1,658, 54.17 ETH, 317,838 USDC; 4,117 transactions calling it in 90 days), not the logic; the other 370,882 accounts delegating to this logic are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 370,883 -> 370,483, every account on the delegate at block 26,438,999 (#3670).
