---
id: bronaccount-34839351-7702-own-key-only
format: 2
title: Bron account's funds lock if it takes its smart-account logic as real code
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
  address: '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  name: BronAccount
  project: bron
  code: verified
  code_url: https://etherscan.io/address/0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29#code
  copies: 577
  family: '0xb03c886633b0f2a066c08fea551f3f0e2a67e51dd5dbc68bffbceb38003c62c4'
value:
  usd: 7526866
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: funds-locked
action: Tell Bron account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  is: delegation
  target: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  says: the account's code is an EIP-7702 delegation to the verified BronAccount logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  is: 68
  says: 'the account has sent 68 transactions: a key-held EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  is: '1916902768049302146569'
  says: the account holds 1,916.90 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  is: '2344782754700'
  says: the account holds 2,344,782.75 USDC
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  is: '1594691298911'
  says: the account holds 1,594,691.30 USDT
  for:
  - evidence-3
- id: title
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: project/contracts/BronAccount.sol
  line: 14
  has: /// @title Bron EIP-7702 smart account
  says: the verified logic is Bron's EIP-7702 smart account
  for:
  - action
  - what
- id: cname
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: project/contracts/BronAccount.sol
  line: 19
  has: contract BronAccount is Account, SignerEIP7702, ERC7821, ERC721Holder, ERC1155Holder {
  says: the verified logic the account delegates to is BronAccount
  for:
  - name
- id: own
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/signers/SignerEIP7702.sol
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: npm/@openzeppelin/contracts@5.6.1/account/Account.sol
  lines:
  - 100
  - 103
  has: _rawSignatureValidation(_signableUserOpHash(userOp, userOpHash), signature)
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: epo
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: npm/@openzeppelin/contracts@5.6.1/account/Account.sol
  line: 77
  has: public virtual onlyEntryPoint returns (uint256)
  says: validateUserOp runs only for the EntryPoint
  for:
  - evidence-1
- id: exec
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: project/contracts/BronAccount.sol
  line: 40
  has: return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);
  says: execute accepts the EntryPoint or the inherited executor rule
  for:
  - evidence-2
  - what
- id: execself
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: npm/@openzeppelin/contracts@5.6.1/account/extensions/draft-ERC7821.sol
  line: 68
  has: return caller == address(this);
  says: the inherited executor rule accepts only the account itself
  for:
  - evidence-2
  - what
- id: epconst
  source: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  file: project/contracts/BronAccount.sol
  line: 22
  has: return ERC4337Utils.ENTRYPOINT_V09;
  says: the trusted EntryPoint is the v0.9 constant
  for:
  - evidence-2
- id: ep
  call: '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  fn: entryPoint()(address)
  is: '0x433709009B8330FDa32311DF1C2AFA402eD8D009'
  says: the EntryPoint the account trusts is EntryPoint v0.9
  for:
  - evidence-2
- id: plain
  call: '0x34839351adaa85caa15b38dd9973e03c9084d3db'
  data: '0xe9ae5c53010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x7cf8632b0000000000000000000000001111111111111111111111111111111111111111'
  says: execute from a plain address reverts with AccountUnauthorized
  for:
  - evidence-2
- id: no1271
  selector: '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-2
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-34839351, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 68; 1,916.9 ETH, 2.34M USDC, 1.59M USDT) delegated by EIP-7702 to the verified
    BronAccount 0x14f0...1b29 (OpenZeppelin SignerEIP7702): the only signature check (SignerEIP7702.sol lines 22-23)
    accepts the account''s own address; no stored key, no ERC-1271 (isValidSignature reverts); execute only for
    EntryPoint v0.9 or the account itself; EntryPoint deposit 0. Re-rated LOW -> INFORMATIONAL PQ-20 migration notice,
    impact funds-locked. Project bron from the verified @title. Action: keep the delegation or move to logic with
    another key first. Refuter agreed with no objection; reader read the sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: family is the hash of the account's delegation code (to 0x14f01bba); 577 accounts hold that code there, all read on the node and in the list. Judgment unchanged."
  claims: "06878b7f7e2c8b463cbee68e4e1d10b490af1bad95d2b6c0cedebdb0daffbfc4"
related: []
---

## What happens

This account runs Bron's smart-account logic through an EIP-7702 delegation, which keeps working. Its user operations count only if they recover to the account itself, and it answers no ERC-1271 request. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29#code) accepts a user operation only when ECDSA recovers the account's own address; it keeps no other key.
- It [executes calls](https://etherscan.io/address/0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29#code) only for itself and EntryPoint v0.9, and has no ERC-1271 function.
- The [account](https://etherscan.io/address/0x34839351adaa85caa15b38dd9973e03c9084d3db) delegates to this logic and holds 1,916.9 ETH, 2.34 million USDC and 1.59 million USDT.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 68) whose code is the EIP-7702 indicator to BronAccount 0x14f0...1b29 (verified, no storage, not upgradeable). It is OpenZeppelin 5.6.1 Account + SignerEIP7702 + ERC7821 + ERC721/ERC1155 holders. _rawSignatureValidation (SignerEIP7702 lines 22-23) is true only when ECDSA.tryRecoverCalldata of the hash returns address(this). validateUserOp (Account lines 73-81, onlyEntryPoint) uses it on the raw userOpHash (line 101). execute (ERC7821 line 31) runs only when _erc7821AuthorizedExecutor allows the caller: the account itself (ERC7821 line 68) or EntryPoint v0.9 0x4337...D009 (BronAccount lines 22 and 40), which calls it only after validateUserOp. The runtime code has no isValidSignature (0x1626ba7e absent), so the account answers no ERC-1271 request. A plain caller of execute or validateUserOp reverts with AccountUnauthorized. Under EIP-8151 the delegation still recovers. If the account took this logic as real code, ecrecover would return nothing for its key, every user operation would fail validation, EIP-3607 stops it from sending transactions, and no other function moves ETH or tokens: what it holds is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 577 accounts delegate to its logic, 0x14f01bba.
- Ruled out: a stored key or ERC-1271 path: the logic keeps no owner or signer (SignerEIP7702 compares only with address(this), lines 22-23) and its runtime has no isValidSignature selector.
- Ruled out: a direct path for others: execute from a plain address reverts with AccountUnauthorized; only the account itself or EntryPoint v0.9 after validation may call it.
- Ruled out: unused-implementation: this address is a live account (nonce 68, 1,916.9 ETH, 2.34M USDC, 1.59M USDT), not the logic; the other 576 accounts delegating to this logic are their own rows and are not described here.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.tryRecoverCalldata, Solidity's ecrecover, which forwards all gas; no fixed amount.
- Ruled out: breaks-by-itself, replay 0x0d31b1fc...a724 (account 0x9919...22f8 of this logic): succeeds under EIP-8151 alone and reverts with the logic as real code at that account; not cited because it is another account's transaction whose inner calls were not read.
- Ruled out: the window recovery in transaction 0xf50cc9e1...81e0 (handleOps on EntryPoint v0.9, block 26,414,254, succeeded) recovered this account itself, consistent with the own-key check; not cited on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: keyed by the delegate, and `copies` 591 -> 577, the accounts on it at the block (#4933, #4188).
