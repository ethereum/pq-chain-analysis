---
id: contract-fa67abfd-operator-signature
format: 2
title: Payment router executes payments signed by a key it looks up, with ECDSA
status: confirmed
severity: MEDIUM
justification: "A forged key signs payments from payers' approvals, which anyone can give; the owner can upgrade the router."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf8acf2f18c0518ff725ada2b0fde411553cd430f6998eb5483c66d752474df0a.sol
  proxy_of: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the owner upgrade the signer check to a post-quantum scheme."
evidence_level: bytecode
checks:
- id: impl
  storage: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: lookup
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63e9e974b8
  says: the signer is read with call 0xe9e974b8 on another contract
  for:
  - what
  - evidence-1
  - notes

- id: pay
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63f53b9e99
  says: the router dispatches the payment 0xf53b9e99
  for:
  - what
- id: recover
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the router recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: payment
  tx: '0x4110537a1bc164a76bd6fdf1bcf669fedfca1a7c38a416ac6a697d401ed19173'
  to: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  ok: 'true'
  says: one signed payment was executed
  for:
  - what
- id: impl-uups
  call: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the implementation slot, so it is UUPS
  for:
  - action
  - justification
- id: owner
  call: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  fn: owner()(address)
  is: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  says: the owner that can upgrade the implementation
  for:
  - action
- id: allowance-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x7dc4ecce215f6ae2635d1cbe6b9f0cfd35e0f468'
  - '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  is: 0
  says: the paying operator has no standing USDT allowance to the router
  for:
  - justification
- id: allowance-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x7dc4ecce215f6ae2635d1cbe6b9f0cfd35e0f468'
  - '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  is: 0
  says: and no USDC allowance either
  for:
  - justification
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  is: 0
  says: The router holds 0 USDT at the block
  for:
  - notes
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  is: 0
  says: The router holds 0 USDC at the block
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed call reads its signer with 0xe9e974b8 and pays with 0xf53b9e99, the operator's USDT and USDC allowances to the router are 0, and the implementation carries proxiableUUID."
  claims: "a1374e4e719f179cf625dd79c40e22021b584dee5bb1a7e384c3509bfd8d8916"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed call reads its signer with 0xe9e974b8 and pays with 0xf53b9e99, the operator's USDT and USDC allowances to the router are 0, and the implementation carries proxiableUUID."
  claims: "843e19d372507d4782883cd527316fecf4cb7eed42f086e014db871451fefc16"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Impl bytecode at 0x1490 requires recovered signer == X.e9e974b8() else reverts, then marks nonce; tx 0x4110 (0xf53b9e99) paid 0.746825 USDT; router holds 0 USDT/USDC, allowances 0."
  claims: "53e2b5749bdb8c8494924e4f230eed469fa71b19c523c80ef08da263ba21d4f0"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM: no allowance stands, but a payer's approval is use, not a guard (the census on #5908); the fix is the owner's upgrade of the UUPS router."
  claims: "da04113246cbd20743887f4840431adc5fda7c78b744baf88148b239c96a4697"
related: []
---

## What happens

This router pays out stablecoins on requests that carry a signature. It recovers the signer with ECDSA, requires it to equal an address another contract returns, and marks the nonce used. A quantum computer that recovers that key could sign payments; what they can draw on is not established.

## Evidence

- The [decompiled code](code/0xf8acf2f18c0518ff725ada2b0fde411553cd430f6998eb5483c66d752474df0a.sol) compares the recovered signer with the address returned by 0xe9e974b8 and reverts otherwise.

## Reviewer notes

### Mechanism

The signed function builds a digest (internal 0x1edd, which also returns a contract address X), reads X.e9e974b8(), recovers the signature (OZ tryRecover, pc 10920) and requires equality (error 0x1164832a), then marks a nonce. PAYMENT_GAS per token (USDT 0x8900, USDC 0x8642 at initialisation). UUPS; owner is read from another contract (ecb709c1). One payment, 0.746825 USDT, at block 26,565,131. At the block the router held 0 ETH, 0 USDT and 0 USDC (other tokens were not read). The implementation is not verified, so its exits were not read. Rated MEDIUM (exposure rubric, step 3): no allowance stands at the block, but any payer can give one, so that is use, not a guard (the census on #5908); the fix is an owner upgrade.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x950032a28cc5d62be16d1b114dcd791b0f100055
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28
- Sourcify/Blockscout for 0xfa67abfd7ec55ebeb56d1f15a223541097ebda30: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x950032a28cc5d62be16d1b114dcd791b0f100055: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): LOW had rested on no allowance standing today.
