---
id: contract-2a96da77-rotate-signer-before-migrating
format: 2
title: Game reward signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims fail once the signer account takes real code; an admin can set a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a96da7794a69afd0170a2e9006360f09f5997f0#code
  copies: 2
  family: b1d5f10547e0929810cafbeb45be99aa
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with changeSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 6000600187878787604051600081526020016040526040516128359493929190613533565b6020604051602081039080840390855afa15
  says: the signature is recovered by a staticcall to precompile 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 5b60006117c233888888610b26565b9050600460009054
  says: the claim path loads the signer from storage slot 4 after building the caller's message
  for:
  - evidence-1
  - justification
  - what
- id: cmpeq
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff16146118b257
  says: the recovered address must equal the stored signer, else the claim reverts
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 696e76616c6964207369676e6174757265
  says: the code carries the revert text invalid signature
  for:
  - evidence-1
- id: payout
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 5b611f448363a9059cbb
  says: rewards are paid with an ERC-20 transfer from the contract's balance
  for:
  - what
  - whose
- id: tickets
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: '3330600354600660'
  says: newRound moves TICKET_PRICE of the slot-6 token from the caller to this contract
  for:
  - what
  - whose
- id: token
  call: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  fn: erc20()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the game token is USDT
  for:
  - what
- id: paused
  call: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  fn: paused()(bool)
  is: false
  says: the game is not paused at the block
  for:
  - notes
- id: signer
  storage: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  slot: 4
  is: '0x0000000000000000000000003811cf22e6785eb313fad4cdc01cfe5ce387d653'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - what
- id: signer2022
  storage: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  slot: 4
  at: 15981703
  is: '0x0000000000000000000000003811cf22e6785eb313fad4cdc01cfe5ce387d653'
  says: the same key was the stored signer when the 2022 claim ran
  for:
  - evidence-2
- id: signereoa
  code: '0x3811cf22e6785eb313fad4cdc01cfe5ce387d653'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: claimtx
  tx: '0xf551311896279ed4f7aba8dadff532fcffd257c1177966641868bdb25781dfce'
  to: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-2
- id: rotate
  bytecode: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  has: 5b6000801b610a4a81611af7565b81600460006101000a8154
  says: changeSigner checks role 0 (DEFAULT_ADMIN_ROLE) and writes storage slot 4
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotatesel
  selector: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  fn: changeSigner(address)
  says: the code has changeSigner
  for:
  - evidence-3
- id: admin
  call: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3811cf22e6785eb313fad4cdc01cfe5ce387d653'
  is: true
  says: the signer account holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: no1271
  selector: '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - what
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a96da7794a69afd0170a2e9006360f09f5997f0'
  is: '1000000'
  says: the contract holds 1 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a96da77, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents a live game; it should state the dormancy: no call in 90 days, no signed
    claim since December 2022, 1 USDT held, though anyone can restart it with newRound (the card was edited after
    this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the game pays USDT rewards
    only on a claim signed by the key in slot 4 (no code, no ERC-1271 path); that key holds DEFAULT_ADMIN_ROLE and
    can replace itself with changeSigner. Correction from the refuter''s objection: the card no longer stresses
    that the game is unpaused, and states it holds 1 USDT (balance check added); the dossier shows no calls in 90
    days and no signed claim since 2022, which no check on the card covers.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claims need an ECDSA signature equal to the signer in slot 4, the signer holds the admin role that changeSigner requires, and the contract holds 1 USDT. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "90ddc65ab313dc989d8b11dc1ffb5ed4563392ab7f105402dbc10fea700a8d2d"
related: []
---

## What happens

This game takes USDT tickets from players and pays USDT rewards on a claim signed by one stored signer key. It holds 1 USDT. If that key's account moves to real code, its signatures stop counting and claims fail until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x2a96da7794a69afd0170a2e9006360f09f5997f0#code) recovers the claim signature with ECDSA and reverts with "invalid signature" unless it is the stored signer.
- [A claim](https://etherscan.io/tx/0xf551311896279ed4f7aba8dadff532fcffd257c1177966641868bdb25781dfce) succeeded in November 2022, when the same key was the stored signer.
- [changeSigner](https://etherscan.io/address/0x2a96da7794a69afd0170a2e9006360f09f5997f0#code) replaces the signer and is open to the admin role, which the signer account holds.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The claim function (selector 0xfe55892d: two numbers, a deadline and a signature) is whenNotPaused, requires a caller without code, checks the deadline and round limits, builds an eth_sign message hash and recovers it with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas, offset 0x2811). The recovered address is compared with the address in storage slot 4 (offset 0x17c5 to 0x1873); a mismatch reverts with "invalid signature". On success it bumps the caller's nonce and sends USDT (slot 6) by transfer to the DEV address (slot 5) and to the caller (offsets 0x19e4, 0x1a31). newRound pulls TICKET_PRICE (100 USDT) from the caller into the contract with transferFrom (offset 0xe6a). changeSigner (0xaad2b723) checks DEFAULT_ADMIN_ROLE (role 0, offset 0xa3d) and writes slot 4. At the block slot 4 holds 0x3811cf22e6785eb313fad4cdc01cfe5ce387d653, an account with no code that also holds DEFAULT_ADMIN_ROLE and PAUSER_ROLE. Role checks use msg.sender, so the admin can call changeSigner directly from its account without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL at offset 0x2845).
- Ruled out: the key being unset or already code: slot 4 holds an account with no code at the block.
- Ruled out: a direct path: the reward transfer is reached only after the signature comparison; the only other token movement is newRound's transferFrom into the contract.
- Ruled out: the claim and newRound also require a caller without code ("must user call"); this refuses callers with any code today, including EIP-7702 delegations, and is not an effect of EIP-8151.
- Ruled out: one other address runs the same code according to the study; it is not named in the dossier and is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
