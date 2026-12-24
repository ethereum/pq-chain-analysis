---
id: tkgasdelegate-fdb37804-7702-own-key-only
format: 2
title: TKGasDelegate account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  name: TKGasDelegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2a31ef110e4cdb9c332aa1d8633510214299c48b#code
  proxy_of: null
  copies: 2
  family: '0x73832c6465f71bba70fed9adf536371630bc918f185246593e75c1894f4fd647'
  upgradeable: null
  admin: null
value:
  usd: 6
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
  code: '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: delegation
  target: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  says: the account's code is an EIP-7702 delegation to 0x2a31ef11
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: '1437336'
  says: the account holds 1.44 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: '3119469'
  says: the account holds 3.12 USDC
  for:
  - evidence-3
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdb37804464d5d81b8e43208a0f0abfe15cb1011'
  is: '380795026795629099'
  says: the account holds 0.3808 UNI
  for:
  - evidence-3
- id: name
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: contract TKGasDelegate is EIP712, IERC1155Receiver, IERC721Receiver, IERC1721, ITKGasDelegate {
  says: the verified logic is TKGasDelegate
  for:
  - name
  - what
  line: 15
- id: own
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: return ECDSA.recoverCalldata(_hash, _signature) == address(this);
  says: a signature is valid only when it recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 357
- id: req
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: if (!_validateSignature(_hash, _signature)) {
  says: signed paths revert unless that check passes
  for:
  - evidence-1
  - what
  line: 351
- id: exec
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: _requireSelf(_hash, _signature);
  says: every signed execution runs that check
  for:
  - evidence-1
  - what
  line: 341
- id: erc1271
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: function isValidSignature(bytes32 _hash, bytes calldata _signature) external view returns (bytes4) {
  says: the logic answers ERC-1271 requests
  for:
  - evidence-2
  - what
  line: 374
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
- id: selfburn
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: TKGasDelegate.sol
  has: if (msg.sender != address(this) || msg.sender != tx.origin) {
  says: the unsigned nonce and session-counter burns run only when the account calls itself
  for:
  - evidence-1
  - what
  lines:
  - 923
  - 1466
- id: gas
  source: '0x2a31ef110e4cdb9c332aa1d8633510214299c48b'
  file: 'lib/solady/src/utils/ECDSA.sol'
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: Solady's ECDSA recovery forwards all gas to the precompile
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: every signed and session path runs _requireSelf, recovery == address(this) (TKGasDelegate.sol:341-357); unsigned burns need self-call; balances match node"
  claims: "d07a146526ca33bfb2c125dc1685fcf865ff23957f86eeb7c780962edba0245d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "a4b460d9d3948cd28f3fffd963d144147c8ba75e6ab2464674f5ef3a0a81819c"
related: []
---

## What happens

This account runs TKGasDelegate through an EIP-7702 delegation, which keeps working. Its signed calls, batches and ERC-1271 answers count only when they recover to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2a31ef110e4cdb9c332aa1d8633510214299c48b#code) runs signed calls only when ECDSA recovers the account's own address.
- Its [ERC-1271 answer](https://etherscan.io/address/0x2a31ef110e4cdb9c332aa1d8633510214299c48b#code) uses the same own-key check; no owner or stored key exists.
- The [account](https://etherscan.io/address/0xfdb37804464d5d81b8e43208a0f0abfe15cb1011) delegates to this logic, has nonce 1 and holds 0 ETH, 1.44 USDT, 3.12 USDC and 0.3808 UNI.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to TKGasDelegate 0x2a31ef110e4cdb9c332aa1d8633510214299c48b (verified). _validateSignature returns ECDSA.recoverCalldata(hash, signature) == address(this) (line 357); _requireSelf reverts otherwise (line 351) and _validateExecute calls it for every signed execution (line 341); isValidSignature uses the same check. Unsigned nonce and session burns need msg.sender == address(this). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x2a31ef110e4cdb9c332aa1d8633510214299c48b; XATU's code changes show 2 accounts on it at the block, and this one holds the most ETH.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only; the fallback dispatches each of execute, executeBatch, executeSession, executeBatchSession, executeSessionArbitrary, executeBatchSessionArbitrary and approveThenExecute (and their returning variants) to internal helpers that all call _requireSelf; the only unsigned paths are burnNonce() and burnSessionCounter(uint128), gated on msg.sender == address(this).
- Ruled out: breaks-by-itself: Solady's ECDSA.recoverCalldata forwards all gas to the precompile.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 74 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every one of the fallback's execution modes and the two unsigned burn functions validates with the own key or self-call only.
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,590,000 (#3670).
