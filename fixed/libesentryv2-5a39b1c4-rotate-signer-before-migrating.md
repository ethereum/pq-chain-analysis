---
id: libesentryv2-5a39b1c4-rotate-signer-before-migrating
format: 2
title: Libes entrants lose signed cancels if the owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner account takes real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  name: LibesEntryV2
  code: verified
  code_url: https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code
  proxy_of: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that stays an ordinary account before the owner account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/LibesEntryV2.sol
  line: 73
  has: require(messageHash.recover(signature) == owner(), 'INVALID SIGNATURE');
  says: the cancel approval is recovered with ECDSA and must come from the owner
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/LibesEntryV2.sol
  line: 171
  has: verifySignature(nonce, _entryId, signature)
  says: cancel runs the owner signature check
  for:
  - evidence-1
  - what
- id: finished
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/LibesEntryV2.sol
  line: 176
  has: require(tournaments[entryer[_entryId]._TournamentId].status != true, 'THE TOURNAMENT IS FINISHED YET');
  says: cancel works only while the entry's tournament has not ended
  for:
  - what
- id: admincancel
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/LibesEntryV2.sol
  lines:
  - 188
  - 193
  has: ) external operatorOrOwner {
  says: adminCancel unlocks tokens for the owner or an operator without a signature
  for:
  - what
- id: transfer
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/interfaces/OwnerUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  fn: owner()(address)
  is: '0xf7a89bedad38780ad784bd1e0dbdf520382992f9'
  says: the owner whose signature cancel requires
  for:
  - action
  - evidence-2
- id: ownerkey
  code: '0xf7a89bedad38780ad784bd1e0dbdf520382992f9'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf7a89bedad38780ad784bd1e0dbdf520382992f9'
  is: 65
  says: the owner key has sent 65 transactions, so it is in use
  for:
  - evidence-2
- id: count
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x99'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: the entry counter is 6
  for:
  - what
- id: e1
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x35fc5993f6158720375840ee7e788ea393d23dd7e7b4b98143d0d76537902793'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: entry 1 is in tournament 1
  for:
  - what
- id: e2
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0xf70b925c60c2c7a12b3e2dab5723c6b621d715d3507a65116f8504431cc85cbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: entry 2 is in tournament 1
  for:
  - what
- id: e3
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x35b0e823df4d028f7362b5da283a5f57e4fdcf4369bd4aaad11e9b807cbe1f2e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: entry 3 is in tournament 1
  for:
  - what
- id: e4
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x9b8d6eadfc74d0aa9996ec4ecdcec7fe01d4678792d71222d1216e82b88e632a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: entry 4 is in tournament 1
  for:
  - what
- id: e5
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x355a8a063177bc22943e680816ce3bf6c83ad1b09eb6af9b3caa8c43edf35df4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: entry 5 is in tournament 2
  for:
  - what
- id: e6
  storage: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  slot: '0x74b41ae062033ceb7e497450438acd33889f37be923bba2d68596f75cc3e5fdc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000017'
  says: entry 6 is in tournament 23
  for:
  - what
- id: t1
  call: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  fn: tournaments(uint256)(uint256,string,bool)
  args:
  - 1
  is:
  - 1
  - Libes  League season4 【DAY1】
  - true
  says: tournament 1 has ended
  for:
  - what
- id: t2
  call: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  fn: tournaments(uint256)(uint256,string,bool)
  args:
  - 2
  is:
  - 2
  - Libes  League season4 【DAY2】
  - true
  says: tournament 2 has ended
  for:
  - what
- id: t23
  call: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  fn: tournaments(uint256)(uint256,string,bool)
  args:
  - 23
  is:
  - 23
  - test03221
  - true
  says: tournament 23 has ended
  for:
  - what
- id: t30
  call: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  fn: tournaments(uint256)(uint256,string,bool)
  args:
  - 30
  is:
  - 30
  - Libes League season12【DAY4】
  - false
  says: tournament 30 is still open
  for:
  - notes
- id: forwarder
  source: '0x188247d40ca842b213731cdec9dad7f39e4d60e9'
  file: contracts/LibesEntryV2.sol
  line: 115
  has: require(isTrustedForwarder(msg.sender) == true, "YOU ARE NOT THE ENTRYER");
  says: only a trusted forwarder can add an entry
  for:
  - notes
- id: nft
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: entryAddress()(address)
  is: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  says: the NFT contract lets this proxy lock and unlock its tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5a39b1c4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Libes entry cancel accepts only an approval signed by the owner, checked by ecrecover;
    the live owner can transferOwnership, and adminCancel and endTournament unlock tokens directly; dormant with
    all entries in ended tournaments; INFORMATIONAL notice. Correction: dropped the author''s open question on trusted
    forwarders, since the card claims nothing about who they are'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cancel (LibesEntryV2.sol 171) needs an ECDSA approval from owner() (line 73); owner 0xf7a8... has no code and can call transferOwnership (OwnerUpgradeable.sol 74)."
  claims: "0f5d8f389487eb69cf76574600053ed6c03a7ac86564b40d35189513871af0f0"
related: []
---

## What happens

An entrant cancels a tournament entry with an approval signed by the owner key, checked with ECDSA. If the owner account takes real code, those approvals fail; the owner or an operator can still unlock tokens directly. All six entries are in ended tournaments.

## Evidence

- The [verified source](https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code) recovers the cancel approval with ECDSA and requires it to come from the owner.
- The [owner](https://etherscan.io/address/0xf7a89bedad38780ad784bd1e0dbdf520382992f9) is an ordinary account today and can pass ownership on with transferOwnership.

## Reviewer notes

### Mechanism

cancel (LibesEntryV2.sol 166-186) runs the verifySignature modifier (64-77): it hashes msg.sender, nonce and the entry id, recovers the signer with ECDSA and requires owner(). It then requires the caller to be the entrant and the tournament not ended, and unlocks the tokens in the NFT contract, whose entryAddress is this proxy. adminCancel (188-200, operatorOrOwner) unlocks tokens with no signature, and endTournament unlocks all entries of a tournament. The owner can call transferOwnership (OwnerUpgradeable.sol 74) directly; a call from the owner keeps working after its account takes real code. New entries come only through libesEntry, which only a trusted forwarder may call (line 115); forwarders are set only in initialize (ERC2771ContextUpgradeable.sol 25-30). At the block the entry counter is 6, entries 1-4 are in tournament 1, entry 5 in 2 and entry 6 in 23, all ended; tournaments 22, 24 and 30 are still open, so a forwarder could add an entry that the signed cancel would then serve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifySignature compares the recovered address with owner() and asks nothing else (line 73).
- Ruled out: a closed path: tournaments 22, 24 and 30 are open, and a trusted forwarder could add entries to them; the proxy can also be upgraded by its ProxyAdmin, whose owner 0x26ba5ae3... is an ordinary account with nonce 144.
- Ruled out: funds held: the proxy holds 0 ETH and none of the Libes Entry NFTs; tokens are locked in place in the NFT contract, not moved here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
