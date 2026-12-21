---
id: contract-3d6d7239-rotate-signer-before-migrating
format: 2
title: Bridge guardian must replace its signing key before taking real code
status: candidate
severity: INFORMATIONAL
justification: Signed withdrawals stop if the guardian's account takes real code; the guardian can replace its key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#code
  copies: 2
  family: 6657407f82412684a864711e60d3212e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the guardian key with setGuardian before the guardian's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sigmsg
  bytecode: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  has: 42726964676549543a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''BridgeIT: invalid signature'''
  for:
  - evidence-1
  - justification
  - what
- id: wsel
  bytecode: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  has: 635fcd6e64
  says: the dispatcher has the signed withdrawal function, selector 0x5fcd6e64 (uint256,address,uint256,bytes)
  for:
  - what
- id: no1271
  selector: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: guardian
  call: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  fn: guardian()(address)
  is: '0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd'
  says: the guardian whose signature the withdrawal checks
  for:
  - action
  - evidence-2
  - what
- id: relayer
  call: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  fn: relayer()(address)
  is: '0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd'
  says: the relayer is the same account as the guardian
  for:
  - evidence-2
  - what
- id: gcode
  code: '0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd'
  is: empty
  says: the guardian account has no code at the block
  for:
  - evidence-2
- id: gnonce
  nonce: '0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd'
  is: 0
  says: the guardian account has never sent a transaction
  for:
  - notes
- id: rotate
  call: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  data: '0x8a0dac4a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd'
  is: 0x
  says: setGuardian(address) succeeds when the guardian calls it
  for:
  - action
  - justification
  - what
- id: rotate-guard
  call: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  fn: setGuardian(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'BridgeIT: not guardian'
  says: setGuardian refuses any caller but the guardian
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b'
  is: 0
  says: the bridge holds no ETH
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
- who: r-3d6d7239, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified ETH bridge whose signed withdrawal pays out only when ECDSA recovers the stored guardian;
    the guardian can install a new key with setGuardian. Kept as an INFORMATIONAL PQ-17 migration notice on bytecode
    evidence, a candidate; the bridge holds 0 ETH and the guardian key has never sent a transaction; whose stays
    empty, and who holds the key stays an open question. The refuter read the bytecode itself and agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: justification settled: recover+sigmsg+wsel show the ECDSA check against the stored guardian, no1271 rules out an ERC-1271 path, rotate/rotate-guard show setGuardian rotation works"
  claims: "bfef0f3ec5d8234414971ea8fb7d404c142784dfa9ba2ce69d11a51467bba14f"
related: []
---

## What happens

This bridge pays out ETH when its relayer submits a withdrawal signed by the guardian key, checked with ECDSA. If the guardian's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The guardian can set a new key with setGuardian. The bridge holds no ETH.

## Evidence

- The [unverified code](https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#code) calls the ECDSA precompile and reverts with "BridgeIT: invalid signature".
- [guardian() and relayer()](https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#readContract) both return 0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd, an account with no code.

## Reviewer notes

### Mechanism

Unverified code; read from a decompilation and the bytecode. Selector 0x5fcd6e64 (uint256 id, address to, uint256 amount, bytes sig) requires msg.sender == relayer, not paused, the id not processed and enough ETH, then recovers a 65-byte signature with the ecrecover precompile (PUSH1 0x01 ... GAS STATICCALL at 0x2f29-0x2f3f, all gas forwarded), requires the result to equal guardian (slot 0) else 'BridgeIT: invalid signature', marks the id and transfers the ETH. setGuardian(address) (0x8a0dac4a) is guarded by msg.sender == guardian ('BridgeIT: not guardian') and rejects the zero address; an eth_call from the guardian at the block succeeds. Because that guard is msg.sender only, a guardian whose account already has real code can still call it. guardian and relayer are the same EOA (slots 0 and 1), which has never sent a transaction (nonce 0). The guardian also holds direct functions (rescueNative, rescueERC20, emergencyRefund, setRelayer, setFee) that need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (5a fa), so the 6,100-gas price breaks nothing by itself.
- Ruled out: an ERC-1271 path for a guardian with code: selector 0x1626ba7e is absent from the code.
- Ruled out: the key unset or a contract: guardian() returns a nonzero address with no code.
- Ruled out: a pause closing the path: paused() is false at the block.
- Ruled out: a direct path: the guardian's rescueNative can also send the contract's ETH without a signature (decompiled reading only), so a guardian that moved to code still controls the funds; the signed withdrawal by the relayer is what stops.

### Questions

- Has the signed withdrawal (selector 0x5fcd6e64) ever been executed here, and who operates the guardian key 0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd? It has never sent a transaction; the deposit counter nonce() reads 0. Only the contract's logs can show its use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
