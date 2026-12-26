---
id: contract-0d0ae4c4-fixed-signer
format: 2
title: Holder reward claims wait on the operator's fixed signer key vouching
status: confirmed
severity: CRITICAL
justification: Holders' rewards leave only on the fixed signer's signature; holders cannot make that account
  vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d0ae4c4904ae97623e6b9ad56d59282aa911180#code
  proxy_of: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  copies: 10
  family: bd565c41dabf81e9da1fbe0c649f8a45
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Keep the signer account 0x240a…948d free of real code (an EIP-7702 delegation is fine), or move holders
  to a new deployment first.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 6009546001600160a01b0390811691160361105e57
  says: the recovered address is compared with the address in slot 9 and the call jumps to a revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-proof
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 6c24b73b30b634b210383937b7b360991b
  says: the revert the comparison jumps to carries the reason Invalid proof
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: claim-proof
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: claim()()
  args: []
  reverts_with: '0xf570d268'
  says: claim() without a signature reverts with ProofRequired()
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: authorizedSigner()(address)
  args: []
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the stored signer is 0x240acf16
  for:
  - action
  - evidence-2
  - what
- id: slot9
  storage: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  slot: '0x9'
  is: '0x000000000000000000000000240acf16b5401e2edb543b798aca6bc3041b948d'
  says: slot 9, which the comparison reads, holds the signer
  for:
  - evidence-2
  - what
- id: creator
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: creator()(address)
  args: []
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the creator the clone pays is the same address as the signer
  for:
  - action
- id: initialized
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: initialized()(bool)
  args: []
  is: true
  says: the clone is initialized
  for:
  - evidence-2
  - what
- id: init-closed
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  data: '0xb2d4557f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Already initialized
  says: initialize, the only function that writes the signer, can no longer run
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer is an account with an EIP-7702 delegation, not real code, so it still signs under the change
  for:
  - action
  - what
- id: collection-of
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: collection()(address)
  args: []
  is: '0xe0fd2041430f3d7827120260ded1ebcb3ee80fd3'
  says: the clone serves the collection at 0xe0fd2041
  for:
  - what
- id: collection
  call: '0xe0fd2041430f3d7827120260ded1ebcb3ee80fd3'
  fn: name()(string)
  args: []
  is: Divit Test Collection
  says: the collection whose holders the clone pays is named Divit Test Collection
  for:
  - what
- id: open
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  data: '0xcecd96be000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000415c4938abee69a96455f23669de53360855056bd24fd2eb4c32b3c043b6c51c892fa0436d1f691371fdbcd9e5cbaa64150ea0bae092b78e64809559087e9569131c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x'
  says: "with a test key stored as the signer, a claim it signed passes"
  for: [what, evidence-1, justification]
- id: wrong-signer
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  data: '0xcecd96be000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000415c4938abee69a96455f23669de53360855056bd24fd2eb4c32b3c043b6c51c892fa0436d1f691371fdbcd9e5cbaa64150ea0bae092b78e64809559087e9569131c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Invalid proof'
  says: "the same claim is refused with the real signer stored"
  for: [what, evidence-1, justification]
- id: protocol-zero
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: protocolPending()(uint256)
  is: 0
  says: "nothing is owed to the protocol at the block"
  for: [whose, notes]
- id: creator-zero
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: creatorPending()(uint256)
  is: 0
  says: "nothing is owed to the creator, so the ETH held is the holders' rewards"
  for: [whose, notes]
- id: no-wait
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: claimPeriod()(uint256)
  is: 0
  says: "no waiting time applies between claims"
  for: [notes]
