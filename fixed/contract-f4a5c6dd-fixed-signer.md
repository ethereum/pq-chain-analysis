---
id: contract-f4a5c6dd-fixed-signer
format: 2
title: This taker contract's signatures stop if its fixed owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key takes real code; the owner keeps its direct withdraw.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep owner 0x1dca...0d05 free of real code while this contract's signatures are needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: sel1271
  selector: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
  - notes
- id: ec
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 9060015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7f0000000000000000000000001dca3952c1fec91c2fafb2e2209e55150af80d051614
  says: the recovered address is compared with the immutable 0x1dca3952c1fec91c2fafb2e2209e55150af80d05
  for:
  - what
  - evidence-1
  - justification
  - action
- id: text
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 54657874696c652054616b657220436f6e74726f6c
  says: the code carries the text "Textile Taker Control"
  for:
  - what
- id: purpose
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 5369676e20746f2070726f766520796f7520636f6e74726f6c2074686973
  says: the sign-in text says it proves wallet control so Textile can request a quote
  for:
  - what
  - evidence-1
  - notes
- id: no-transfer
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7420617070726f766520616e79207472616e736665722c207472616465206f72
  says: the same text says the sign-in approves no transfer or trade
  for:
  - what
  - evidence-1
  - notes
- id: owner
  call: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: owner()(address)
  is: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  says: owner() is the same address
  for:
  - evidence-2
  - whose
- id: own-gate
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7f0000000000000000000000001dca3952c1fec91c2fafb2e2209e55150af80d058381169033829003
  says: the withdraw path requires CALLER to be that address
  for:
  - what
  - justification
  - whose
  - evidence-2
  - notes
- id: own-gate-2
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7f0000000000000000000000001dca3952c1fec91c2fafb2e2209e55150af80d0585163303
  says: the function at 0x1f354fb5 compares CALLER with the same owner
  for:
  - notes
- id: withdraw
  selector: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: withdraw(address,uint256)
  says: the contract has a withdraw function
  for:
  - what
  - justification
  - whose
  - notes
- id: owner-code
  code: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  is: empty
  says: the owner key's account has no code
  for:
  - evidence-2
  - action
- id: owner-nonce
  nonce: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  is: 384
  says: the owner key has sent 384 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a260ee-9989-72f0-8608-486b3fa339b8, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the ERC-1271 check compares the recovered signer with the fixed owner, the code's sign-in text says it proves wallet control for a quote and approves no transfer, and the owner keeps the direct withdraw; no other card covers it."
  claims: "74d68b9c4d83181258735d56edf58c8175adc832cda7c19455f022c0b5d75419"
related: []
---

## What happens

This contract answers ERC-1271 checks for a Textile sign-in: the signature must recover to its fixed owner, proving wallet control so Textile can request a quote, and its message says it approves no transfer. If that key takes real code, the sign-in stops; the owner keeps its direct withdraw.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f#code) recovers the signature with ecrecover, compares it with the fixed owner 0x1dca...0d05, and carries the Textile sign-in text.
- That [key](https://etherscan.io/address/0x1dca3952c1fec91c2fafb2e2209e55150af80d05) has no code and has sent 384 transactions; withdraw requires it as the caller.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) recovers the signer through the precompile with all remaining gas (0x161d) and compares it with the immutable 0x1dca3952c1fec91c2fafb2e2209e55150af80d05 (0x165b), returning the magic value only on a match. The same immutable is returned by owner() and gates withdraw(address,uint256) and the function at 0x1f354fb5 by CALLER (0x07ee, 0x0b3a). The ERC-1271 answer is a sign-in, not a value path: the message says it proves wallet control so Textile can request a quote and approves no transfer or trade, and isValidSignature returns only the magic value. The contract also holds Uniswap v4 PoolManager and USDC as immutables and has unlockCallback and takerControl(bytes32,uint256). There is no setter for the owner: replacing it needs a new contract.

### Checks

- eth_getCode at block 26,590,000: 7,021 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x1dca3952c1fec91c2fafb2e2209e55150af80d05
- Sourcify/Blockscout for 0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $9
- The ERC-1271 answer is a sign-in: the code's message says it proves wallet control so Textile can request a firm quote and approves no transfer or trade.
- The function at 0x1f354fb5 compares CALLER with the same owner (0x0b3a).
- Ruled out: an ERC-1271 fallback to the owner's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: confirmed for #1341 after re-reading at the block; the code's sign-in text answers what the ERC-1271 answer is for.
