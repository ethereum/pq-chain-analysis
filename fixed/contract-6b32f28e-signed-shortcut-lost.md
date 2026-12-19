---
id: contract-6b32f28e-signed-shortcut-lost
format: 2
title: Multisig owners with real code lose signatures but still approve by calling
status: candidate
severity: INFORMATIONAL
justification: Only an owner's signature stops after it migrates; its own call still counts as its approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b32f28e2e51335b5df4cddbc996a902a504ae4e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1868
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Owners that move to real code should approve by sending the call themselves, or be replaced with setOwner
  and delOwner first.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 6020604051602081039080840390855afa
  says: the check routine calls the ecrecover precompile for each signature
  for:
  - what
- id: owner-match
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 60ff1615156001148015611fb3575073ffffffffffffffffffffffffffffffffffffffff82163314155b
  says: a recovered address counts only if the owner mapping marks it and it is not the caller
  for:
  - justification
  - what
- id: caller-count
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 3360009081526020819052604081205460ff161515600103611df1
  says: a caller that is an owner counts once without a signature
  for:
  - action
  - justification
  - what
- id: need-more
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 7369676e6572206e656564206d6f7265
  says: the routine reverts 'signer need more' below the threshold
  for:
  - what
- id: set-owner
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 7365744f776e6572455448455236
  says: a signed setOwner function adds an owner
  for:
  - action
- id: del-owner
  bytecode: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  has: 64656c4f776e6572455448455236
  says: a signed delOwner function removes an owner
  for:
  - action
- id: thresholds
  storage: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000040302'
  says: thresholds are 2 for transfers and 3 for settings, with 4 owners
  for:
  - justification
  - what
- id: own-975b
  call: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  fn: isOwner(address)(bool)
  args:
  - '0x975b4d66ff81e02e87d0377612c6c9028ffa6ddf'
  is: 'true'
  says: the signer of the cited transfer is an owner
  for:
  - evidence-1
- id: own-9abb
  call: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  fn: isOwner(address)(bool)
  args:
  - '0x9abbeee9185a459ec23674f338c75379bb0df0fa'
  is: 'true'
  says: the sender of the cited transfer is an owner
  for:
  - evidence-1
- id: tx-send
  tx: '0x4cfc92ecdcd515ee0108f6eae00b6a2f2f9822cffb718d16fb2b50e0fe9f5f3b'
  to: '0x6b32f28e2e51335b5df4cddbc996a902a504ae4e'
  ok: true
  says: a send by one owner with one other owner's signature succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b32f28e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: an owner''s own call counts as its approval for the same transfer, so the key holder
    keeps a direct call: PQ-19, not PQ-17; title/action: the owner need not be replaced before migrating; it can
    approve by sending the call itself (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 4-owner wallet: transfers need 2 owners and settings 3; each owner counts by an ECDSA
    signature (ecrecover) or once by sending the call itself; no ERC-1271; owners can be replaced with the signed
    setOwner and delOwner. Moved rotate-signer-before-migrating LOW -> signed-shortcut-lost INFORMATIONAL PQ-19:
    an owner with real code loses only its signature and keeps its own call as an approval for the same transfer,
    like a Safe owner''s approveHash. Two of four owners known (no code). Candidate on bytecode evidence. Reader
    corrections from the refuter: pattern PQ-19, and the title, justification, what-2 and action no longer say an
    owner must be replaced first.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover owner signatures plus the caller counted once if owner (caller-count); thresholds 2/3 of 4 at slot 2; cited tx 1 sender + 1 signature succeeded"
  claims: "a3a9b2277b03aebe71945e06f1c8ac474cd8d2b554c2306211dbc083843ca678"
related: []
---

## What happens

This 4-owner wallet moves its ETH and tokens only when enough owners sign with ECDSA: 2 for transfers, 3 for settings. An owner whose account takes real code stops counting by signature but still counts once by sending the call itself; an EIP-7702 delegation keeps working.

## Evidence

- [A transfer](https://etherscan.io/tx/0x4cfc92ecdcd515ee0108f6eae00b6a2f2f9822cffb718d16fb2b50e0fe9f5f3b) sent by one owner with one ECDSA signature of a second owner succeeded.

## Reviewer notes

### Mechanism

Every signed function (selectors 0x3182b416 and 0xbc5815f6 send ETH, 0xb4f99266 sends tokens, 0x61461954 swaps, others change settings) builds a hash with a deadline, a one-time nonce, chainid, caller and this address, then calls the check routine at 0x1dc7. It counts the caller once if it is an owner (mapping at slot 0), recovers each (r,s,v) with the ecrecover precompile, requires the recovered addresses in ascending order, and counts each one that is an owner and not the caller. It requires the count to reach slot 2 byte 0 (2, transfers) or byte 1 (3, settings) and be above 1. Slot 2 byte 2 is the owner count, 4. setOwner (0x5fef098e) and delOwner (0x18e9ac93) add and remove owners under the settings threshold. Pattern (reader): PQ-19, not PQ-17: an owner that sends the call itself counts as one approval for the same transfer, the key holder's own direct path (like a Safe owner's approveHash).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the runtime has no isValidSignature selector and calls no owner.
- Ruled out: address constants: the runtime has no PUSH20 or PUSH32 address; every PUSH20 is the 0xff..ff mask, the PUSH32 values are masks, selectors and revert strings.
- Ruled out: verified source: Etherscan still lists the code as unverified on 2026-12-10.
- Ruled out: a path with no signature: every function that moves funds or changes settings goes through the check routine; the receive function only accepts ETH from owners.

### Questions

- Which are the other two owners? Only 0x9abbeee9185a459ec23674f338c75379bb0df0fa and 0x975b4d66ff81e02e87d0377612c6c9028ffa6ddf are shown; the rest needs the owner-change history.
- Whose funds are these (one person's wallet or a group's)? No check shows who the owners are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
