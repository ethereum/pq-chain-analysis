---
id: contract-bc27b882-claim-needs-no-code
format: 2
title: "Claimants who move their account to code cannot claim their tokens"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a claimant moves its account to code; then the claim functions refuse it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbc27b882b65e40205efcb9373b11b06caa7c0f81#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell claimants to claim their tokens and ETH before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  has: "333b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  has: "4e6f20636f6e74726163742063616c6c7320616c6c6f776564"
  says: "the runtime code carries the revert reason No contract calls allowed"
  for:
  - what
  - evidence-1
- id: claim-selector
  bytecode: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  has: "636fd1101b"
  says: "the dispatcher pushes the selector 0x6fd1101b of a claim function"
  for:
  - what
  - evidence-2
- id: signature-reason
  bytecode: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  has: "4974206973206e6f742076616c696420726170696420436c696e6521"
  says: "the runtime code carries the revert reason It is not valid rapid Cline!"
  for:
  - notes
- id: tx-claim
  tx: "0x968abb99f9142ed0d82ca03c81eab41af8021a42e1f89adeaa5afe7c8cf571e4"
  to: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  ok: true
  says: "a claim transaction to the contract succeeded"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  data: "0x6fd1101b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000855adc1e3339d7a32ab091b61784265984452269000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000153ae36030000000000000000000000000000000000000000000000000000000153ae360300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000359772408fdcbb6e1900000000000000000000000000000000000000000000001e16ba0761311635840000000000000000000000000000000000000000000000000000000000000041919b3a6038e48e9d293db15f75d60b3179194872d1016aab38ed9a320dc7b86640477b789140e4dc04c36fb65b1c8c42db79738fbc40433299922d8b678546e31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x855adc1e3339d7a32ab091b61784265984452269"
  at: 25818800
  is: "0x"
  says: "the claim call succeeds from the account with no code"
  for:
  - what
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  data: "0x6fd1101b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000855adc1e3339d7a32ab091b61784265984452269000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000153ae36030000000000000000000000000000000000000000000000000000000153ae360300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000359772408fdcbb6e1900000000000000000000000000000000000000000000001e16ba0761311635840000000000000000000000000000000000000000000000000000000000000041919b3a6038e48e9d293db15f75d60b3179194872d1016aab38ed9a320dc7b86640477b789140e4dc04c36fb65b1c8c42db79738fbc40433299922d8b678546e31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x855adc1e3339d7a32ab091b61784265984452269"
  at: 25818800
  override:
    "0x855adc1e3339d7a32ab091b61784265984452269":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "No contract calls allowed"
  says: "the claim call reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  data: "0x6fd1101b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000855adc1e3339d7a32ab091b61784265984452269000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000153ae36030000000000000000000000000000000000000000000000000000000153ae360300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000359772408fdcbb6e1900000000000000000000000000000000000000000000001e16ba0761311635840000000000000000000000000000000000000000000000000000000000000041919b3a6038e48e9d293db15f75d60b3179194872d1016aab38ed9a320dc7b86640477b789140e4dc04c36fb65b1c8c42db79738fbc40433299922d8b678546e31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x855adc1e3339d7a32ab091b61784265984452269"
  at: 25818800
  override:
    "0x855adc1e3339d7a32ab091b61784265984452269":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "No contract calls allowed"
  says: "the claim call reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-other-address
  call: "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  data: "0x6fd1101b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000855adc1e3339d7a32ab091b61784265984452269000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000153ae36030000000000000000000000000000000000000000000000000000000153ae360300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000359772408fdcbb6e1900000000000000000000000000000000000000000000001e16ba0761311635840000000000000000000000000000000000000000000000000000000000000041919b3a6038e48e9d293db15f75d60b3179194872d1016aab38ed9a320dc7b86640477b789140e4dc04c36fb65b1c8c42db79738fbc40433299922d8b678546e31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  at: 25818800
  reverts_with: "It is not valid rapid Cline!"
  says: "the same calldata from another account with no code reverts: the claim signature is the caller's own"
  for:
  - notes
