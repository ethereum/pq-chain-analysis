---
id: simple7702account-eb1bbeac-7702-own-key-only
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
  address: '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  name: Simple7702Account
  code: verified
  code_url: https://etherscan.io/address/0x487db2fd20522c4a3ed542249483d9a12de66b1f#code
  copies: 455
  family: '0x16a375dfbc2d136d0399e5cf6c6fedc8a15b72ac583cb14cf1598ba6b6a9c711'
value:
  usd: 5209
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: funds-locked
action: Tell Simple7702Account holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  is: delegation
  target: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
  says: the account's code is an EIP-7702 delegation to the verified Simple7702Account logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  is: 179
  says: 'the account has a nonce of 179: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  is: '2886473084031022398'
  says: the account holds 2.89 ETH
  for:
  - evidence-3
- id: name
  source: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
  file: contracts/accounts/Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - action
  - name
  - what
- id: own
  source: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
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
  source: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
  file: contracts/accounts/Simple7702Account.sol
  line: 32
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
  file: contracts/accounts/Simple7702Account.sol
  line: 36
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0x487db2fd20522c4a3ed542249483d9a12de66b1f'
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
  call: '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the account trusts is EntryPoint v0.8
  for:
  - evidence-2
- id: plain
  call: '0xeb1bbeac022198f930a2a678c8916ce89338d3ea'
  fn: execute(address,uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: not from self or EntryPoint
  says: a plain address cannot run calls through the account
  for:
  - evidence-2
- id: uoptx
  tx: '0x8cbe6bed152fd6eadd206cadadc3b827d9001b5e2a2425fee3d29d4277809465'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps transaction to EntryPoint v0.8 succeeded
  for:
  - evidence-3
- id: uoplog
  logs: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26275204
  to: 26275204
  topics:
  - null
  - '0x000000000000000000000000eb1bbeac022198f930a2a678c8916ce89338d3ea'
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
- who: r-eb1bbeac, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 179, 2.89 ETH) delegated to the verified Simple7702Account 0x487d...6b1f.
    User operations and ERC-1271 both accept only ECDSA.recover(hash) == address(this), with no stored key; execute/executeBatch
    run only for the account itself or the EntryPoint (v0.8; no deposit). Re-rated LOW -> INFORMATIONAL PQ-20 notice,
    impact funds-locked: as real code it could neither sign nor send (EIP-3607). Fix: keep the delegation. Consistent
    with the 0x03ba854b card on the same code. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature is ECDSA.recover == address(this) (Simple7702Account.sol:40) for user ops and ERC-1271; execute needs self or EntryPoint (plain call reverts); node backs 2.89 ETH and the user op"
  claims: "56b3a0cf75fb6eafe7afafd659e2df23f71c9391db4653a3b716c2093b91d349"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simple7702Account.sol 32, 36, 40 accept only a signer equal to address(this); execute needs self or EntryPoint (self, plain); uoptx and uoplog show its use"
  claims: "ea64c09ebf2f8fb5477041e0f22fb6ea285745a7e51514daab102a7c50315119"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 158 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "7b51d3b9342683f3397810248a0267e263f3c65c8bf7accd1d138e90da442a36"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 455, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "29bce4faa9c376bb578928f1451c53ede78b36dc69149b2936d3e3cb531a0ddc"
related: []
---

## What happens

This account runs Simple7702Account logic through an EIP-7702 delegation, which keeps working. User operations and ERC-1271 replies count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x487db2fd20522c4a3ed542249483d9a12de66b1f#code) accepts a signature only when ECDSA recovers the account's own address; no stored key stands beside it.
- Its [execute functions](https://etherscan.io/address/0x487db2fd20522c4a3ed542249483d9a12de66b1f#code) run calls only for the account itself or the EntryPoint; a plain caller is refused.
- The [account](https://etherscan.io/address/0xeb1bbeac022198f930a2a678c8916ce89338d3ea) delegates to this logic, holds 2.89 ETH, and [ran a user operation](https://etherscan.io/tx/0x8cbe6bed152fd6eadd206cadadc3b827d9001b5e2a2425fee3d29d4277809465).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 179) whose code is the EIP-7702 indicator to eth-infinitism's Simple7702Account 0x487d...6b1f (verified, not upgradeable, no storage, no admin). _checkSignature (line 40) is true only when ECDSA.recover of the hash equals address(this). _validateSignature uses it for user operations (line 32; validateUserOp runs only for EntryPoint v0.8 0x4337...f108, a pure constant, line 20), and isValidSignature answers from it (line 36). execute and executeBatch (BaseAccount 47-77) pass _requireForExecute (lines 43-48): a call from the account itself or the EntryPoint; a plain caller reverts with 'not from self or EntryPoint'. The fallback and receive functions only accept value. As a delegation the account keeps signing under EIP-8151 (delegation indicators still recover). If the account took this logic as real code, ECDSA.recover would return nothing for its own key, every user operation and ERC-1271 reply would fail, and EIP-3607 would stop the account sending, so its ETH and tokens could not leave.

### Checks

- Header facts: this address alone, at block 26,438,999; 455 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: _checkSignature (line 40) compares only with address(this), and the logic keeps no owner or signer.
- Ruled out: a direct path for another party: execute and executeBatch accept only the account itself or EntryPoint v0.8 (lines 43-48); a call from a plain address reverts at the block.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas; the family replay 0xb6157472 (another account's handleOps) passes under EIP-8151 alone: not cited.
- Ruled out: unused-implementation: a live account (nonce 179, 2.89 ETH, user operation at block 26,275,204), not the logic; the other accounts delegating to 0x487d...6b1f are their own rows.
- Ruled out: conflict: the earlier card for this address (simple7702account-eb1bbeac, LOW, impact liveness) is re-rated INFORMATIONAL, funds-locked, as the reader's ruling on own-key-only EIP-7702 accounts and the accepted Simple7702Account card for 0x03ba854b direct.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 464 -> 158, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 158 -> 455, every account on the delegate at the block (#4188).
