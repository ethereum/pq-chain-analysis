---
id: contract-f7971a2e-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6#code
  proxy_of:
  copies: 6
  family: '0x61a771c1f55cd5182e2b41a3f8492452c051534a744093e2d97235aca93b0411'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  is: delegation
  target: '0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38'
  says: the account's code is an EIP-7702 delegation to 0x9eb6a714
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  data: '0x1626ba7ec74459a1432770e0db36f073900ee0d40556470c2c35db1745e6604d59b25a7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e3497fca0803e1ea72895c3090dd14dade138b0b90046951d4f5d429110668e44e56ce3e7e3a39ca36dce276e61f1df8451785d705e3fd5f9a3a5714d87889511b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  data: '0x1626ba7ec74459a1432770e0db36f073900ee0d40556470c2c35db1745e6604d59b25a7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041006cb0425e87125a6c3dc5b6cc4569de1fece9a07f58502a2e8ef9659fa7b5bc2c02ca9d4919a6f86b87ba03e1d81d5ef542a96fba3b8a8ee1bd496dfa3e6f461c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xb2da2b19d6824e214727743eac5f0ee2299895d423f9400848d5cf1891e50421'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38'
  has: e20e49e6dcee6e8283a0c090578f0fb9
  says: the delegate names one fixed caller for allowance transfers
  for:
  - notes

- id: keys
  call: '0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has no registered key
  for:
  - what
  - evidence-2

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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own key only; the bytecode checks name the other caller the card describes"
  claims: "7a3c71f086305b3032560ed4da4816d09a55e90d83380eb1dee20190df3d14c9"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keyCount() is 0; own1271/other1271 accept only the account's key; transferFromNative is bounded by an allowance only the account sets"
  claims: "e463e40396e40972c161b6abae039b1d9dfbe9bcfc4692f61608a17aeeee4e6c"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xb2da2b19d6824e214727743eac5f0ee2299895d423f9400848d5cf1891e50421) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38#code) is unverified bytecode with a key registry; this account has no registered key.
- The [account](https://etherscan.io/address/0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6) delegates to this code, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38. From the decompiled code: an account with a key registry (getKey, keyAt, keyCount, revoke), an ERC-4337 validateUserOp and executeUserOp answering only EntryPoint 0.8 or a stored entry point, ERC-7821 execute for the account itself, and transferFromNative, which a fixed caller (0x00000000e20e49e6dcee6e8283a0c090578f0fb9) may use only within a native allowance the account itself sets (approveNative is self-only). keyCount() is 0 at the block, so only the account's own key signs. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf7971a2e94b3e7c10a17a333293fbe437f77a4e6: not verified
- Sourcify/Blockscout for 0x9eb6a71464d4c19a0b096a57bf4a01ec1c915c38: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 6 accounts delegate to 0x9eb6a714 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- The own-key call uses the authorization in transaction 0xb2da2b19d6824e214727743eac5f0ee2299895d423f9400848d5cf1891e50421: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-24: copies stay 6, every account on the delegate at block 26,590,000 (#3670).
