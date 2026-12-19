---
id: contract-822d84b7-wallets-fixed-signers
format: 2
title: Three-owner multisig locks its funds once any one owner migrates
status: candidate
severity: INFORMATIONAL
justification: Every payout needs all three fixed owners' ECDSA signatures; once any one owner has real code, no
  payout passes.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  code: decompiled
  code_url: code/0x63b551a6b30b71bfbae79d1ba09df5368ebd84cfefabe976d4d5bdd9caf78820.sol
  copies: 23
  family: 94bd484f5fe4cd94dc14a3ce66c8af3d
  upgradeable: 'no'
value:
  usd: 1303
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have all three owners sign a transfer of the funds to a wallet with replaceable owners before any one moves
  to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  has: 60806040526004361061006c5763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e8811461006e5780636b5cf27114610095578063aa5df9e2146100fe578063affed0e014610132578063f12d394f14610147575b005b34
  says: the dispatcher lists five functions (nonce, a hashing helper, ownersArr, threshold, execute); none sets
    owners or threshold
  for:
  - action
  - justification
  - what
- id: execsel
  selector: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes)
  says: execute is the only payable function, and takes no caller-identifying argument
  for:
  - notes
- id: ecrec
  bytecode: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  has: 90865af1158015610773573d
  says: each signature is recovered by a CALL to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  has: 5050604051601f190151925050600160a060020a03808516908316116108085760
  says: each recovered address must exceed the previous one, reverting 'strictly ordered signatures required' otherwise
  for:
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  has: 600160a060020a03821660009081526002602052604090205460ff16151561087a57
  says: each recovered address must be flagged in the isOwner mapping (slot 2), reverting 'only owners can sign'
    otherwise
  for:
  - justification
  - what
- id: thr
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed, and the wallet has exactly three owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: nonce()(uint256)
  is: 11
  says: 11 signed executes have run
  for:
  - evidence-2
- id: payout
  tx: '0xe2ea2243828da99e83c19da426158bb1cbd582dfe415ed5b5544295a0f2a1fb5'
  to: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  ok: true
  says: a 3-of-3 signed execute moved BNB out of the wallet
  for:
  - evidence-2
- id: bnbbal
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  is: '2202000000000000000'
  says: the wallet holds 2.202 BNB
  for:
  - what
- id: no1271a
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  data: '0x1626ba7e'
  is: 0x
  says: the ERC-1271 selector returns no data
  for:
  - what
- id: no1271b
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  data: '0x20c13b0b'
  is: 0x
  says: the legacy ERC-1271 selector returns no data
  for:
  - what
- id: o0
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x17399e4759f089a23a89b90f4792656e9141357e'
  says: owner 0 at the block
  for:
  - action
  - evidence-2
- id: o1
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x5d5ed85f13976366eca6375dcb07a4a4ae44aa00'
  says: owner 1 at the block
  for:
  - action
  - evidence-2
- id: o2
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xc2eaba45587708712500f2e9e34867ed6c895f9b'
  says: owner 2 at the block
  for:
  - action
  - evidence-2
- id: o3
  call: '0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x17399e4759f089a23a89b90f4792656e9141357e'
  is: empty
  says: owner 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0x5d5ed85f13976366eca6375dcb07a4a4ae44aa00'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: c2
  code: '0xc2eaba45587708712500f2e9e34867ed6c895f9b'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-822d84b7, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, title, justification, action: threshold 3 of exactly 3 owners, so the wallet locks once
    ANY one owner moves to real code, not all three; the transfer must be signed before the first owner migrates
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig (2.2 BNB): execute needs three owners'' ECDSA signatures in increasing
    order and never reads msg.sender; threshold 3 of exactly three owners (ownersArr(3) reverts), no setter, no
    ERC-1271. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter showed it locks once ANY one owner takes real code,
    not all three; the reader corrected the title, justification, what and action, and the card passed again.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three owners lose; anyone, an owner included, sends execute (code/0x63b551a6b30b71bfbae79d1ba09df5368ebd84cfefabe976d4d5bdd9caf78820.sol:49, check execsel: no caller check) after calling the three owners' wallets, which vouch for the signatures recovered with all gas and checked as ordered owners (lines 61-66, checks ecrec, order, owner); the payout goes to the signed destination (line 56)."
related: []
---

## What happens

This wallet pays out only when three fixed owners sign with ECDSA in increasing order; nothing checks who calls it. An owner with real code can no longer sign; a delegation still works. Once any one owner migrates, the 2.2 BNB held locks.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21) recovers each signature with ecrecover, requires owners in strictly increasing order, three in all.
- [A 3-of-3 signed payout](https://etherscan.io/tx/0xe2ea2243828da99e83c19da426158bb1cbd582dfe415ed5b5544295a0f2a1fb5) moved its BNB out; all three owners hold no code.

## Reviewer notes

### Mechanism

Unverified code (SimpleMultiSig layout: nonce slot 0, threshold slot 1, isOwner mapping slot 2, ownersArr slot 3; read from the disassembly, the decompiler's reading used as a lead). The dispatcher has five functions: nonce(), a hashing helper, ownersArr(uint256), threshold(), and execute(uint8[],bytes32[],bytes32[],address,uint256,bytes) - the only payable one. execute hashes the call with the nonce, then for each signature calls precompile 1 with all remaining gas, requires each recovered address to exceed the previous one (strict ordering, so the same owner cannot sign twice) and to be flagged in the isOwner mapping, and reverts 'strictly ordered signatures required' or 'only owners can sign' otherwise; it never reads or compares msg.sender. It then increments the nonce and transfers out. Once three owner accounts have real code, none of their signatures recovers and execute cannot reach a valid set of three, for anyone who calls it. No dispatcher selector sets an owner or the threshold, and the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: PQ-19 (a fixed signer that can still approve by calling directly): execute never reads msg.sender (confirmed reading the full function body; the dispatcher's five selectors have no caller-identity check), so an owner whose account takes real code has no direct-call escape; this stays PQ-17.
- Ruled out: an ERC-1271 path for an owner with code: calling either ERC-1271 selector returns no data (the contract's own fallback, not an echo as some other wallets in this family show), and neither selector's bytes appear in the runtime code.
- Ruled out: a way to replace owners or upgrade: the dispatcher's five selectors include no setter for ownersArr or threshold; no proxy slots.
- Ruled out: breaks by itself: the recovery forwards all remaining gas, no fixed amount; the dossier lists no replays for this code.
- Ruled out: owners already with code: all three owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
