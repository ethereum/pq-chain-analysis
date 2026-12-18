---
id: contract-106d2d7b-rotate-signer-before-migrating
format: 2
title: Withdrawal signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  code: bytecode
  code_url: https://etherscan.io/address/0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe55d8af86d6e41ad7d1fcc3190127bfe497361a7'
value:
  usd: 60
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: only-relayer
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 5b60035f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffff
  says: the payout function starts by loading the relayer from slot 3 to compare with the caller
  for:
  - what
- id: only-relayer-msg
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 4f6e6c792072656c61796572
  says: the code holds the revert reason 'Only relayer'
  for:
  - what
- id: recover
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 5b5f6001888888886040515f815260200160405260
  says: the recovery calls precompile 1 with the hash, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: cmp-signer
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 0120905060025f9054906101000a900473ffffffffffffffffffffffffffffff
  says: after hashing the payout, the code loads the signer from slot 2 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig-msg
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert reason 'Invalid signature'
  for:
  - what
- id: set-signer
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: 5b61057f611358565b8060025f6101000a8154
  says: setSigner runs the owner check at 0x1358 and then writes slot 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-owner
  bytecode: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  has: ffffffff16146113dd576113a161161a565b6040517f118cdaa7
  says: the owner check reverts with OwnableUnauthorizedAccount when the caller is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-signer-sel
  selector: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - notes
- id: no-1271
  selector: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  fn: signer()(address)
  is: '0xc36f63EB20546Bcc9e82f75bF5A9C8E8DF84860a'
  says: the stored signer at the block
  for:
  - evidence-2
- id: signer-slot
  storage: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  slot: '0x2'
  is: '0x000000000000000000000000c36f63eb20546bcc9e82f75bf5a9c8e8df84860a'
  says: slot 2, which the payout compares with, holds the signer
  for:
  - what
- id: signer-code
  code: '0xc36f63eb20546bcc9e82f75bf5a9c8e8df84860a'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - evidence-2
- id: owner
  call: '0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4'
  fn: owner()(address)
  is: '0xE55d8af86D6e41AD7d1FcC3190127bFe497361A7'
  says: the owner, who can call setSigner, is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xe55d8af86d6e41ad7d1fcc3190127bfe497361a7'
  is: empty
  says: the owner is an account without code, so it can still send setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-106d2d7b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract, judged from bytecode (candidate): USDT and USDC payouts run only
    through its relayer on an ECDSA signature recovered to the stored signer, no ERC-1271; the owner (an account
    without code) replaces it with setSigner and can withdraw any token without a signature. A migration notice:
    INFORMATIONAL PQ-17 (was LOW), impact liveness. whose left empty (60 USDT and 0.3 USDC held). No corrections
    by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payout recovers via precompile 1 and compares slot 2 (signer, no code); owner-only setSigner writes slot 2, owner has no code, no 1271: all checks ok, no other card"
  claims: "d6395349058b8554f965cba2f0b63f6a15d5b699859973213951908cb8414f4d"
related: []
---

## What happens

This contract pays out USDT or USDC only when its relayer calls with a signature that recovers to the stored signer key. If the signer's account moves to real code, payouts stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0x106d2d7bb3c6e59829c8c5b3c6ae31b7f328b1e4#code): payouts recover the signer with ECDSA and require the stored signer, which the owner replaces with setSigner.
- The [signer](https://etherscan.io/address/0xc36f63eb20546bcc9e82f75bf5a9c8e8df84860a) and the [owner](https://etherscan.io/address/0xe55d8af86d6e41ad7d1fcc3190127bfe497361a7) are accounts without code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xdc8e3c24 (the payout) first requires the caller to be the relayer (slot 3, revert 'Only relayer'), checks the token name is USDT or USDC, a non-zero recipient, a non-zero amount and an unused nonce pair, marks the pair used, hashes the arguments, wraps the hash in the Ethereum signed-message prefix, recovers it with the precompile (OpenZeppelin ECDSA.recover; the call forwards all remaining gas) and requires the result to equal the signer in slot 2 (revert 'Invalid signature'). It then transfers USDT or USDC to the recipient. setSigner (0x6c19e783) writes slot 2 behind the Ownable check (revert OwnableUnauthorizedAccount); setRelayer writes slot 3 the same way. At the block the signer, the relayer and the owner are accounts without code. The relayer is checked as the caller, not by signature, so it keeps working with real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector, and the only code-size check sits in the token transfer helper.
- Ruled out: a fixed gas amount to the precompile: the recovery call passes all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: funds locked by a migrating signer: withdrawToken lets the owner move any token held here to itself without a signature.
- Ruled out: an unset or code-holding signer key: signer() is an account without code at the block, and slot 2 holds it.
- Ruled out: a proxy or an implementation used by others: the dossier lists no proxy, no copies and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
