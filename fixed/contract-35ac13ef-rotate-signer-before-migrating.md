---
id: contract-35ac13ef-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the sole stored signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the live owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  code: decompiled
  code_url: code/0xe44385fd5ad0b93a89f9b9080f10b5768edeebec7d10c1a40562d8ec2f1cf3f9.sol
  proxy_of: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  copies: 4
  family: a26ec3fd1e90fe0259eec37d5bc3cdf3
  upgradeable: 'yes'
  admin: '0x2d9d5423858aaa7f2beba63d130dc3d500e058cb'
value:
  usd: 20277
  basis: held
activity:
  txs_90d: 2254
impact: liveness
action: Have the owner add a new signer with 0xeb12d61e, then remove 0x95c3e395...0412 with 0x54c4633e, before that
  key's account takes real code.
evidence_level: executed
checks:
- id: rec
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 600060018a858585604051600081526020016040526040516120fb949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: invsig
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 5441534b4f4e46554e443a20696e76616c696420736967
  says: withdrawals revert with 'invalid sig' when the signatures do not pass
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: issigner
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0x7df73e2700000000000000000000000095c3e39534ca9d0a2add24b3b193987c8d9b0412'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x95c3e395...0412 is in the stored signer set
  for:
  - action
  - what
- id: m
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: getM()(uint256)
  is: 1
  says: one signature is required
  for:
  - what
- id: total
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: getTotal()(uint256)
  is: 1
  says: the set holds one signer
  for:
  - what
- id: skcode
  code: '0x95c3e39534ca9d0a2add24b3b193987c8d9b0412'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: sknonce
  nonce: '0x95c3e39534ca9d0a2add24b3b193987c8d9b0412'
  is: 0
  says: the signer has nonce 0
  for:
  - notes
- id: owner
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: owner()(address)
  is: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  says: the owner is 0x8ee64abb...6265
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an EIP-7702 account, not real code
  for:
  - what
- id: ownernonce
  nonce: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  is: 8
  says: 'the owner has nonce 8: a live key'
  for:
  - justification
- id: add
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  is: 0x
  says: 0xeb12d61e adds a signer when the owner calls it
  for:
  - action
  - justification
  - what
- id: addno
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - what
- id: del
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0x54c4633e00000000000000000000000095c3e39534ca9d0a2add24b3b193987c8d9b0412'
  from: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  reverts_with: number of signers cannot smaller than threshold M
  says: the sole signer can be removed only after another is added
  for:
  - action
- id: ownwd
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0xda089e2900000000000000000000000000000000000000000000000000000000000000600000000000000000000000008ee64abbb6c22c7f56625c0f5a1367844e08626500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8ee64abbb6c22c7f56625c0f5a1367844e086265'
  is: 0x
  says: the owner moves tokens out without any signature (0xda089e29)
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  is: '12303533887'
  says: the proxy holds 12,303.53 USDT
  for:
  - notes
- id: wpaused
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: withdrawPaused()(bool)
  is: false
  says: withdrawals are not paused at the block
  for:
  - notes
- id: wpausednow
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: withdrawPaused()(bool)
  is: false
  at: 26538999
  says: nor at block 26,538,999
  for:
  - notes
- id: rtx
  tx: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  to: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  ok: true
  says: a real withdrawal sent to this proxy succeeded
  for:
  - evidence-2
- id: rtoday
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: today
  ok: true
  says: it succeeds replayed as sent
  for:
  - evidence-2
- id: r8151
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 with its own gas limit
  for:
  - evidence-2
- id: rcode
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 when the signer's account has real code
  for:
  - evidence-2
  - justification
  - what
- id: rdel
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-35ac13ef, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''A withdrawal pays out only with a signature'' is false: the owner''s 0xda089e29 moves
    any held token or ETH to any address unsigned (used at block 26,433,596 for 15,000 USDT and 2,100 USDC). Say
    ''A user''s withdrawal pays out only with a signature, recovered with ecrecover, from the stored signer set:
    one key, 0x95c3...0412, threshold 1; the owner can still move the funds out without one (0xda089e29).'' The
    last clause is what supports impact liveness.; whose: not established is wrong: Depo (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TASKONFUND proxy (impl 0x97ed...433a; 4 addresses): a user''s signed withdrawal recovers by ecrecover
    and needs the stored signer set (one key 0x95c3...0412, no code, threshold 1); no ERC-1271. The owner (an EIP-7702
    account; owner-only calls check the sender) can add a signer and move funds out without a signature. LOW ->
    INFORMATIONAL PQ-17, liveness, whose not established. Refuter objected that what-1 hid the owner''s signature-free
    route (fixed with its check) and that whose should be users; the reader left whose unset: campaign deposits
    found cover about 3,000 USDT of the 12,303 USDT and 7,215 USDC held, and the owner sweeps, so no read shows
    whose the balance is.'
related: []
---

## What happens

A user's withdrawal pays out only with an ecrecover signature from the stored signer set (one key, 0x95c3e395...0412, threshold 1); the owner can move funds out without one. If that key takes real code, user withdrawals revert until the owner adds a signer; an EIP-7702 delegation keeps working.

## Evidence

- [The implementation](https://etherscan.io/address/0x97edcc0f6bb77191b4bf69a930e6d2383397433a#code) recovers withdrawal signatures with ecrecover and holds no ERC-1271 selector.
- [A real withdrawal](https://etherscan.io/tx/0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01) passes replayed under EIP-8151 and reverts once the signer's account has real code.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Proxy 0x35ac13ef...a0ad (EIP-1967, admin 0x2d9d5423...58cb) runs 0x97edcc0f...433a, whose revert strings say TASKONFUND. Withdraw 0x35a776ca(id, assets, recipient, nonce, expiry block, signatures) rejects a used nonce, a paused state or an expired block, then recovers each 65-byte signature with ecrecover (precompile 0x01, all gas) and counts those in the signer map (slot 0x65); fewer than getM() reverts 'TASKONFUND: invalid sig'. The set holds one key, 0x95c3e39534ca9d0a2add24b3b193987c8d9b0412 (no code, nonce 0, also the recovery the study saw in 541 window calls), threshold 1. 0xeb12d61e adds and 0x54c4633e removes a signer, both owner-only; removal needs more signers than getM(), so the owner adds first. Owner 0x8ee64abbb6c22c7f56625c0f5a1367844e086265 is an EIP-7702 account (nonce 8); its checks are msg.sender, not signatures. 0xda089e29 lets the owner move tokens or ETH out with no signature, so nothing is locked. Replay of withdrawal 0xe3615317... (block 26,381,536, sender = recipient 0x524932b9...9f86): today ok, eip8151 ok, eip8151_signer_code reverts, eip8151_signer_delegated ok. The withdrawal is a direct call to this proxy, and the USDT transfer it makes checks no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the implementation.
- Ruled out: A fixed gas amount: the recovery STATICCALL is given GAS, and the eip8151 replay passes at the sender's own limit.
- Ruled out: Locked funds: the owner's 0xda089e29 moves the proxy's tokens without a signature (succeeds by eth_call from the owner).
- Ruled out: A path closed for good: withdrawals are not paused at blocks 26,438,999 and 26,538,999.
- Ruled out: A direct path: in the code read, every withdrawal needs a signature from the stored set, whoever sends it.
- Ruled out: Filed format-1 cards 35ac13ef-rotate-signer-before-migrating and 35ac13ef-sender-gas-limits: this row reviews the first; the gas card (transaction 0xb6045657...) is a separate root issue, not re-read here.
- Ruled out: The family: the study counts four addresses with this code and all of its value at this one; the others are not re-read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
