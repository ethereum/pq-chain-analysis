---
id: contract-24e830d3-rotate-signer-before-migrating
format: 2
title: TAStakingV2 signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves its account to real code; the owner can install a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  code: decompiled
  code_url: code/0x2ba087d28076964c0ffcc88afab48d6e9e6dc80fa7fe75af744830fb7cfe869d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
value:
  usd: 7101
  whose: users
  basis: held
activity:
  txs_90d: 2437
impact: liveness
action: Replace signer 0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc from the owner account before that key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 7f54415374616b696e67563200000000000000000000000000000000000000000b
  says: the code's EIP-712 domain name is the short string TAStakingV2
  for:
  - what
- id: signer
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: signer()(address)
  is: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  says: the stored signer key at the block
  for:
  - action
  - justification
  - what
- id: slot7
  storage: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  slot: '7'
  is: '0x0000000000000000000000008c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  says: storage slot 7 holds the signer
  for:
  - what
- id: slot7-then
  storage: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  slot: '7'
  at: 26390034
  is: '0x0000000000000000000000008c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  says: the same signer was stored just before the claim of 2026-11-11
  for:
  - evidence-1
- id: slot7-now
  storage: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  slot: '7'
  at: 26538999
  is: '0x0000000000000000000000008c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  says: the signer is unchanged at block 26,538,999
  for:
  - justification
- id: signer-code
  code: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  is: 0
  says: the signer key has nonce 0
  for:
  - notes
- id: owner
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: owner()(address)
  is: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: owner-nonce
  nonce: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
  is: 146
  says: the owner has nonce 146
  for:
  - notes
- id: setsig-sel
  selector: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: setSigner(address)
  says: the code has a function with the selector of setSigner(address)
  for:
  - action
  - evidence-2
- id: setsig-owner
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000001234'
  from: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
  is: 0x
  says: the owner can set a new signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-other
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000005678'
  says: anyone but the owner is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
  - what
- id: claim-tx
  tx: '0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3'
  to: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  ok: true
  says: a claim carrying the signer's signature succeeded on 2026-11-11
  for:
  - evidence-1
- id: allgas
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: claims
  logs: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  topic: '0xb61ea1968b398907a667c9212c89fa16dce70625c19e4a0b020e3d6938b59dec'
  from: 26437000
  to: 26438999
  count: 4
  says: four claim events in the 2,000 blocks to the block
  for:
  - notes
- id: sweep
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  data: '0x7c4304ff000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000018534acf2'
  from: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
  is: 0x
  says: the owner can move the whole USDT balance out without a signature
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  is: '6529789170'
  says: the contract holds 6,529.79 USDT at the block
  for:
  - notes
- id: claim-orig
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  at: 26390034
  from: '0x4534293120aa13d3653f139b4600360c0d1d8d81'
  data: '0xd5fa19a90000000000000000000000000000000000000000000000000000000008ecacbc000000000000000000000000000000000000000000000049c9ff07f378f9c8230000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006af4146100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415b120087f9eab712f8b74c00debca215c5d800815580c192ab4c6b011ea6c14d441fcfde9a96801aef088508627392f4d2e1c72dbbe00bac1fe8bf790d3ec4001c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the claim of tx 0xd1cdb3bf… succeeds from its sender with its calldata at the block before
  for:
  - evidence-1
  - what
- id: claim-tampered
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  at: 26390034
  from: '0x4534293120aa13d3653f139b4600360c0d1d8d81'
  data: '0xd5fa19a90000000000000000000000000000000000000000000000000000000008ecacbd000000000000000000000000000000000000000000000049c9ff07f378f9c8230000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006af4146100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415b120087f9eab712f8b74c00debca215c5d800815580c192ab4c6b011ea6c14d441fcfde9a96801aef088508627392f4d2e1c72dbbe00bac1fe8bf790d3ec4001c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same claim with the USDT amount raised by one unit is refused by the signer check
  for:
  - evidence-1
  - what
- id: claim-other
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  at: 26390034
  from: '0x0000000000000000000000000000000000005678'
  data: '0xd5fa19a90000000000000000000000000000000000000000000000000000000008ecacbc000000000000000000000000000000000000000000000049c9ff07f378f9c8230000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006af4146100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415b120087f9eab712f8b74c00debca215c5d800815580c192ab4c6b011ea6c14d441fcfde9a96801aef088508627392f4d2e1c72dbbe00bac1fe8bf790d3ec4001c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid nonce
  says: the exact claim bytes from another caller fail on the per-caller nonce, before the signature
  for:
  - notes
- id: wd-orig
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  at: 26438247
  from: '0x6fbb7e7d4dfc779171b9d0ed33b11b0ca1429d5c'
  data: '0x18daad3b00000000000000000000000000000000000000000000000000000000000001f7000000000000000000000000000000000000000000000027b509ba94b4f617450000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006afcee7300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041c9f9cca67059ac43fd049c24deea1bbc74ebcab118d850e57fd8b37690d760520de0ba40ecb7289e969783775d036e666ca3ed82e86f68170b6cb5b1b8b3a8701b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the stake withdrawal of tx 0xa9fd20cd… (stake 503, 161.14 USDT back to its staker) succeeds from its sender
    at the block before
  for:
  - what
  - whose