- id: pool
  call: '0x0d0ae4c4904ae97623e6b9ad56d59282aa911180'
  fn: poolBalance()(uint256)
  is: 300000000000000
  says: 'the clone holds 0.0003 ETH'
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d0ae4c4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL, as the author found.
    0x0d0ae4c4 is an unverified clone (serving ''Divit Test Collection'') that pays holders'' rewards only on a
    claim signed by its authorizedSigner 0x240a..948d (an EIP-7702 delegation, which still recovers); only initialize
    writes the signer and it is closed for good, recovery forwards all gas, and there is no ERC-1271 or direct holder
    payout, so impact is funds-locked if that key''s account takes real code. Nothing has been claimed yet. Bytecode
    evidence only, so it stays a candidate. The refuter agreed with no objections, noting that whose could be users
    (the 0.0003 ETH equals poolBalance); the reader leaves whose empty as the author did. No corrections by the
    reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: ecrecover vs slot 9 signer, Invalid proof revert, claim() reverts ProofRequired, init closed; slot 9 has one SSTORE (in initialize), no 1271"
  claims: "2a6ad22430f4428242ef9ce841364befe0bd24c152c8e57fd26009c15f9906d9"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked the claims against the node re-runs in brief.md, all ok: the implementation code recovers with an all-gas ecrecover call, compares against slot 9 and jumps to the Invalid proof revert, claim() re-runs reverting with ProofRequired so the signed claim is the only exit, authorizedSigner() and slot 9 both read 0x240acf16b5401e2edb543b798aca6bc3041b948d, initialize (the only slot-9 writer) re-runs reverting Already initialized, the clone is initialized with its own signer and collection so the code is in use here, and neither ERC-1271 selector is in the code. The unfixed: third-party reading holds: holders lose their rewards, cannot make the signer's account vouch, and with the one writer closed and no upgrade path no user can revive the check; the signer currently holds only an EIP-7702 delegation, which the card correctly treats as still recovering."
  claims: "de6d917d5f624dfe3857e340e7bc27abd7812935f07e43fc9cc8e9cb46ccda34"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled; slot 9 is written only in the closed initializer. With a test signer stored a claim passes, with the real one it is refused; no other guard is shut. Holders send and lose. 0.0003 ETH owed to holders."
  claims: "53d2ceea6706257e576088bd22a8caf4fceea73440d532fdd521cd11afe68ff2"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "8bf585e70a8fdc04f93b4674f59a6a343dcee52b4d939ef2d939271347f18cbc"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and header facts re-ran ok, no other card covers this issue; initialize is locked and the clone has no upgrade path: CRITICAL by R3/R4."
  claims: "8bf585e70a8fdc04f93b4674f59a6a343dcee52b4d939ef2d939271347f18cbc"
related: []
---

## What happens

This clone pays holders of an NFT collection their rewards only on a claim signed by one stored signer, set once at initialization. If that signer's account takes real code, claims fail and the rewards stay locked: nothing replaces the signer, and holders cannot make it vouch.

## Evidence

- [The code](https://etherscan.io/address/0xe79f98f013367d06b85542d1d8eab2ca0a84760a#code) reverts "Invalid proof" unless the recovered address is the stored signer; claim() without a proof reverts.
- [This clone](https://etherscan.io/address/0x0d0ae4c4904ae97623e6b9ad56d59282aa911180#readContract) stores signer 0x240a…948d, and initialize now reverts "Already initialized".

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0xe79f98f0. Selector 0xcecd96be (a signed claim) builds a digest, recovers it through the ecrecover precompile with all remaining gas (the only PUSH1 1 GAS STATICCALL), then loads slot 9 (authorizedSigner) and jumps to the "Invalid proof" revert when the recovered address differs; on success it increments claimNonces[msg.sender] and pays the caller's accrued holder rewards. claim() (0x4e71d92d) always reverts ProofRequired() (0xf570d268), so the signed claim is the holders' only way to their rewards. The only SSTORE to slot 9 (the single PUSH1 0x09 SSTORE in the code) is in initialize (0xb2d4557f), which first reverts "Already initialized" when the low byte of slot 30 is set; slot 30 is 1, and the other two writes to slot 30 only set its second byte. The clone has no upgrade path. claimProtocol and claimCreator pay only the protocol and creator pending amounts to their own recipients. The signer, the creator and the protocol recipient are the same address, 0x240acf16, which holds an EIP-7702 delegation and has sent 229 transactions. The collection is named Divit Test Collection; totalClaimed is 0 and the clone holds 0.0003 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a function that replaces the signer: slot 9 is written only in initialize, which reverts "Already initialized" at the block; so the row's rotate-signer issue is wrong and this is a fixed signer.
- Ruled out: a fix the holders can run: with that writer closed, holders cannot revive the check and this stays unfixed: third-party.
- Ruled out: the signer already unable to sign: 0x240a…948d holds only an EIP-7702 delegation, which still recovers under the change.
- Ruled out: an unused implementation: this clone is initialized itself and stores its own signer and collection.
- Path: open. The guards are the lock, initialized (true), a deadline the caller passes, the caller's nonce, the signature and claimPeriod (0, off). With a test key in slot 9 a claim passes at the block; with the real signer stored it reverts with Invalid proof.
- Whose: protocolPending and creatorPending are 0, so the 0.0003 ETH is owed to holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: confirmed by an outside reader (#5158), who decompiled the code, read each guard of the claim and ran it with a test key; whose set to users.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
