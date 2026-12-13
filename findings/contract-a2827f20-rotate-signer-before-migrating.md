---
id: contract-a2827f20-rotate-signer-before-migrating
format: 2
title: Arcade reward claims stop if the reward signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2827f20dcf600e3f7ae69802a565fe3aa01c831#code
  copies: 1
  upgradeable: 'no'
  admin: '0x575c2bc0190638b7d7a75e43394d6f8326612719'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 81
impact: liveness
action: Replace the reward signer with setRewardSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 4051610efe94939291906114db565b6020604051602081039080840390855afa15801561
  says: the recovery calls the ecrecover precompile with all remaining gas (GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661059b828686610e5d565b73ffffffffffffffffffffffffffffffffffffffff16146105e8576040517f8baa579f
  says: claim compares the recovered address with slot 2 (rewardSigner) and reverts 0x8baa579f when they differ
  for:
  - evidence-1
  - justification
  - what
- id: guards
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 5b5f8503610409576040517f1f2a200500000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b82421115610443576040517f82a49d9e
  says: claim refuses a zero amount and a passed deadline before checking the claimed flag
  for:
  - what
- id: pay
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 6106777f0000000000000000000000008eddd4edea39c5b5f77662453600f53a202ee47c3389610ce3565b
  says: claim transfers the immutable reward token to msg.sender
  for:
  - what
  - whose
- id: token
  call: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: rewardToken()(address)
  is: '0x8eddd4edea39c5b5f77662453600f53a202ee47c'
  says: the reward token is Arcade at 0x8eddd4...
  for:
  - what
- id: bal
  call: '0x8eddd4edea39c5b5f77662453600f53a202ee47c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  is: '190000000000000000000'
  says: the contract holds 190 Arcade (18 decimals)
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: no1271
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code does not call or expose isValidSignature
  for:
  - evidence-1
  - what
- id: signer
  call: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: rewardSigner()(address)
  is: '0x575c2bc0190638b7d7a75e43394d6f8326612719'
  says: the reward signer is 0x575c2b...
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: owner()(address)
  is: '0x575c2bc0190638b7d7a75e43394d6f8326612719'
  says: the owner is the same account as the reward signer
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: pending
  call: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: signer-eoa
  code: '0x575c2bc0190638b7d7a75e43394d6f8326612719'
  is: empty
  says: the signer and owner account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x575c2bc0190638b7d7a75e43394d6f8326612719'
  is: 8
  says: the signer and owner account has sent 8 transactions, so its key is live
  for:
  - notes
- id: setter
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 5b8073ffffffffffffffffffffffffffffffffffffffff1660025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff167f6e6597f2d2cd255234702aca258b70eb4edbb75333c1f53f3b29a09b3749fe3960405160405180910390a38060025f6101000a
  says: setRewardSigner emits RewardSignerUpdated and writes the new signer to slot 2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-gate
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 5b5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461093b576040517f82b42900
  says: setRewardSigner requires msg.sender to be the owner in slot 0
  for:
  - notes
- id: setter-sel
  selector: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: setRewardSigner(address)
  says: setRewardSigner is in the dispatcher
  for:
  - action
  - evidence-3
- id: sweep
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 5b5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146102bf576040517f82b42900
  says: 'recoverTokens requires msg.sender to be the owner, then transfers any token to any address (0x35b: call
    to the transfer helper 0xce3)'
  for:
  - evidence-3
  - whose
- id: sweep-call
  bytecode: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  has: 5b610366838383610ce356
  says: recoverTokens passes token, recipient and amount to the transfer helper
  for:
  - notes
- id: sweep-sel
  selector: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: recoverTokens(address,address,uint256)
  says: recoverTokens is in the dispatcher
  for:
  - evidence-3
  - whose
- id: no-withdraw
  selector: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: withdraw()
  absent: true
  says: there is no ETH withdraw function
  for:
  - notes
- id: no-pause
  selector: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  fn: paused()(bool)
  absent: true
  says: there is no pause flag
  for:
  - what
