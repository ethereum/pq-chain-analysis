---
id: contract-e03611a2-7702-own-key-only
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
  address: "0xe03611a266a9804c569fb6835cceadae60071d22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe03611a266a9804c569fb6835cceadae60071d22#code
  proxy_of:
  copies: 1
  family: '0x78622b89682ef85b648d1529284cbce18aafdfced8ffff450f3d851e145ef5b2'
  upgradeable:
  admin:
value:
  usd: 33
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xe03611a266a9804c569fb6835cceadae60071d22'
  is: delegation
  target: '0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b'
  says: the account's code is an EIP-7702 delegation to 0x2f9f5799
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xe03611a266a9804c569fb6835cceadae60071d22'
  is: 6
  says: the account's nonce is 6
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe03611a266a9804c569fb6835cceadae60071d22'
  is: '12499266528900255'
  says: the account holds 0.0125 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xe03611a266a9804c569fb6835cceadae60071d22'
  data: '0x1626ba7e1e837f80933642f8806bd80833c8a22bce7027e600b34947163603fa2e79adc700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041292cfb04a87599678155121ff0581a57ff23adfc481206945551e4f2adc8e12a791226e9ee26d3e829b85bb2904ff40bad0db08c3f87a17f180e3862f743780f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xe03611a266a9804c569fb6835cceadae60071d22'
  data: '0x1626ba7e1e837f80933642f8806bd80833c8a22bce7027e600b34947163603fa2e79adc7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416c660a1061b9e0321d675df0a743e87b02ffeb2d7272df64f8e4f39e1049c1ea5b8218a29f2c40752155b6012557a680dbdd648aa8f3c03bda301db3380c0df41b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x39428b79dd00bda40842b12753449f704ce8d105a7bb3ce06ea5ea3f6528eeb5'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: sel1271
  selector: '0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate exposes isValidSignature
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own authorization signature and refuses another key"
  claims: "a564fa3cdc262097a590f69dc1daadb2effe8bf47781d96cf88b05ea4a054f87"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; 0x3ca1efee and 0x9110f294 require msg.sender == address(this); 0x31f57072 only a caller the account set"
  claims: "1984f486420ea76dc27aca87e3d4e96aa4d43dac796cdfd4d041dc332baa48f9"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0xe03611a266a9804c569fb6835cceadae60071d22)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x39428b79dd00bda40842b12753449f704ce8d105a7bb3ce06ea5ea3f6528eeb5) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b#code) is unverified bytecode whose value-moving functions answer only the account itself.
- The [account](https://etherscan.io/address/0xe03611a266a9804c569fb6835cceadae60071d22) delegates to this code, has nonce 6 and holds 0.0125 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b. From the decompiled code: the two functions that move value (0x3ca1efee, 0x9110f294) run only when the caller is the account itself; 0x31f57072 accepts only a caller the account set in transient storage during its own call; the rest are token-receiver hooks, supportsInterface and isValidSignature, which recovers a 65-byte signature and compares it with the account's address. No stored key or fixed caller appears. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xe03611a266a9804c569fb6835cceadae60071d22: not verified
- Sourcify/Blockscout for 0x2f9f5799ab8dc8fd501b333ccfebae6fcf21980b: not verified
- value at block 26,590,000: 0.01 ETH + 1 priced token = $33
- Delegated accounts: 1 accounts delegate to 0x2f9f5799 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.01 ETH + 1 priced token = $33.
- The own-key call uses the authorization in transaction 0x39428b79dd00bda40842b12753449f704ce8d105a7bb3ce06ea5ea3f6528eeb5: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
