---
id: contract-2277e1ee-7702-own-key-only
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
  address: "0x2277e1eeda53dad2753f48016c4e967a6409eb75"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2277e1eeda53dad2753f48016c4e967a6409eb75#code
  proxy_of:
  copies: 1
  family: '0xc22a8455452b4c0619b669e65eacd48eafd1fec7ed3ffe6a0a610188884ee4cf'
  upgradeable:
  admin:
value:
  usd: 3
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
  code: '0x2277e1eeda53dad2753f48016c4e967a6409eb75'
  is: delegation
  target: '0xca5475429bb2786645e8ad64fceed52bd2c8229c'
  says: the account's code is an EIP-7702 delegation to 0xca547542
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x2277e1eeda53dad2753f48016c4e967a6409eb75'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2277e1eeda53dad2753f48016c4e967a6409eb75'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x2277e1eeda53dad2753f48016c4e967a6409eb75'
  data: '0x1626ba7e0a10e4ad2e5c702758abba8e91f6b32a1362cf0b2d9e3579745a2dd7dbf578ca00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ff7f6fdd7ef3526b00f45552e4cf53bf0397b8a05ce653bb230fe2c9482cbfdf4533d6881220332cca322fd84008f582751cf238b2c93cb12a1fc5784839fc351c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x2277e1eeda53dad2753f48016c4e967a6409eb75'
  data: '0x1626ba7e0a10e4ad2e5c702758abba8e91f6b32a1362cf0b2d9e3579745a2dd7dbf578ca000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417b866f5b6b54e2eaefe2f248782b39d4fce3ef101f2ba679a030b523dd6730fb590f0e64a4183d0b16b6d224b039e0754e800ee5da5fae52c5102cbe1f31ae3b1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x72069936b1a3c5d5bb06e69d8c7bb431187f5ed180a1b16d6c1bdba9ee9a22ee'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: selfcall
  bytecode: '0xca5475429bb2786645e8ad64fceed52bd2c8229c'
  has: '33301461054d57'
  says: 0x74b506ec runs its batch at once when the caller is the account itself
  for:
  - evidence-2
  - notes
- id: sigcheck
  bytecode: '0xca5475429bb2786645e8ad64fceed52bd2c8229c'
  has: '3061052661051f88888888610249565b84846108a8565b6001600160a01b03161461054d57'
  says: for any other caller it runs the batch only when the recovered signer equals the account's own address
  for:
  - what
  - evidence-2
  - notes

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
  claims: "886d3797485b24d39cbb2182fca9fa41fce0d31fb8e9ef71ca4830d02070d211"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; selfcall and sigcheck show 0x74b506ec runs for the account itself or a signature recovering to it"
  claims: "b4df93b2c275f71a36f7f9ff61f811feca3be4e6a58e9a03f7cadf1455777689"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x2277e1eeda53dad2753f48016c4e967a6409eb75)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x72069936b1a3c5d5bb06e69d8c7bb431187f5ed180a1b16d6c1bdba9ee9a22ee) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xca5475429bb2786645e8ad64fceed52bd2c8229c#code) is unverified bytecode whose one call path runs a signed batch with a nonce, beside the ERC-1271 check.
- The [account](https://etherscan.io/address/0x2277e1eeda53dad2753f48016c4e967a6409eb75) delegates to this code, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xca5475429bb2786645e8ad64fceed52bd2c8229c. From the decompiled code: besides token-receiver hooks and view helpers (domainSeparator, nonceUsed, 0x03742de0, 0x94d0d3a6), the delegate has one call path, 0x74b506ec, which takes a deadline, a list of calls and a 65-byte signature, marks a nonce used and emits Executed. In the bytecode it runs the batch at once when the caller is the account itself (offset 0x04e8); for any other caller it first checks the deadline and requires the recovered signer to equal the account's address (0x0510 to 0x0534). isValidSignature recovers a 65-byte signature and compares it with the account's address. No stored key or fixed caller appears. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xca5475429bb2786645e8ad64fceed52bd2c8229c)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2277e1eeda53dad2753f48016c4e967a6409eb75: not verified
- Sourcify/Blockscout for 0xca5475429bb2786645e8ad64fceed52bd2c8229c: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $3
- Delegated accounts: 1 accounts delegate to 0xca547542 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 1 priced token = $3.
- The own-key call uses the authorization in transaction 0x72069936b1a3c5d5bb06e69d8c7bb431187f5ed180a1b16d6c1bdba9ee9a22ee: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block; the open question on 0x74b506ec is settled from the bytecode: a self-call or a signature that recovers to the account, both the account's own key.
