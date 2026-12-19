---
id: vaitoken-d13cfd31-signed-shortcut-lost
format: 2
title: VAI holders whose accounts take real code lose relayed calls; direct calls work
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed, signed way to act, and only by moving to real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  name: VAIToken
  code: verified
  code_url: https://etherscan.io/address/0xd13cfd3133239a3c73a9e535a5c4dadee36b395c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 100
  basis: held
activity:
  txs_90d: 14504
impact: liveness
action: Tell VAI holders that relayed meta-transactions stop once their account takes real code; direct transfer
  and approve keep working.
evidence_level: source
checks:
- id: name
  call: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  fn: name()(string)
  is: VAIOT Token
  says: the token's name is VAIOT Token
  for:
  - what
- id: symbol
  call: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  fn: symbol()(string)
  is: VAI
  says: the token's symbol is VAI
  for:
  - what
- id: supply
  call: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  fn: totalSupply()(uint256)
  is: '400000000000000000000000000'
  says: 400,000,000 VAI exist at the block
  for:
  - what
- id: verify
  source: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  file: VAIToken.sol
  lines:
  - 1216
  - 1224
  has: signer == ecrecover(
  says: verify requires ecrecover of the signature to equal the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  file: VAIToken.sol
  lines:
  - 1181
  - 1183
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the token itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  file: VAIToken.sol
  lines:
  - 1240
  - 1252
  has: sender = msg.sender;
  says: _msgSender is the appended user for relayed calls and msg.sender for direct ones
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  file: VAIToken.sol
  lines:
  - 259
  - 262
  has: address owner = _msgSender(); _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  file: VAIToken.sol
  lines:
  - 282
  - 285
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recent-tx
  tx: '0x2f224af136f784ca7aacbad5ae70a388a3719a8f283b26cc6744ab5799b1a738'
  ok: true
  says: this transaction in block 26,438,574 succeeded
  for:
  - evidence-3
- id: recent-transfers
  logs: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 13
  says: 13 VAI Transfers in the last 2,000 blocks before the block
  for:
  - evidence-3
- id: no-meta
  logs: '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26437000
  to: 26438999
  count: 0
  says: no MetaTransactionExecuted in the last 2,000 blocks before the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd13cfd3133239a3c73a9e535a5c4dadee36b395c'
  is: '100000000'
  says: the token's own address holds 100 USDT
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
- who: r-d13cfd31, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VAIOT token: executeMetaTransaction recovers the holder by ECDSA only; every relayed function
    is also a direct call for the holder; no owner or upgrade; four meta-transactions ever (last at block 26,153,236),
    none tight. LOW -> INFORMATIONAL PQ-19, liveness, whose unset (USDT at the token''s own address). Refuter agreed.'
related: []
---

## What happens

The VAIOT Token (VAI) lets a relayer run any of its functions for a holder through executeMetaTransaction, on the holder's ECDSA signature; the holder can also call them directly. A holder whose account takes real code can no longer be relayed; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd13cfd3133239a3c73a9e535a5c4dadee36b395c#code) requires ecrecover of the signature to equal the user named, then calls the token as that user.
- [transfer and approve](https://etherscan.io/address/0xd13cfd3133239a3c73a9e535a5c4dadee36b395c#code) act for the direct caller and take no signature.
- [A VAI transfer](https://etherscan.io/tx/0x2f224af136f784ca7aacbad5ae70a388a3719a8f283b26cc6744ab5799b1a738) in block 26,438,574: the token is in use.

## Reviewer notes

### Mechanism

VAIToken is an OpenZeppelin ERC20 with Polygon's NativeMetaTransaction and ContextMixin. executeMetaTransaction (lines 1153-1187) checks verify (1209-1225): the user named must be non-zero and equal ecrecover of the EIP-712 hash of (nonce, user, functionSignature). It then bumps the nonce and calls the token itself with the user's address appended (1181-1183); _msgSender (1277-1284, ContextMixin 1240-1252) reads that address when the caller is the token, and msg.sender otherwise. So every function reached by relay (transfer, approve, transferFrom, increaseAllowance) is open to the holder's own direct call (259-263, 282-286). Under EIP-8151 ecrecover returns nothing for a user whose account has real code, so the relay fails for that holder; direct calls keep working. The token has no owner, no admin and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code; verify calls only ecrecover.
- Ruled out: a function open only by signature: the relay calls the token's own public functions, all of which take the caller from _msgSender, so a direct call does the same act.
- Ruled out: a fixed gas amount on the recovery: verify uses Solidity's ecrecover with no gas amount set in code.
- Ruled out: the held value as the holders' money: the 100 USDT sits at the token's own address and the token has no function to move it; whose is left unset.
- Ruled out: an address not in use: 400,000,000 VAI exist, the study counts 14,504 transactions in the 90 days before the block, and 13 Transfers are logged in blocks 26,437,000-26,438,999; no MetaTransactionExecuted is logged in those blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