- id: user-code
  code: "0x855adc1e3339d7a32ab091b61784265984452269"
  is: empty
  says: "the claiming account has no code at the block"
  for:
  - evidence-2
- id: token-held-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  is: 141143260410000020000000
  says: "the contract holds a nonzero SHIB balance at the block"
  for:
  - what
  - evidence-3
- id: token-held-link
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xbc27b882b65e40205efcb9373b11b06caa7c0f81"
  is: 12072232108032
  says: "the contract holds a nonzero LINK balance at the block"
  for:
  - evidence-3
sources:
- who: "skylenet:T-01a2990b-a4fd-7170-99d9-50b6c3a65a1e, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified claim contract pays claims in tokens and ETH only to callers without code. A claimant whose account moves to code can no longer claim, and the code cannot change. At the block it holds only dust.

## Evidence

- The [bytecode](https://etherscan.io/address/0xbc27b882b65e40205efcb9373b11b06caa7c0f81#code) reads the caller's code size in ten places and carries the revert reason "No contract calls allowed".
- [This claim](https://etherscan.io/tx/0x968abb99f9142ed0d82ca03c81eab41af8021a42e1f89adeaa5afe7c8cf571e4) succeeded from an account with no code; the same call reverts "No contract calls allowed" with code on the caller.
- [The contract](https://etherscan.io/address/0xbc27b882b65e40205efcb9373b11b06caa7c0f81#code) holds small balances of priced tokens at the block, including SHIB and LINK.

## Reviewer notes

### Mechanism

The contract is an unverified claim contract (16,060 bytes). Its public claim functions, selectors 0x6fd1101b, 0xaca2dd23, 0x7be8f3c7 and 0x973cbcd8, each begin with CALLER EXTCODESIZE ISZERO and revert "No contract calls allowed" when the caller has code (gates at 0x1c58, 0x2546, 0x1f40 and 0x2297). Each then checks a 65-byte signature through the shared verifier at 0x27da: it recovers the signer and requires the recovered address to equal CALLER, reverting "It is not valid rapid Cline! " otherwise. The claim pays the caller: the token claims call balanceOf(CALLER) and transfer to CALLER, and the ETH claim transfers to CALLER. An EIP-7702 designator or any real code makes the gate revert, and the signature cannot be handed to another address. The oracle (slot 6, 0x6a70200c...) calls 0xc48028d3, which writes per-address allocations; the owner-only 0x51ceceb9 withdraws the contract's balance to 0x110b50dd..., not to claimants. No other function pays a claimant's balance.

### Checks

- At block 25,818,800: the historical claim 0x968abb99... from 0x855adc1e... (no code) succeeds; the same calldata with the 0xef0100 designator or a Safe's code on the caller reverts "No contract calls allowed"; from another codeless address it reverts "It is not valid rapid Cline! ". At block 26,660,000 the same call from 0x855adc1e... reverts "Min transfer amount" but with code still reverts "No contract calls allowed" first.
- The contract held 6.3029 ETH and 17,811.88 USDC and 6,780.86 USDT at block 26,438,999; around blocks 26,462,740 to 26,462,753 a claimant (0xa820e691...) claimed 6.3 ETH and about 17,811 USDC and 6,780 USDT through 0x7be8f3c7 and 0xaca2dd23. At block 26,660,000 it holds six priced tokens (SHIB, LINK, BNB, WETH, USDC, USDT); the value rounds to $0.
- The bytecode holds ten CALLER EXTCODESIZE sequences and the revert strings; the four claim selectors are in the dispatcher.

### Questions

- Does any claimant still have an allocation at the block? No check shows one: the replayed claim reverts "Min transfer amount" at block 26,660,000, and what the contract holds rounds to $0.
- Whether the oracle's 0xc48028d3 allocation setter can move an existing claimant's allocation to another address is not established; the claim itself still requires the claimant's own signature and pays the caller, so the oracle cannot claim for it.

### History

- 2026-12-21: read from the decompilation and replayed at block 25,818,800; filed from the 0xbc27b882 lead on #4207.
- 2026-12-21: narrowed on task #4252: no check shows an allocation left at the block.
