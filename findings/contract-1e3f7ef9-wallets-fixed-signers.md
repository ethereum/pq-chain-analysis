---
id: contract-1e3f7ef9-wallets-fixed-signers
format: 2
title: Executor wallet locks its ETH if both fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if both owners take code; only a fixed executor that is not an owner sends payouts, and
  nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  code: decompiled
  code_url: code/0xbf2d7bf6282cc27ff07e14d857405ecbf88d157b7a1cd083a5d9010c34eba6ee.sol
  copies: 2
  family: 3936a33e79ab2443dab93bdb6e103a16
  upgradeable: 'no'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Before both owners take real code, have one owner sign and the executor send the ETH out to an account the
  owners choose.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 60806040526004361061004a5760003560e01c8063025e7c271461004c57806342cde4e814610092578063affed0e0146100b9578063c34c08e5146100ce578063f12d394f146100e3575b
  says: 'the dispatcher lists five functions: owners, threshold, nonce, executor, execute'
  for:
  - what
- id: execchk
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 6004546001600160a01b031633146102f4
  says: execute requires msg.sender to equal the stored executor (slot 4)
  for:
  - action
  - what
  - whose
- id: ecrec
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 602081039080840390855afa15801561
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: isown
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 6001600160a01b03811660009081526002602052604090205460ff16155b15
  says: each recovered address must be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: thr
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one owner signature is needed
  for:
  - action
  - justification
  - what
  - whose
- id: o2
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the owner array holds two owners
  for:
  - justification
  - what
- id: o0
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x8ab8b1fdca78692080017768e38361e8beba57e9ba1272108dbb163f6bbb178f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0ae5c01e5ef595906416038089471066667fde2b is a stored owner
  for:
  - action
  - justification
  - what
  - whose
- id: o1
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x2286d9862933e535cff4b81123a141e0394c951bea9153dd8e7c0df3b2ddeecf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x4e94ea3e321a1191bcb3da144bfed9469a1fb852 is a stored owner
  for:
  - action
  - justification
  - what
  - whose
- id: n0
  nonce: '0x0ae5c01e5ef595906416038089471066667fde2b'
  is: 0
  says: owner 0 has never sent a transaction; the executor sends
  for:
  - justification
  - what
- id: n1
  nonce: '0x4e94ea3e321a1191bcb3da144bfed9469a1fb852'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - justification
  - what
- id: c0
  code: '0x0ae5c01e5ef595906416038089471066667fde2b'
  is: empty
  says: owner 0 has no code
  for:
  - justification
- id: c1
  code: '0x4e94ea3e321a1191bcb3da144bfed9469a1fb852'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: exec
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x4'
  is: '0x000000000000000000000000e70df3d93410c662014bda80706f48fe714b76b4'
  says: the executor is 0xe70df3d93410c662014bda80706f48fe714b76b4
  for:
  - action
  - what
- id: execcode
  code: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  is: empty
  says: the executor is an account without code
  for:
  - action
- id: execnonce
  nonce: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  is: 584
  says: the executor key has sent 584 transactions
  for:
  - action
- id: nonce
  storage: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no payout has run from this wallet
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  is: '50000000000000000'
  says: the wallet holds 0.05 ETH
  for:
  - what
  - whose
- id: no1271a
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: xfer2300
  bytecode: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  has: 87156108fc02918891818181858888f1
  says: 'the payout CALL gets gas iszero(value)*2300 and no calldata: a 2,300-gas transfer'
  for:
  - notes
- id: deploy-tx
  tx: '0x09febd09c494e085738580d962fc1bbe07204aa963f4093ddbcaf9fa37d6250a'
  ok: true
  says: the wallet was created by this transaction in block 10,761,384
  for:
  - notes
- id: deploy-nonce
  nonce: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  at: 10761383
  is: 513
  says: the executor's next transaction had nonce 513, and the wallet's address is the one a creation by the executor at nonce 513 gives
  for:
  - notes
- id: deploy-before
  code: '0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4'
  at: 10761383
  is: empty
  says: the wallet had no code one block earlier
  for:
  - notes
- id: sibling-executor
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  says: the executor is an owner of the sibling wallet 0x4dc04386
  for:
  - notes
