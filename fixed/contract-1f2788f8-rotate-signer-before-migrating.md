---
id: contract-1f2788f8-rotate-signer-before-migrating
format: 2
title: Multisig owners must swap keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner's signature stops counting once its account takes real code; the owners can replace that
  key by approving it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 14465
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have each owner swap its key with setOwner and delOwner before its account takes real code, one owner at
  a time.
evidence_level: bytecode
checks:
- id: caller
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 335f9081526020819052604081205460ff161515600103611f1157
  says: the code loads the owner flag of msg.sender and adds one to the approval count when it is set
  for:
  - what
- id: ecdsa
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 5afa158015612189573d5f5f3e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614612210
  says: each entry is recovered with a STATICCALL given all gas, and the result must equal the signer the entry
    names
  for:
  - evidence-1
  - justification
  - what
- id: sigfail
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 7369676e657220636865636b206661696c
  says: the code holds the revert text 'signer check fail' that a mismatching entry reaches
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 600254610100900460ff16612245565b60025460ff165b60ff16905060018311801561225a5750808310155b6122c057
  says: the threshold is read from storage slot 2 and the approval count must exceed one and reach it
  for:
  - action
  - evidence-2
  - what
- id: no1271
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: setowner-write
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 5f90815260208190526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00166001179055
  says: setOwner sets the isOwner flag of an address
  for:
  - action
  - justification
- id: delowner-write
  bytecode: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  has: 5f90815260208190526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00169055
  says: delOwner clears the isOwner flag of an address
  for:
  - action
  - justification
- id: owners
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  fn: ownerTotal()(uint8)
  is: 4
  says: the wallet reports four owners
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  is: 8016000000000000000
  says: the wallet holds 8.016 ETH at the block
  for:
  - what
- id: balance-24m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  is: 8016000000000000000
  at: 24000000
  says: the same balance at block 24,000,000
  for:
  - what
- id: gated-send
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  data: '0x42d28a2200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000e5f4c8f743000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: signer need more
  says: the payout function sendEth (selector 0x42d28a22) called with no approvals by a non-owner reverts at the
    approval check
  for:
  - what
- id: gated-setowner
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  data: '0x850faf8400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000e5f4c8f743000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: signer need more
  says: setOwner (selector 0x850faf84) called with no approvals by a non-owner reverts at the approval check
  for:
  - action
  - justification
  - what
- id: gated-delowner
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  data: '0x7da26f5200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000e5f4c8f743000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: signer need more
  says: delOwner (selector 0x7da26f52) called with no approvals by a non-owner reverts at the approval check
  for:
  - action
  - justification
  - what
- id: tx-dec
  tx: '0x3005547f064011d7e935582541a5fc04a5df7eae71e14ba67f1ad7313795fd4b'
  to: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  ok: true
  says: a December 2025 call to the wallet succeeded, sent by owner 0x82b8 with one signature entry naming 0xc670
  for:
  - evidence-3
- id: is-owner82
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  fn: isOwner(address)(bool)
  args:
  - '0x82b8320626daE4F3B7c8B19e25887Cc4ED05650C'
  is: true
  at: 23980848
  says: the sender of that call was an owner the block before it
  for:
  - evidence-3
- id: is-ownerc670
  call: '0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888'
  fn: isOwner(address)(bool)
  args:
  - '0xc670aabbcb0758d6419490ed92e54961dfe2e320'
  is: true
  at: 23980848
  says: the signer named in that call was an owner the block before it
  for:
  - evidence-3
- id: nocode82
  code: '0x82b8320626dae4f3b7c8b19e25887cc4ed05650c'
  is: empty
  says: owner 0x82b8 has no code at the block
  for:
  - notes
- id: nocodec670
  code: '0xc670aabbcb0758d6419490ed92e54961dfe2e320'
  is: empty
  says: owner 0xc670 has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f2788f8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unnamed multisig (unverified, bytecode): payouts and owner changes need more than one owner (ECDSA
    signatures, plus the caller if an owner); an owner''s direct call is one approval, and a lone caller reverts
    with ''signer need more'', so no single holder does the act by a direct call: PQ-17, not the PQ-19 the first
    author filed. The first refuter objected, the row was redone, and the second refuter agreed. The card gives
    no quorum number (no check reads it) and states the dormancy with the balance unchanged since block 24,000,000.
    Candidate INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ok: ecrecover must equal named owner, no 1271, owner set/del flags; gated calls revert; Dec 2025 tx and owners confirmed"
  claims: "da003d0bcb61e81bf323e98482aa249e5a07dea83b51e2946446cc7cdc04fc57"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends the transaction (checked as the caller) and first calls each other signing owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This unnamed four-owner multisig holds 8.016 ETH, unchanged since block 24,000,000. Payouts and owner changes need more than one owner: ECDSA signatures, plus the caller if an owner. An owner whose account takes real code cannot sign; too many block approvals. An EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888#code) recovers each owner's signature with ECDSA and reverts if it does not match that owner.
- [The code](https://etherscan.io/address/0x1f2788f8fdf2ba0014cfd49264846a6a1e8b5888#code) needs more than one approval and has no ERC-1271 path for an owner with real code.
- [A call by an owner](https://etherscan.io/tx/0x3005547f064011d7e935582541a5fc04a5df7eae71e14ba67f1ad7313795fd4b) went through in December 2025 with a second owner's signature.

## Reviewer notes

### Mechanism

Unverified, 11,112 bytes, no proxy, no admin. Eleven functions take (sigs[], deadline, nonce, args) and hash their own name label (sendEth, sendEth2, sendGas, sendErc, setOwner, delOwner, setNum, setGasmax, setGastime, setDex, setUnlock) with the args, chainid, msg.sender and address(this). The approval check (bytes 0x1ee8-0x22c0) starts a count at 1 when isOwner[msg.sender] is set, then walks the sorted signature entries (r, s, v, signer): an entry of a non-owner or of the caller is skipped; an entry of another owner is ecrecovered with all gas and must equal the named signer, else the call reverts 'signer check fail'; each match adds one. It then requires count > 1 and count >= a threshold read from byte 0 or byte 1 of storage slot 2 (the third byte of that slot is the owner total the wallet reports as 4). setOwner and delOwner (bytes 0x1248 and 0x1471) set or clear isOwner. There is no ERC-1271 path (no 1626ba7e or 20c13b0b). At the block, sendEth, setOwner and delOwner called with no approvals revert 'signer need more'. The wallet is idle: its balance is the same at block 24,000,000 and at the pinned block; its last known call is in December 2025 (an owner's sendGas call with one other owner's signature).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (an owner's direct call): a call by an owner counts as one approval and the check still needs more than one, so one owner calling does not do the act alone and owners on real code can lock the wallet; a wallet's owner set is PQ-17 (quorum, caller).
- Ruled out: ERC-1271: no isValidSignature selector (final or legacy) in the code, so an owner with real code is never asked (no1271, no1271legacy).
- Ruled out: Fixed gas (PQ-14): the ecrecover STATICCALL is given GAS, not a constant (ecdsa).
- Ruled out: Unused implementation or proxy: no proxy and no delegation; the address holds the 8.016 ETH itself (balance).
- Ruled out: Key state: two owners seen in the December 2025 call are owners and plain accounts at the block (is-owner82, is-ownerc670, nocode82, nocodec670); the other two owners are unknown, as the code has no owner list.
- Ruled out: Approval bypass: sendEth, setOwner and delOwner revert for a non-owner without approvals (gated-send, gated-setowner, gated-delowner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: no open question remains (casparschwa's 2026-12-18 review confirmed it
  too); bumped status to confirmed. Holds.
