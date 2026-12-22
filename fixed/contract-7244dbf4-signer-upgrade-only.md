---
id: contract-7244dbf4-signer-upgrade-only
format: 2
title: Connext multisig locks once either owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its own account to real code; both owners can sign the funds out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  project: connext
  code: bytecode
  code_url: https://etherscan.io/address/0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f#code
  copies: 19
  family: 001223f7dc4e14cb79a27516ba117da9
value:
  usd: 1482
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign a transfer of the 0.76 ETH and
  110.59 USDT out of this wallet.
evidence_level: bytecode
checks:
- id: proxy
  code: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  is: contract
  bytes: 120
  says: the address runs a 120-byte proxy
  for:
  - notes
- id: impl
  storage: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  slot: '0x0'
  is: '0x00000000000000000000000053d3676ce54e00f3760fef931afb1ad8ef61781a'
  says: slot 0 holds the implementation 0x53d3…781a
  for:
  - notes
- id: dispatch
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 60806040526004361061004e5760003560e01c8063300c661f1461005a57806358cb5e5a146100975780637eeee88e146100c0578063a0e67e2b146100fd578063bd5b853b1461012857610055565b
  says: 'the dispatcher lists exactly five selectors: getTransactionHash, execTransaction, totalAmountWithdrawn,
    getOwners, setup'
  for:
  - evidence-1
  - what
- id: indra
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 496e647261205369676e6564204d6573736167653a
  says: the implementation signs with the prefix 'Indra Signed Message:', Connext's channel-signing prefix
  for:
  - evidence-1
  - what
- id: setuponce
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 436f6e747261637420686173206265656e20736574207570206265666f7265
  says: setup reverts 'Contract has been set up before' on a second call
  for:
  - evidence-1
  - what
- id: txexecuted
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 5472616e7361636174696f6e2068617320616c7265616479206265656e2065
  says: execTransaction reverts 'Transacation has already been ex[ecuted]' on a repeat
  for:
  - evidence-1
- id: invalidsig
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 496e76616c6964207369676e6174757265
  says: a signature that does not recover the stored owner reverts 'Invalid signature'
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 600080600083516020850186600019f4
  says: the operation branch runs a DELEGATECALL, which can rewrite this proxy's own storage
  for:
  - evidence-2
- id: delegate-sigs
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 6578656375746544656c656761746543616c6c206661696c6564
  says: the DELEGATECALL branch reverts 'executeDelegateCall failed' and runs only after the same owner-signature
    check as any other call
  for:
  - evidence-2
  - what
- id: owners
  call: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  fn: getOwners()(address[])
  is:
  - '0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7'
  - '0x685be413f8b2334e0769b073582fb94bc800528a'
  says: the two owners at the block
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x685be413f8b2334e0769b073582fb94bc800528a'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  is: '759902080000000000'
  says: the wallet holds 0.76 ETH
  for:
  - action
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  is: '110586555'
  says: the wallet holds 110.59 USDT
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7244dbf4-q, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: the study lead (2026-12-01): PQ-17 INFORMATIONAL (the PR #38 verifier''s reading), not PQ-15. Connext Indra
    MinimumViableMultisig proxy: every payout needs both owners'' ECDSA signatures; no admin, no owner setter, no
    ERC-1271, no direct path; once either owner''s account has real code, the 0.76 ETH and 110.59 USDT lock: funds-locked;
    the action has both owners sign them out first. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: execTransaction has no caller check (the implementation''s only CALLER byte is in its metadata), so an owner whose account took real code sends the payout from that code, or has a sender call it first, and vouches for its own signature; the other owner''s plain key recovers as today. The money is the two owners'' own, the payout CALL and the recovery forward all gas, so nothing else locks.'
related: []
---

## What happens

This Connext multisig moves funds only on a transaction both of its two owners sign with ECDSA; no function replaces an owner. Once either owner's account takes real code, its signature stops counting and the 0.76 ETH and USDT lock; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): five functions and revert strings match Connext's MinimumViableMultisig; none sets owners.
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the same owner-signature check gates a plain call or a delegatecall.

## Reviewer notes

### Mechanism

The proxy at 0x7244dbf4 (delegatecall to the address in slot 0) runs 0x53d3676c…781a, whose five selectors and 'Indra Signed Message:' prefix match Connext's MinimumViableMultisig: setup(address[]) (once only), execTransaction, getTransactionHash, getOwners and totalAmountWithdrawn. execTransaction rejects a transaction already run, then requires each stored owner's ECDSA recovery to equal that owner ('Invalid signature') before it CALLs or DELEGATECALLs out. No owner setter: an owner is replaced only by a DELEGATECALL both owners sign, which can rewrite storage. Two owners, both plain accounts at the block. Once one owner's account takes real code (not an EIP-7702 delegation), its recovery returns nothing, every execTransaction reverts, and the 0.76 ETH and 110.59 USDT lock: one owner taking real code is enough.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: a function that replaces an owner: the dispatcher has only setup (once), execTransaction, getTransactionHash, getOwners and totalAmountWithdrawn; storage changes only through a DELEGATECALL both owners sign.
- Ruled out: a rated signature-rechecked finding: by the owner's decision (2026-12-01) nothing on chain shows a held payout or channel commitment another party relies on; losing funds needs an owner to move its own account to real code.

### Questions

- Which of the two owners, 0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7 (nonce 106) or 0x685be413f8b2334e0769b073582fb94bc800528a (nonce 4), is the Connext node and which is the channel user? That decides whose 0.76 ETH and token this is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
