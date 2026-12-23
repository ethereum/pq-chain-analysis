---
id: contract-3c2ef539-rotate-signer-before-migrating
format: 2
title: NFT vote executor refuses holder signatures once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code; a delegation keeps counting, and the holder
  can rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245#code
  copies: 3
  family: a1e9745a415e63eb184be9d81eb03bc3
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Transfer the token or approve an ECDSA-capable address before moving the holder account to real code, so
  its signatures keep counting.
evidence_level: executed
checks:
- id: sel
  bytecode: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  has: 430c2081
  says: the runtime code contains the selector of the token's owner-or-approved check
  for:
  - evidence-1
  - what
- id: eip191
  bytecode: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the runtime code contains the personal-sign prefix
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-sig
  call: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  data: '0x62309b5b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient votes
  says: with no signatures the call is refused on the count, before any signature is read
  for:
  - evidence-2
  - what
- id: one-sig
  call: '0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245'
  data: '0x62309b5b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041fd19e3fa95170d256ca33ae79cedc19c20e5b0928dccc4c81d4b5ad8e60a76d531c40c06c45de8ea2dc2a726f148fef0fba05d94b763e46d94ef16651118afb41c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: one real signature from a non-holder passes the count and is refused by the token's owner-or-approved check
  for:
  - evidence-1
  - what
- id: supply
  call: '0x165f70255c8515fbacb742da18fd6ea9ee70428c'
  fn: totalSupply()(uint256)
  is: 1
  says: the collection's supply, the vote count's denominator
  for:
  - evidence-2
  - what
- id: holder
  call: '0x165f70255c8515fbacb742da18fd6ea9ee70428c'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x918453d249A22b6A8535c81e21F7530CD6Ab59F1'
  says: who holds the collection's token at the block
  for:
  - evidence-2
  - whose
- id: holder-code
  code: '0x918453d249a22b6a8535c81e21f7530cd6ab59f1'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the holder's account carries a delegation indicator, whose signatures keep recovering under the change
  for:
  - evidence-2
  - justification
  - what
- id: holder-ok
  call: '0x165f70255c8515fbacb742da18fd6ea9ee70428c'
  fn: isApprovedOrOwner(address,uint256)(bool)
  args:
  - '0x918453d249A22b6A8535c81e21F7530CD6Ab59F1'
  - 0
  is: true
  says: the token's check accepts the holder
  for:
  - action
  - what
  - whose
- id: other-no
  call: '0x165f70255c8515fbacb742da18fd6ea9ee70428c'
  fn: isApprovedOrOwner(address,uint256)(bool)
  args:
  - '0x070b4A8B2B76Eae8e11DFCCCb69bC7739D3C8A89'
  - 0
  is: false
  says: the token's check refuses the address the executor recovered for the test signature
  for:
  - what
- id: erc721
  call: '0x165f70255c8515fbacb742da18fd6ea9ee70428c'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the token declares ERC-721, so its owner can transfer it or approve addresses
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3c2ef539, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT-vote executor for the Sex Cult Leaderboard collection (supply 1): a vote counts
    only when a signature recovers to the token''s owner-or-approved address, checked with executed calls including
    a stub-token override; the study''s template claim about a stored committee was wrong and the card replaces
    it. INFORMATIONAL PQ-17 notice, not LOW: the token''s holder at the block runs an EIP-7702 delegation (which
    keeps working) and must transfer the token or approve an ECDSA-capable address before that account takes real
    code. Bytecode evidence and one open question (which other addresses run this code) keep it a candidate. Reader
    corrections after the reopen: the notes'' description of the signature check''s edge path and its edge-case
    check were removed to keep the card to the migration notice; no claim changed. Refuter had agreed before the
    reopen.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: executed calls show a foreign signature reverting Invalid signature and the empty batch reverting on the count, the one token's holder carries a delegation that keeps counting, and the rotation action matches the token's approve and transferFrom"
  claims: "79e1b63f3e3a11acecd0315c3a17f2b952fb27eecf3a9bd6d31ca33266ae6ea5"
related: []
---

## What happens

Anyone may drive this contract once signatures from over half a collection's holders sign (one of one). Each signature is recovered and must pass the collection's owner-or-approved check. Under the change a holder with real code at the account stops recovering; a delegation keeps counting.

## Evidence

- A real signature from a non-holder reverts "Invalid signature"; the [code](https://etherscan.io/address/0x3c2ef53955a7316ec7b89bd7ca86cbb0309d3245#code) asks the token's owner-or-approved check.
- Zero signatures: the call reverts "Insufficient votes"; the [collection](https://etherscan.io/address/0x165f70255c8515fbacb742da18fd6ea9ee70428c#code) has one token, held by a delegated account.

## Reviewer notes

### Mechanism

Unverified code, read by disassembly and executed at block 26,438,999 with eth_call; seven selectors are dispatched. The main one takes an action (target, value, calldata), a nonce, token ids and 65-byte signatures. It reverts "Nonce already used" if the nonce's flag in a slot-2 mapping is set, "Array length mismatch" if the two lists differ in length, and "Insufficient votes" unless the signature count is strictly above the token's totalSupply() divided by two (a staticcall to the slot-1 address: the ERC-721 collection Sex Cult Leaderboard). It hashes a digest from the submission under the personal-sign prefix, then per signature checks the 65-byte length, recovers with the precompile, and reverts "Invalid signature" unless the token's isApprovedOrOwner(recovered, tokenId) accepts it (true for the holder of token 0, false otherwise). It marks the nonce used (the only storage write) and calls the target with the value and calldata, reverting "Transaction failed" on failure; the value comes from its zero balance. No signer is stored here: the trusted set is the collection's owner-or-approved state, changed on the token by its holder. The holder's account carries a delegation indicator, so its signatures keep recovering until that account holds real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for signers with code: the final selector 0x1626ba7e and the legacy 0x20c13b0b are absent from the runtime code.
- Ruled out: A signer set stored in this contract: the code's dispatch holds seven selectors, its one storage write marks a nonce used, and the addresses it reads are the token in slot 1 and a minimal proxy in slot 0 (both read at the block).
- Ruled out: Not-affected by disuse: the dossier's tables record no calls in the 90 days before the block, but the contract is live and callable by anyone, so the notice stands; the header states the value the tool read (zero).
- Ruled out: The row's template describes an Aztec committee; this code has no committee or commitment: the recovered address is compared with an NFT collection's owner-or-approved state.
- Ruled out: A real-transaction replay: the study's tables list no replays and no recoveries for this address, so none is cited.

### Questions

- The row's metadata says three addresses run this code and the dossier names none; which are they, and is any of them in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