- id: wd-tampered
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  at: 26438247
  from: '0x6fbb7e7d4dfc779171b9d0ed33b11b0ca1429d5c'
  data: '0x18daad3b00000000000000000000000000000000000000000000000000000000000001f7000000000000000000000000000000000000000000000027b509ba94b4f617460000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006afcee7300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041c9f9cca67059ac43fd049c24deea1bbc74ebcab118d850e57fd8b37690d760520de0ba40ecb7289e969783775d036e666ca3ed82e86f68170b6cb5b1b8b3a8701b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: 'the same stake withdrawal with one unit changed is refused by the signer check: withdrawing a stake needs
    the signer'
  for:
  - what
- id: wd-count
  logs: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  topic: '0x6e452f8f48a264f3972388b7f4eb35e2436b4cb4460addb820f57f3fc2f3fe18'
  from: 26437000
  to: 26438999
  count: 2
  says: two signed stake withdrawals in the 2,000 blocks to the block
  for:
  - whose
- id: wd-usdt
  logs: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  topic: '0x6e452f8f48a264f3972388b7f4eb35e2436b4cb4460addb820f57f3fc2f3fe18'
  from: 26437000
  to: 26438999
  has: dac17f958d2ee523a2206206994597c13d831ec7
  says: stake withdrawals pay USDT stakes back to stakers
  for:
  - whose
- id: wd-later
  logs: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  topic: '0x6e452f8f48a264f3972388b7f4eb35e2436b4cb4460addb820f57f3fc2f3fe18'
  from: 26537000
  to: 26538999
  min: 1
  says: signed stake withdrawals continue after the block
  for:
  - notes
- id: claim-log-user
  logs: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  topic: '0xb61ea1968b398907a667c9212c89fa16dce70625c19e4a0b020e3d6938b59dec'
  from: 26437000
  to: 26438999
  has: 882dd874f25a1db72d5dc07d50827ac9718eccf3
  says: claims are sent by users other than the claim of 2026-11-11's sender
  for:
  - notes
- id: pool-other
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  from: '0x0000000000000000000000000000000000005678'
  data: '0x7c4304ff000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000018534acf2'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000005678'
  says: withdrawPool is the owner's alone; a staker has no direct route
  for:
  - what
- id: paused-now
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: paused()(bool)
  at: 26538999
  is: false
  says: not paused at block 26,538,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-24e830d3-rot-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TAStakingV2: staking, restaking, USDT/TA claims and stake withdrawals need the one
    stored signer''s ECDSA signature (no ERC-1271); the owner (live EIP-7702 account) can setSigner; withdrawPool
    is owner-only and pays the owner, so stakers have no signature-free route. Users (stake withdrawals pay USDT
    back). LOW -> INFORMATIONAL PQ-17, liveness, candidate (unverified). Refuter objected to the scope, whose and
    evidence-1; the author reworked the card with the refuter''s checks; the same refuter agreed.'
related: []
---

## What happens

Users stake, restake, claim USDT or TA and withdraw stakes here only with a signature of its one stored signer key, recovered by ECDSA; no ERC-1271 path. If that key's account takes real code, claims and stake withdrawals stop until the owner sets a new signer; an EIP-7702 delegation still works.

## Evidence

- [A claim on 2026-11-11](https://etherscan.io/tx/0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3) succeeded with the stored signer's signature; the same call with the amount changed by one unit is refused with Invalid signature.
- [Runtime code](https://etherscan.io/address/0x24e830d3205e08bc124d8de8a3cfea28cab8a313#code) recovers with ecrecover, has no ERC-1271 selector, and lets only the owner replace the signer.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation, then tested with calls. The EIP-712 domain is named TAStakingV2. Every user function recovers an EIP-712 hash with OpenZeppelin ECDSA (a STATICCALL to address 1 with no fixed gas amount) and reverts 'Invalid signature' unless the result equals the signer in storage slot 7 (signer() reads it): claim USDT (0xd5fa19a9), claim TA (0xf0b272c1), restake (0xf72b09a6), stake a token (0xb8b39c1d), stake ETH (0xa24aed11) and withdraw a stake (0x18daad3b). A claim pays USDT to the caller and burns its TA; a stake withdrawal pays the staked token back to the staker. Changing one unit of a real claim or stake withdrawal, sent from its own sender at the block before, makes it revert 'Invalid signature'. The USDT the contract holds backs these stakes and rewards; the owner's withdrawPool(address,uint256) can also move it out, to the owner. The function with the selector of setSigner(address) writes slot 7 and reverts OwnableUnauthorizedAccount for anyone but owner(); the owner, an EIP-7702 delegated account, passes it in a call at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a direct path for users: every user function that moves tokens takes the signer's signature (decompilation; a changed claim and a changed stake withdrawal both revert 'Invalid signature'); withdrawPool is owner-only and pays the owner, so it is not a staker's route.
- Ruled out: a closed path: the contract is not paused at the block or at block 26,538,999, claims ran up to block 26,438,946 (2026-11-18), signed stake withdrawals continue in blocks 26,537,000-26,538,999, and the signer in slot 7 is unchanged at block 26,538,999.
- Ruled out: a dead owner: owner() is an account with an EIP-7702 delegation and nonce 146; it can call the setter itself, and a call from it at the block passes.
- Ruled out: the gas cost: real claims sent with limits 15 and 16 gas above the least that passes fail under EIP-8151 with nobody migrating; that is the separate card contract-24e830d3-sender-gas-limits for this address, not this notice.
- Ruled out: the older format-1 card rated this LOW; a key holder that must move its own account to real code first makes it a migration notice (INFORMATIONAL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
