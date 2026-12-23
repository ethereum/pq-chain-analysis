---
id: contract-4945c0c2-rotate-signer-before-migrating
format: 2
title: This owner must hand over ownership before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can first hand ownership to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  code: bytecode
  code_url: https://etherscan.io/address/0x4945c0c2322ccb064cb0a054729490db3de55089#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
value:
  usd: 1998
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that stays a plain account before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  has: 5b600080546001600160a01b031661035c8484610908565b6001600160a01b031614939250505056
  says: verify loads the address in slot 0, recovers the signer and returns whether they are equal
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  has: 70494e56414c49445f5349474e4154555245
  says: the signed call reverts INVALID_SIGNATURE when verify is false
  for:
  - what
- id: pull
  selector: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  fn: transferFrom(address,address,uint256)
  says: the code calls transferFrom on a token
  for:
  - what
- id: reach
  call: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  data: '0x53dfbe710000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: at the block a call with a junk signature passes the pause and deadline guards and reaches the recovery
  for:
  - what
- id: owner
  call: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  fn: owner()(address)
  is: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-slot
  storage: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  slot: '0x0'
  is: '0x0000000000000000000000007379f91cf341a60cf8adbd320aee8f537efda463'
  says: slot 0 holds the owner and the pause flag is clear
  for:
  - evidence-1
- id: owner-eoa
  code: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: empty
  says: the owner is a plain account today
  for:
  - justification
- id: owner-live
  nonce: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: 10
  says: the owner has sent transactions
  for:
  - notes
- id: rotate
  selector: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - justification
- id: rotate-guard
  call: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the owner
  for:
  - action
  - justification
- id: paused
  call: '0x4945c0c2322ccb064cb0a054729490db3de55089'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4945c0c2322ccb064cb0a054729490db3de55089'
  is: '2000000000'
  says: it holds 2,000 USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4945c0c2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: the signed call 0x53dfbe71 takes the caller''s token payment only when the
    recovered signer equals the owner in slot 0 (no ERC-1271 or code-size fallback); the owner (a live plain account)
    can hand ownership to a new key. Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice): none of the owner''s
    direct calls (0xac523a04, rescueCoin, setPaused, the Ownable setters) takes a payment from a caller, so the
    key holder has no direct path for the same act. Holds about 2,000 USDT; whose is not established (question).
    Candidate on bytecode evidence. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed call needs recovered == slot 0 owner (cmp, invsig bytecode ok), junk sig reaches recovery at the block; owner EOA can transferOwnership"
  claims: "46953af15b6e9aa8e0c1b87d36757d6b5c2924006260e46f99937c354674c02c"
related: []
---

## What happens

A signed call takes a token payment from the caller only with a signature that recovers to the stored owner. If the owner's account takes real code, every such signature fails; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4945c0c2322ccb064cb0a054729490db3de55089#code) recovers the signer with ECDSA and compares it with the owner in slot 0.

## Reviewer notes

### Mechanism

Unverified code (3,731 bytes), read by disassembly. Selector 0x53dfbe71 (six arguments, the last a signature) requires paused() false and a deadline at or after the block time (MINT_EXPIRED), hashes the caller with five arguments (packed, as selector 0x61ab7ed7 does), wraps it as an Ethereum signed message, and runs the routine of verify(bytes32,bytes) (0x258ae582): ECDSA recovery at precompile 1 with all gas (0x0abc-0x0aff), then recovered == address in slot 0 (owner(), 0x0345-0x035c); a mismatch reverts INVALID_SIGNATURE. It then marks an id in mapping slot 1 (ALREADY_BEGAN), calls token.transferFrom(caller, ...) when the amount is non-zero and emits an event. The owner is replaced by transferOwnership (0xf2fde38b, onlyOwner at 0x08ae, write at 0x0983) or cleared by renounceOwnership. At the block the owner is a plain account with nonce 10, the contract is not paused, and a call with a junk signature reaches the recovery and reverts 'ECDSA: invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (0x0aff).
- Ruled out: an ERC-1271 path: the only PUSH4 selectors are 0d75c781, 16c38b3c, 23b872dd, 258ae582, 3fd167d6, 4e487b71, 53dfbe71, 5c975abb, 61ab7ed7, 6f6f7073 (the 'oops' revert text), 715018a6, 8da5cb5b, a9059cbb, ac523a04, d18c8917, f2fde38b; 1626ba7e and 20c13b0b are absent.
- Ruled out: a direct path for the same act: the signed call pays from the caller with the owner's approval; the owner-only ac523a04 and rescueCoin (0x0d75c781) move tokens out of the contract, a different act, so this is a stored key, not a lost shortcut.
- Ruled out: address constants: the code has no PUSH20; its PUSH32 constants are three event topics (OwnershipTransferred 8be0079c..., 025323e3..., 7900551a...), the signed-message prefix, the secp256k1 half order and revert strings. The only key the signature path compares against is the owner in slot 0.
- Ruled out: not in use: it is not paused, its owner is a live plain account, and it holds 2,000 USDT; the dossier shows no call in the last 90 days, so it may be dormant, which a live owner can end.

### Questions

- Whose are the 2,000 USDT it holds? Only the owner can call the two token exits (ac523a04, rescueCoin), but both read a boolean return value from transfer, and an owner call of either for USDT reverts with no data at the block, so the USDT may not leave through them. The logs of event 025323e3... would show who paid in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
