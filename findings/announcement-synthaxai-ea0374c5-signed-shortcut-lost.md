---
id: announcement-synthaxai-ea0374c5-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  name: Announcement_SynthaxAI
  code: verified
  code_url: https://etherscan.io/address/0xea0374c549da2ecf6215fb44cdd9a9c67558129a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to approve by a direct call; permit will refuse them.
evidence_level: source
checks:
- id: permit-src
  source: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  file: contracts/Announcement_SynthaxAI.sol
  lines:
  - 2979
  - 2984
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it equals the named holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: zero-src
  source: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  file: contracts/Announcement_SynthaxAI.sol
  lines:
  - 526
  - 528
  has: if (signer == address(0)) {
  says: the library treats a zero recovery as an invalid signature
  for:
  - action
  - what
- id: zero-throw
  source: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  file: contracts/Announcement_SynthaxAI.sol
  lines:
  - 597
  - 598
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature
  for:
  - what
- id: approve-src
  source: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  file: contracts/Announcement_SynthaxAI.sol
  lines:
  - 265
  - 269
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: permit-ok
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  data: '0xd505accf0000000000000000000000006a458e471ce87c781a00da7a2482869754d8c5fc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001bd2654f686d718a720187598dac377206e5f64b184297219bc3640884ddc0f7740c9056264d704c8e0fba277d8fca0d028fdf7131b0d1aa0a12dbcdfe393cb4b3'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is live'
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  data: '0xd505accf00000000000000000000000026d7dfb6285f1291405593bac002c4e03dd683b5000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001bd2654f686d718a720187598dac377206e5f64b184297219bc3640884ddc0f7740c9056264d704c8e0fba277d8fca0d028fdf7131b0d1aa0a12dbcdfe393cb4b3'
  reverts_with: '0x4b800e46000000000000000000000000bdb9ec5bb6e460cb7c5f97d09d1273c30287be7c00000000000000000000000026d7dfb6285f1291405593bac002c4e03dd683b5'
  says: a signature that does not recover to the named holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no1271
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001bd2654f686d718a720187598dac377206e5f64b184297219bc3640884ddc0f7740c9056264d704c8e0fba277d8fca0d028fdf7131b0d1aa0a12dbcdfe393cb4b3'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000063d1986ba0df406ae4036389b1e43a5e90057816000000000000000000000000000000000000000000000000000000000000beef'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - action
  - evidence-1
  - what
- id: zero-rec
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  data: '0xd505accf0000000000000000000000006a458e471ce87c781a00da7a2482869754d8c5fc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff0000000000000000000000000000000000000000000000000000000000000000d2654f686d718a720187598dac377206e5f64b184297219bc3640884ddc0f7740c9056264d704c8e0fba277d8fca0d028fdf7131b0d1aa0a12dbcdfe393cb4b3'
  reverts_with: '0xf645eedf'
  says: a permit whose recovery returns zero (here v = 0) reverts with ECDSAInvalidSignature, the revert a holder
    with real code gets under EIP-8151
  for:
  - what
- id: no1271-sel
  bytecode: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: paused()
  absent: true
  says: the token has no pause
  for:
  - notes
- id: approve-direct
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: symbol
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: symbol()(string)
  is: SOONN
  says: the token's symbol is SOONN
  for:
  - what
- id: owner
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: owner()(address)
  is: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  says: the owner is 0x26d7dfb6285f1291405593bac002c4e03dd683b5
  for:
  - evidence-2
  - what
  - whose
- id: owner-eoa
  code: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 74
  says: the owner account has sent 74 transactions
  for:
  - notes
- id: supply
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 SOONN
  for:
  - evidence-2
  - what
  - whose
- id: bal-owner
  call: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: '1000000000000000000000000'
  says: the owner holds 1,000,000 SOONN, the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: mint-src
  source: '0xea0374c549da2ecf6215fb44cdd9a9c67558129a'
  file: contracts/Announcement_SynthaxAI.sol
  line: 3038
  has: _mint(initialOwner, TOTAL_SUPPLY);
  says: the constructor mints the whole supply to the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ea0374c5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SOONN token (contract named announcement-synthaxai): permit is ECDSA only (lines 2979-2984),
    and a zero recovery reverts ECDSAInvalidSignature; approve stays open; no ERC-1271. Live: no pause, and a fresh-key
    permit succeeds. The owner EOA (74 txs) holds all 1,000,000 SOONN (whose = operator). LOW -> INFORMATIONAL PQ-19,
    liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only permit, surviving direct approve, and owner-held supply; PQ-19 fits and no duplicate is listed."
  claims: "9944d55646ef174961bf7d015bdfa5f8a19777c9a96ce9604d7d95f9a5fceeb4"
related: []
---

## What happens

The SOONN token lets a holder approve a spender by calling approve, or by a permit signature checked with ECDSA only. A holder whose account takes real code loses permit; approve still works. Permit is live, and its owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xea0374c549da2ecf6215fb44cdd9a9c67558129a#code) recovers the signer with ECDSA and reverts unless it is the named holder; it never asks the holder's account.
- [The token](https://etherscan.io/address/0xea0374c549da2ecf6215fb44cdd9a9c67558129a#readContract) accepts a fresh permit, and its owner holds all 1,000,000 SOONN.

## Reviewer notes

### Mechanism

permit checks the deadline, builds the EIP-712 hash with the holder's next nonce, and recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all remaining gas. If the precompile returns zero, the library reverts with ECDSAInvalidSignature; if the recovered signer is not the holder named in the call, permit reverts with ERC2612InvalidSigner; otherwise it sets the allowance. Under EIP-8151 a holder whose account has real code recovers to zero, so its permit reverts with ECDSAInvalidSignature; an EIP-7702 delegation still recovers. The holder's account is never asked through ERC-1271: a holder whose code answers the ERC-1271 magic value is still refused. approve sets the same allowance for the caller by a direct call. The guards on permit at the block are only the deadline, the nonce and the signer: the token has no pause, and a permit signed by a fresh key is accepted, so the signed path is live. The constructor minted the whole supply of 1,000,000 SOONN to the owner, an account without code that has sent 74 transactions, and the owner still holds all of it, so the value at stake is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: an ERC-1271 path: a holder whose code answers every call with the ERC-1271 magic value is still refused, and the code holds no isValidSignature selector.
- Ruled out: a closed or dormant signed path: there is no pause and a freshly signed permit is accepted at the block.
- Ruled out: an unused implementation: this is a standalone token, not a proxy, with its supply minted and an owner set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