- id: sibling-owner
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x0ae5c01e5ef595906416038089471066667fde2b'
  says: this wallet's owner 0x0ae5c01e is an owner of the same sibling
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1e3f7ef9, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: execute pays only via a 2,300-gas transfer (gas iszero(value)*0x8fc, no calldata); a
    Safe-style wallet cannot receive it, so the card should say to send the ETH to an account that accepts a plain
    2,300-gas transfer (an EOA or a wallet whose receive fits it), and mention the stipend (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified executor wallet (one of a family sharing two owners and a live executor): the fixed
    executor pays out with one ECDSA signature from either of two stored owners (threshold 1); no setter, no ERC-1271;
    the payout is a 2,300-gas transfer. Locks once both owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17.
    A refuter showed the action''s destination must accept a 2,300-gas transfer; the reader corrected the action
    with a bytecode check.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed executor (slot 4, not an owner) alone sends execute; five selectors, one SSTORE (nonce) and the ordering and isOwner checks are in the bytecode, so owners cannot replace the sender: third-party."
  claims: "9774f964a2f7edae504e6be671369877bdb677705d572d71c983b252d716a716"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One caller check (slot 4 executor), one SSTORE (nonce), five selectors and no setter: owners cannot change who sends, so third-party holds; deployment and sibling owners read at the block."
  claims: "b9b6609158d5cff0b73ad6d674afa97cd0d956d2acc63deaafc2f24e8b511229"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the fixed executor (execchk, exec; not an owner per o0/o1) sends the owner signature, so no owner code runs first; no ERC-1271 or setter; both owners are empty; every claim is backed"
  claims: "f4520b30aec2be507a17869438286f970e3f53a8d7d15a2f07876ab49506fea0"
related: []
---

## What happens

Its fixed executor, not an owner, pays out on one signature from either of two fixed owners. An owner with real code vouches only where its code runs first; only the executor sends, nothing replaces it. Once both owners take code, the wallet's 0.05 ETH locks unless the executor calls them first.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4#code) recovers each signature with ecrecover and requires a stored owner.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-like code, read from the disassembly and decompiler. Five functions: owners(uint256), threshold(), nonce(), executor(), execute (0xf12d394f). execute requires msg.sender to equal the stored executor (slot 4), the signature arrays to have threshold (slot 1, value 1) entries, then recovers each with the precompile (all remaining gas) and requires each address to exceed the previous one and be flagged in isOwner (slot 2). It then increments the nonce (slot 0, the only SSTORE) and pays. The owner array (slot 3) holds two owners, both flagged and both empty accounts; no function writes owners, threshold or executor. With threshold 1, the wallet keeps working while either owner has no real code; both must take real code before the ETH locks. Nonce 0: never used. Amended text: only the executor (slot 4), no owner and replaced by no function, sends execute; the owners' keys have never sent a transaction. A migrated owner vouches only if the executor calls its wallet first, and the owners cannot change who sends (unfixed third-party, ruling of 2026-12-19). The payout goes to the destination named in each signed call, so the 2,300-gas push locks nothing by itself. Recoveries forward all gas, so the cold price stops nothing.

Who the executor is: 0xe70df3d9 deployed this wallet (the creation address of its nonce 513) and co-owns the sibling wallet 0x4dc04386 with owner 0x0ae5c01e. That suggests one team, but does not show that the owners set or control the executor.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check is the executor, and it never replaces a signature.
- Ruled out: a way to replace owners, threshold or executor: five functions, and the code has a single SSTORE, the nonce increment.
- Ruled out: owners already with code: both owners are empty accounts at the block.
- Ruled out: the other address running this code and the sibling wallet with the same owners and executor: this card covers this address only.

### Questions

- Whose ETH the wallet holds (who funded it) is not established: no check reads a funder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party.
- 2026-12-22: #3439: the lead kept unfixed third-party (00:59 UTC); the executor's deployment and the sibling wallet added as checks.
- 2026-12-26: #5535: Part B: the wallet's ETH is the owners' own; INFORMATIONAL, funds-locked and unfixed third-party stand.
- 2026-12-26: census reader on #5648: only the fixed executor, a set party, sends the owners' signature, so the reason is no-vouch, by the owner's ruling of 2026-12-23 (AGENTS.md), not third-party.
- 2026-12-26: census reader on #5648: no check shows who funded the wallet, so the claim that its ETH is the owners' own moved to Questions.
