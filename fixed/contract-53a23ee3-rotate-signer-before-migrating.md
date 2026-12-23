---
id: contract-53a23ee3-rotate-signer-before-migrating
format: 2
title: Emerald Gem mint stops if its signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  code: bytecode
  code_url: https://etherscan.io/address/0x53a23ee3c6661f6eed7e292af3a6186adfe7216a#code
  copies: 3
  family: a5c7896b7798b86284ba3dbc8967e159
  upgradeable: 'no'
  admin: '0xcc47afcdd9adf6fe94116c9fd1c0444844050082'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Have the owner replace the signer key with setSignee before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: signee
  call: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  fn: signee()(address)
  is: '0x333e271244f12351b6056130aec894eb8aaf05c2'
  says: the trusted signer address the contract stores and returns
  for:
  - evidence-2
  - what
- id: slot
  storage: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000333e271244f12351b6056130aec894eb8aaf05c2'
  says: the raw storage slot behind signee() holds the signer address
  for:
  - notes
- id: setsignee
  selector: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  fn: setSignee(address)
  says: the replace function's interface is present in the runtime code
  for:
  - action
  - what
- id: gateset
  call: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  data: '0xb6519c230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'
  says: a non-owner's attempt to replace the key reverts with the standard owner-unauthorized error, so only the
    owner can replace it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  fn: owner()(address)
  is: '0xcc47afcdd9adf6fe94116c9fd1c0444844050082'
  says: the owner that can replace the key
  for:
  - action
  - evidence-3
  - what
- id: ownertype
  code: '0xcc47afcdd9adf6fe94116c9fd1c0444844050082'
  is: empty
  says: the owner is an externally owned account that can act
  for:
  - notes
- id: signer-code
  code: '0x333e271244f12351b6056130aec894eb8aaf05c2'
  is: empty
  says: the stored signer is an externally owned account at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x333e271244f12351b6056130aec894eb8aaf05c2'
  is: 0
  says: the signer key has never sent a transaction; it signs off chain only
  for:
  - notes
- id: ecdsa
  bytecode: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: signatures are checked over the standard Ethereum signed-message hash
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  has: 5afa
  says: the recovery is a static call given all remaining gas, not a fixed gas amount
  for:
  - notes
- id: errstr
  bytecode: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  has: 4e4f545f5349474e45445f42595f5349474e4545
  says: a signature from another key is refused with a NOT_SIGNED_BY_SIGNEE revert
  for:
  - evidence-1
- id: no1271
  bytecode: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 isValidSignature selector does not appear in the runtime code
  for:
  - notes
- id: no1271-shape
  bytecode: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  has: 630b135d3f60e11b
  absent: true
  says: the byte shape the latest OpenZeppelin compiles that selector as is absent too
  for:
  - notes
- id: recovered
  tx: '0x5f45f20c14564c18aeac6a500bc49aff468956c065376009ff0292f7aa6daa85'
  to: '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  ok: true
  says: a real call through the signed path to this contract succeeded
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53a23ee3c6661f6eed7e292af3a6186adfe7216a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53a23ee3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mythical Forest: Emerald Gem (unverified 11,015-byte runtime, bytecode evidence, so the card
    files as candidate): the mint checks a personal-sign ECDSA signature against one stored signer (slot 10, an
    EOA that has never sent a transaction and signed 719 real calls), so under EIP-8151 the signed path dies if
    that account takes real code, until the owner (a live EOA) replaces the key with setSignee - proven owner-only
    by an eth_call from another address reverting OwnableUnauthorizedAccount. PQ-17, INFORMATIONAL (the row was
    LOW): the migration-notice shape. The recovery is a full-gas precompile staticcall (not the fixed-gas issue),
    no ERC-1271 selector or OZ-5.6 byte shape exists, and no signature-free mint exists (the second custom selector
    is a pure view). Corrections: the dossier''s recent-call lead went to a different contract and the card drops
    it; the row stands for 3 same-code addresses and every state read is this address''s own (the other two are
    on the task''s copy-hunt list); the two undecoded selectors carry no sentence. Refuter agreed with no objections
    (a full disassembly of the 21-selector runtime: one recovery site, the stored-signer compare, no fallback, no
    delegatecall, plus name() backing the title and the owner''s liveness); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored signee at slot 10, owner-gated setSignee, EIP-191 hash and NOT_SIGNED_BY_SIGNEE in bytecode, and a real tx whose ecrecover returned signee() settle every claim; no ERC-1271, no duplicate."
  claims: "21df82ba3b46557cd5f08b38ac9422ec5b68f1c070d1153501d9c6d79e69f358"
related: []
---

## What happens

The contract checks a signature from one stored signer address on a path users call, and its owner can replace that key. If that signer's account takes real code, its signatures stop verifying and the signed path stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x53a23ee3c6661f6eed7e292af3a6186adfe7216a) verifies the standard personal-signature hash and refuses a wrong signer with a NOT_SIGNED_BY_SIGNEE revert.
- A [real call](https://etherscan.io/tx/0x5f45f20c14564c18aeac6a500bc49aff468956c065376009ff0292f7aa6daa85) through that signed path succeeded; the stored signer is an externally owned account.
- The [owner](https://etherscan.io/address/0xcc47afcdd9adf6fe94116c9fd1c0444844050082) can replace the key with setSignee; other callers' attempts revert with the owner-unauthorized error.

## Reviewer notes

### Mechanism

An ERC-721 collection whose chain name is Mythical Forest: Emerald Gem (solc 0.8.20, IPFS code metadata, no verified source). The runtime code has one recovery site: the signed path hashes the message with the EIP-191 prefix and recovers it with the precompile in a static call given all remaining gas, then requires the recovered address to equal the address signee() returns and reverts with NOT_SIGNED_BY_SIGNEE otherwise; a TOKEN_USED revert marks reuse. signee() reads the address stored at slot 10, 0x333e271244f12351b6056130aec894eb8aaf05c2 at the block. setSignee(address), selector 0xb6519c23, rewrites that slot behind the OpenZeppelin owner check; a call from a non-owner reverts OwnableUnauthorizedAccount. owner() at the block is 0xcc47afcdd9adf6fe94116c9fd1c0444844050082, an externally owned account. The stored signer holds no code and has never sent a transaction (nonce 0). The study's trace table recovers exactly that signer in 719 calls between blocks 21,044,913 and 21,140,560; a real call to this address (selector 0x4737576e) succeeded. The address's recent calls in the 90 days to the block are token approvals, and nothing read at the block closes the signed path. Under EIP-8151 the precompile returns nothing for an account with real code, so the recovery fails and the signed path stops until the owner installs another key; an EIP-7702 delegation keeps working. The row stands for 3 addresses with this code; the state read here is this address's own.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a signer holding code: the runtime code holds neither the final ERC-1271 isValidSignature selector nor the byte form the latest OpenZeppelin compiles it as, and the only external call outside the precompile is the ERC-721 receive hook.
- Ruled out: A fixed gas amount on the way to the recovery: the recovery is a static call given all remaining gas, not a constant, so the fixed-gas issue does not apply.
- Ruled out: That the signed path is closed for good: it succeeded in a real traced transaction and nothing read at the block disables it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
