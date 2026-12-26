---
id: eip7702executor-94a76123-7702-own-key-only
format: 2
title: EIP-7702 executor account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  move funds first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94a76123fed7b2351a36c27e2a4016c24b75c09f'
  name: EIP7702Executor
  code: verified
  code_url: https://etherscan.io/address/0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0x94a76123fed7b2351a36c27e2a4016c24b75c09f'
  is: delegation
  target: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  says: the account's code is an EIP-7702 delegation to the verified EIP7702Executor
  for:
  - action
  - justification
  - what
- id: nonce
  nonce: '0x94a76123fed7b2351a36c27e2a4016c24b75c09f'
  is: 1
  says: 'the account has a transaction count of 1: an EOA that delegated once'
  for:
  - notes
- id: name
  source: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  file: EIP7702Executor.sol
  line: 13
  has: contract EIP7702Executor is EIP712, ReentrancyGuardTransient {
  says: the verified logic is EIP7702Executor
  for:
  - name
- id: recover
  source: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  file: EIP7702Executor.sol
  line: 73
  has: if (ECDSA.recover(digest, signature) != address(this)) revert InvalidSigner();
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  file: EIP7702Executor.sol
  lines:
  - 59
  - 64
  has: function execute(Execution calldata execution, address sponsor, bytes calldata signature)
  says: execute takes the signature and runs only in a delegated account
  for:
  - evidence-1
- id: send
  source: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  file: EIP7702Executor.sol
  lines:
  - 79
  - 83
  has: Address.sendValue(payable(transfer_.recipient), transfer_.amount);
  says: after the check, execute sends the listed ETH or token transfers
  for:
  - what
- id: no1271
  selector: '0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the executor has no ERC-1271 function
  for:
  - what
- id: txlog
  logs: '0x94a76123fed7b2351a36c27e2a4016c24b75c09f'
  topic: '0x54acb8b8ded824ca076b122df640c71ae0e3a132523df3810650afd34c3e6582'
  from: 26032133
  to: 26032133
  count: 1
  says: 'the account emitted ExecutionCompleted in that block: its execute ran once, with the transfer in the transaction'
  for:
  - evidence-2
- id: tx
  tx: '0xc70af5b0dfe40722ebf1ea08c3cb4ec67e5ebdd7e7e14092ff82a9fc94f0e7d6'
  to: '0x93e544c64324ea7652b5a8c72219479aa567eb40'
  ok: true
  says: the transaction, a type-4 one carrying the account's delegation, succeeded
  for:
  - evidence-2
- id: usdt
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000094a76123fed7b2351a36c27e2a4016c24b75c09f'
  from: 26032133
  to: 26032133
  has: 00000000000000000000000000000000000000000000000000000000000186a0
  says: USDT moved 100,000 raw units (0.1 USDT) out of the account in that block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-94a76123, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 executor account''s funds lock if it takes this logic as real code. The account runs an
    EIP-7702 executor that sends its ETH and tokens when a signature recovers to the account itself. It has no other
    key and no ERC-1271 path. As a delegation it keeps working; as real code, no signature would count. Keep the
    EIP-7702 delegation, or move the account''s funds out, before giving this account real code. INFORMATIONAL PQ-20
    (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows
    whose money it is).'
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "09f3f5f08dfed0d3a0abbc3bc5c2fe8e7d888fbd475daf35331bc0bfde6846c2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "68202d740d7acd599823e9ff8eeb13b6f709c25db10db700a57b66d244ad75cb"
related: []
---

## What happens

The account runs an EIP-7702 executor that sends its ETH and tokens when a signature recovers to the account itself. It has no other key and no ERC-1271 path. As a delegation it keeps working; as real code, no signature would count.

## Evidence

- [execute](https://etherscan.io/address/0xd4a652a21a8a1eb0931628c4a2a1d36fb641a05c#code) reverts unless the signature recovers to address(this), the account itself.
- [This transaction](https://etherscan.io/tx/0xc70af5b0dfe40722ebf1ea08c3cb4ec67e5ebdd7e7e14092ff82a9fc94f0e7d6) set the delegation and sent 0.1 USDT from the account through its execute.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to EIP7702Executor (immutable, no admin). execute (lines 59-88) recovers the signature over the typed Execution digest and reverts InvalidSigner unless the result equals address(this), then sends the listed ETH or token transfers. Nothing else can authorise them: no stored key, no owner, no ERC-1271 (selector 0x1626ba7e absent). EIP-8151 exempts delegation indicators, so the path keeps working. If the account ran this code as real code, ecrecover would return nothing for the account and execute would always revert.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: the code has no isValidSignature (selector absent), so a signer with real code is never asked.
- Ruled out: unused-implementation: the address is an account, not the implementation; it has delegated since block 26032133 and its executor nonce is 1 (one signed transfer).
- Ruled out: direct-path: execute is the only function that moves funds; no owner or direct call does the same (lines 59-117).
- Ruled out: A second address runs the same executor code; its state was not read here.
- Ruled out: Nothing fails with nobody migrating: no fixed gas amount, and no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
