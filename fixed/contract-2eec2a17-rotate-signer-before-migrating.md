---
id: contract-2eec2a17-rotate-signer-before-migrating
format: 2
title: A Hashflow pool's quote signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Quotes stop verifying once the signer takes real code; the operations account can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  code: bytecode
  code_url: https://etherscan.io/address/0x2eec2a17538fed7f5298ea9bb7e245e9f941f427#code
  proxy_of: '0xb2d3fad0ed7167e306d4c911447cc8d3eba41413'
  copies: 5
  family: d04655ad6791001165c0ca32c72fc06d
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner, called from the operations account, before the signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xb2d3fad0ed7167e306d4c911447cc8d3eba41413'
  has: 6035546001600160a01b031662003611848463ffffffff6200395a16565b6001600160a01b0316146200363a5760405162461bcd60e51b815260040162000a479062004a78565b
  says: the code reads the stored signer (slot 0x35), recovers the signature and reverts with 'Invalid signer' unless
    they are equal
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0xb2d3fad0ed7167e306d4c911447cc8d3eba41413'
  has: 5b6036546001600160a01b031633146200255e57
  says: updateSigner first requires the caller to equal the account stored in slot 0x36
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xb2d3fad0ed7167e306d4c911447cc8d3eba41413'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer-call
  call: '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  fn: getSigner()(address)
  is: '0x244ABe1c84a8Bf759A27e2A51FD3eE084eBA69f7'
  says: the stored signer at the block
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  is: empty
  says: the signer is an ordinary account at the block
  for:
  - what
- id: ops-call
  call: '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  fn: getOperations()(address)
  is: '0x6A04941De896E4215Eeb8e6eb1b72AD2904D2402'
  says: the operations account at the block
  for:
  - action
  - evidence-2
  - what
- id: ops-slot
  storage: '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  slot: '0x36'
  is: '0x0000000000000000000000006a04941de896e4215eeb8e6eb1b72ad2904d2402'
  says: slot 0x36 holds the operations account
  for:
  - evidence-2
- id: ops-eoa
  code: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is: empty
  says: the operations account is an ordinary account at the block
  for:
  - what
- id: name
  call: '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  fn: getPoolName()(string)
  is: LedgerPrime Public
  says: the pool's name
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2eec2a17538fed7f5298ea9bb7e245e9f941f427'
  is: '0'
  says: the pool holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2eec2a17, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LedgerPrime Public pool (a clone of unverified Hashflow pool code, read from disassembly and
    a decompiler): trade accepts a quote only if its ECDSA signature recovers to a stored signer; the operations
    account replaces it. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL; a candidate (a
    second reading should confirm that trade reaches the signer comparison; it is in the card''s questions). The
    pool holds no ETH; whose is empty. The refuter agreed. The clone 0x3c7a1e37fe9c19af81ea1cef4a024bf858c1877 (CL
    Capital Stable Pool, same code and signer key) is listed on the task.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks pass: pool recovers a quote signature and requires it to equal stored signer (slot 0x35), no ERC-1271 selector, updateSigner gated by ops account (slot 0x36), no other finding."
  claims: "0a06c07fb4abf2a0a63642409cc754edac189bde565b249e35ae3f0a4764e325"
related: []
---

## What happens

The LedgerPrime Public pool accepts a quote only if its ECDSA signature recovers to the stored signer key. If the signer's account takes real code, its quotes are refused; an EIP-7702 delegation keeps working. The operations account can replace the key. The pool holds no ETH.

## Evidence

- The pool's [unverified code](https://etherscan.io/address/0xb2d3fad0ed7167e306d4c911447cc8d3eba41413#code) requires the recovered address to equal the stored signer, else "Invalid signer".
- [updateSigner](https://etherscan.io/address/0xb2d3fad0ed7167e306d4c911447cc8d3eba41413#code) is limited to the operations account stored in slot 0x36.

## Reviewer notes

### Mechanism

The pool is an EIP-1167 clone of 0xb2d3fad0..., whose code is unverified (read from disassembly and a decompiler). Its trade path calls the standard ECDSA recover on the quote's signature and requires the result to equal the signer in slot 0x35, else it reverts with 'HashflowPrivPool: Invalid signer'. updateSigner(address) (selector 0xa7ecd37e) requires msg.sender to equal slot 0x36 (the operations account) and writes slot 0x35. No function other than the one-time initialize writes slot 0x36, and initialize is closed (slot 0 = 1). The code has no isValidSignature call (neither ERC-1271 selector appears).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: another pool of the same code, 0x3c7a1e37fe9c19af81ea1cef4a024bf858c1877 (CL Capital Stable Pool), has the same signer key 0x244abe1c... and its own operations account; it holds no ETH at the block and is not covered by this card.
- Ruled out: the signer does not gate any other act here; the operations account gates updateCap, listAsset, transferAssets and similar, and it is a different account from the signer.
- Ruled out: dormancy is not claimed: the latest events Blockscout lists for the pool are from January 2022, but no state check covers the span up to the block.

### Questions

- The code is unverified, so which external function reaches the signer comparison (trade, selector 0x58ca9a58) rests on its dispatch table and disassembly: a second reading of the bytecode is needed to confirm it.
- Whose liquidity the pool would hold is not shown: the pool holds no ETH at the block, and its token holdings were not enumerated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