- id: claim-tx
  tx: '0x55a981503fc8c2783d7893047444802691102afad2f51bb1a93fc596ad777cdb'
  to: '0xa2827f20dcf600e3f7ae69802a565fe3aa01c831'
  ok: true
  says: a claim to this contract succeeded at block 26,192,659
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2827f20, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Arcade reward contract: claims pay only on an ECDSA signature from rewardSigner, with
    no ERC-1271 path. Candidate INFORMATIONAL PQ-17 from bytecode, live: no pause, holds 190 Arcade, last claim
    at block 26,192,659. The owner is the signer and can replace it with setRewardSigner and sweep with recoverTokens,
    so whose is operator. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ECDSA only against stored rewardSigner (cmp, no1271); owner=signer live EOA can setRewardSigner; path live: 190 Arcade held, 11 selectors, none pauses"
  claims: "105773da7faaba47d602cba73bfdc4396fd81e0d48c6736a16af94b025890fe7"
related: []
---

## What happens

It pays Arcade rewards to a caller holding a signature of one stored reward signer, checked by ECDSA only. Claims are live: it holds 190 Arcade and has no pause. If the signer's account takes real code, claims fail until the owner, the same account, sets a new signer.

## Evidence

- [claim](https://etherscan.io/address/0xa2827f20dcf600e3f7ae69802a565fe3aa01c831#code) recovers the signer by ECDSA and compares it with the stored reward signer; there is no ERC-1271 path.
- [A claim](https://etherscan.io/tx/0x55a981503fc8c2783d7893047444802691102afad2f51bb1a93fc596ad777cdb) succeeded on the reward signer's signature.
- [setRewardSigner](https://etherscan.io/address/0xa2827f20dcf600e3f7ae69802a565fe3aa01c831#code) lets the owner replace the signer; recoverTokens lets the owner send any token out directly.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. claim(uint256 amount, uint256 id, uint256 deadline, bytes sig) (0x6548b7ae, body at 0x3d0) reverts on a zero amount, on block.timestamp > deadline, and when claimed[msg.sender][id] is set (0x3d0-0x4d3). It hashes an EIP-712 struct of (typehash, msg.sender, amount, id, deadline) under domainSeparator(), recovers the signer with the ecrecover precompile, forwarding all gas (GAS then STATICCALL at 0xf0e), and requires it to equal slot 2, rewardSigner, else reverts 0x8baa579f (0x559-0x5e9). It then sets the claimed flag and transfers amount of the immutable rewardToken (Arcade, 0x8eddd4...) to msg.sender (0x64d-0x678). setRewardSigner(address) (0x8b6, 0x9a0-0xa5e) requires msg.sender == owner (slot 0) and a non-zero address, and writes slot 2. recoverTokens(token,to,amount) (0x23a-0x366) requires msg.sender == owner and transfers any token to any address. Ownership is two-step (transferOwnership, acceptOwnership). At the block the reward signer and the owner are the same EOA, 0x575c2bc0190638b7d7a75e43394d6f8326612719 (no code, nonce 8); pendingOwner is zero. If that account takes real code, every claim reverts with 0x8baa579f; the owner check is on msg.sender, so the owner can still call setRewardSigner and recoverTokens from its new code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the 0x1626ba7e selector nor its bytes are in the code.
- Ruled out: a fixed gas amount to the precompile: the call forwards GAS (0xf0e-0xf0f), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a signature another party relies on (rated): claims carry a deadline and the signer, as owner, can already take the tokens out with recoverTokens without migrating, so migrating adds nothing.
- Ruled out: other assets: Etherscan's token lists show only Arcade received (1,000 in, 81 claims out); no ERC-721 or ERC-1155. The code rejects ETH (callvalue check at entry, no payable function) and its ETH balance is zero.
- Ruled out: a pause or cap on claims: the code has 11 selectors and none pauses; the only limit is the contract's Arcade balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
