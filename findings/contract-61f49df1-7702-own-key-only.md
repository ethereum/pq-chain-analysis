---
id: contract-61f49df1-7702-own-key-only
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
  address: "0x61f49df15a7710dfda165d744f4207a471548e7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x61f49df15a7710dfda165d744f4207a471548e7e#code
  proxy_of:
  copies: 1
  family: '0x2c31ea9f4bc182d72babe89b7b0ac3c0d3c12ec81c35f8815a0fd03d94326887'
  upgradeable:
  admin:
value:
  usd: 4665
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
  code: '0x61f49df15a7710dfda165d744f4207a471548e7e'
  is: delegation
  target: '0x8ea2491ccafa0d456802a8132ebb8a659cd7d885'
  says: the account's code is an EIP-7702 delegation to 0x8ea2491c
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x61f49df15a7710dfda165d744f4207a471548e7e'
  is: 369
  says: the account's nonce is 369
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61f49df15a7710dfda165d744f4207a471548e7e'
  is: '460288123001613067'
  says: the account holds 0.4603 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x61f49df15a7710dfda165d744f4207a471548e7e'
  data: '0x1626ba7e8072e0b872ec955d434cc371c9615e5740edc3fea576d04280a42f0f575b29e500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c39b96b1d4fbb23f9245a3033ac37c84b3556cf5bf41f1ae58ee0dc9cbf5fdc24aa304f8f8d09c80f2d2171083d8f2f7e36eed72d8d481bd4266dc7a9327f5101b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x61f49df15a7710dfda165d744f4207a471548e7e'
  data: '0x1626ba7e8072e0b872ec955d434cc371c9615e5740edc3fea576d04280a42f0f575b29e5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414c8b1773309c3edffa39b73318126c67d884de5febbe5194d0cd38dc647451a257a33cad4d00b9782ab8818b881fe3d5509b1e99f52cc741b11dc1c04ea8b6911c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x552b3ba4170a71fb16c5efea86f64f2d424d63361cb3b3f92916285017072a0c'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: sel1271
  selector: '0x8ea2491ccafa0d456802a8132ebb8a659cd7d885'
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
  claims: "aca7605b168f6c64c4cb6119a5a0803bf6154f6b5d2ffce04f5d7481580443fd"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; its one value-moving function 0x99d8ff49 requires msg.sender == address(this) in the bytecode"
  claims: "544a297f4738b4fedf28cf65e52b159ce88ba8f00a9098b70b806219291d39ab"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x61f49df15a7710dfda165d744f4207a471548e7e)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x552b3ba4170a71fb16c5efea86f64f2d424d63361cb3b3f92916285017072a0c) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x8ea2491ccafa0d456802a8132ebb8a659cd7d885#code) is unverified bytecode whose batch call answers only the account itself.
- The [account](https://etherscan.io/address/0x61f49df15a7710dfda165d744f4207a471548e7e) delegates to this code, has nonce 369 and holds 0.4603 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x8ea2491ccafa0d456802a8132ebb8a659cd7d885. From the decompiled code: the only function that moves value (0x99d8ff49, a batch of calls) runs only when the caller is the account itself; the rest are token-receiver hooks, supportsInterface and isValidSignature, which recovers the signature and compares it with the account's address. No stored key or fixed caller appears. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x8ea2491ccafa0d456802a8132ebb8a659cd7d885)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x61f49df15a7710dfda165d744f4207a471548e7e: not verified
- Sourcify/Blockscout for 0x8ea2491ccafa0d456802a8132ebb8a659cd7d885: not verified
- value at block 26,590,000: 0.46 ETH + 2 priced tokens = $4,665
- Delegated accounts: 1 accounts delegate to 0x8ea2491c at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.46 ETH + 2 priced tokens = $4,665.
- The own-key call uses the authorization in transaction 0x552b3ba4170a71fb16c5efea86f64f2d424d63361cb3b3f92916285017072a0c: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
