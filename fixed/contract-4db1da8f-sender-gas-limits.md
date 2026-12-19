---
id: contract-4db1da8f-sender-gas-limits
format: 2
title: Signed token claims sent with no gas margin fail under the new signature price
status: candidate
severity: LOW
justification: A real claim runs out of gas at its sender's own limit; a higher gas limit is a simple fix for the
  sender.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  code: decompiled
  code_url: code/0x254aac1b4bc373774072b38814c2c2037a1cf8027ffb49b426ccc790ab128ae7.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Re-estimate claim gas limits under EIP-8151 instead of sending with under 1,000 gas to spare.
evidence_level: executed
checks:
- id: claimtx
  tx: '0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2'
  to: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  ok: true
  says: a real signed claim sent straight to this contract succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: today
  replay: '0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2'
  run: today
  ok: true
  says: the claim succeeds as sent under today's rules
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  replay: '0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2'
  run: eip8151
  ok: false
  says: the same claim, same gas limit, fails under EIP-8151 alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selclaim
  says: the code dispatches selector 0x24f3d506, the claim function that transaction called
  bytecode: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  has: 6324f3d506
  for:
  - what
- id: ecdsa
  bytecode: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  says: 'the OpenZeppelin ECDSA error text ''ECDSA: invalid signature'' is in the code'
  has: 45434453413a20696e76616c6964207369676e6174757265
  for:
  - what
- id: role
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf'
  - '0x577241cbba960ee48eef60ac0a86d77e41dc20a1'
  is: true
  says: the signer recovered in the claims holds the role the claim requires
  for:
  - what
- id: unpaused
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: signercode
  code: '0x577241cbba960ee48eef60ac0a86d77e41dc20a1'
  is: empty
  says: the signer has no code, so the replay failure is from gas, not from a signer with code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4db1da8f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified claim contract whose signed claim recovers the claim signer''s signature with all remaining
    gas; a real claim sent straight here (limit 64,899, used 64,062) runs out of gas under EIP-8151 on its sender''s
    limit: PQ-18, LOW. Candidate: no more-gas replay, and that a higher limit fixes it rests on decompiled code
    (open question). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x8aee used 64,062 of 64,899 and the dossier's replay runs out of gas under EIP-8151 at that limit; role and paused() read at the block"
  claims: "7c6ba14a29f4b7fa94001fe7158a0a1392b50a6eeb03c70e98f892e7507912bf"
related: []
---

## What happens

This contract pays out tokens to a caller who presents a signature from an approved signer, and the signer is checked with ECDSA. A real claim sent with 837 gas to spare runs out of gas once each signature check costs more.

## Evidence

- [A claim](https://etherscan.io/tx/0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2) used 64,062 of its 64,899 gas limit; replayed with the new price it runs out of gas.

## Reviewer notes

### Mechanism

Selector 0x24f3d506 (token, amount, signature) is reached directly by the claimant. From the decompiled code it checks the 65-byte signature with OpenZeppelin-style ECDSA (the 'ECDSA: invalid signature' strings are in the bytecode), requires the recovered address to hold role 0x408a3615... (hasRole is true for the recovered signer 0x5772...dc20a1 at the block), requires the contract not paused (paused() is false), transfers the token to msg.sender, emits CompleteErc20Transfer and increments the sender's nonce (Header event). Transaction 0x8aee...64a2 (block 26422898) claimed 1 ZERC with gas limit 64,899 and used 64,062. The study's replay succeeds as sent today and fails with OutOfGasError under EIP-8151 alone, with the signer unchanged (it has no code). The recovery is a STATICCALL whose gas the scanner found no constant for; the sender's limit, not a fixed amount in the code, is what runs out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the scanner records no constant gas for the recovery (ec_gas_const empty), and the replay used the whole sender limit.
- Ruled out: replay 0x3a024923...5b19 (block 26437002) is not cited: it is sent to another contract (0xdb9b1e94...7db3), and it runs out of gas under EIP-8151 with about 40,000 gas spare today, which this contract's own extra recovery cost does not explain.
- Ruled out: a paused or closed path: paused() is false and the recovered signer still holds the role the claim checks, at block 26438999.
- Ruled out: the signer's migration notice is a separate row (rotate-signer-before-migrating) handled by another author; it is not folded in here.

### Questions

- No eip8151_more_gas replay of claim 0x8aee...64a2 is in the record: that a higher gas limit makes it succeed rests on the code forwarding all gas to the recovery, read only from decompiled code. A replay with more gas would settle it and give the extra gas used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
