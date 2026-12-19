---
id: contract-b49c41e2-rotate-signer-before-migrating
format: 2
title: MoonRover signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop counting if the signing key's account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  code: bytecode
  code_url: https://etherscan.io/address/0xb49c41e276aa65312582d06fb36b376e2dfbc262#code
  proxy_of: '0x262fa06c81105844afc21f1182475e90b737a9cc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f080ca876bec648ebbeb67aee791c4d859918d8'
value:
  usd: 127
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with setSigningAddress before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  fn: signingAddress()(address)
  is: '0xfc93d8f5852daaab9558d50f922de5fbb37132f0'
  says: the stored signing key is set at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xfc93d8f5852daaab9558d50f922de5fbb37132f0'
  is: empty
  says: the signing key's account has no code yet
  for:
  - justification
  - what
- id: owner
  call: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  fn: owner()(address)
  is: '0x02f17d0b478a295355c15beeadaad0d227b5d710'
  says: the contract's owner
  for:
  - action
  - what
- id: set-owner
  call: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  data: '0x31beb605000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x02f17d0b478a295355c15beeadaad0d227b5d710'
  is: 0x
  says: the owner can call setSigningAddress
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  data: '0x31beb605000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - justification
  - what
- id: signed-fn
  call: '0xb49c41e276aa65312582d06fb36b376e2dfbc262'
  data: '0x6d512f9a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature length'
  says: function 0x6d512f9a runs an ECDSA recovery on the signature it is given
  for:
  - what
- id: ecdsa-bytes
  bytecode: '0x262fa06c81105844afc21f1182475e90b737a9cc'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the implementation carries OpenZeppelin's ECDSA library
  for:
  - evidence-1
- id: name
  bytecode: '0x262fa06c81105844afc21f1182475e90b737a9cc'
  has: 4d6f6f6e526f7665723a204e6f6e6578697374656e7420746f6b656e
  says: the implementation names its tokens MoonRover
  for:
  - what
- id: signer-nonce
  nonce: '0xfc93d8f5852daaab9558d50f922de5fbb37132f0'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: owner-nonce
  nonce: '0x02f17d0b478a295355c15beeadaad0d227b5d710'
  is: 390
  says: the owner has sent 390 transactions
  for:
  - action
- id: owner-eoa
  code: '0x02f17d0b478a295355c15beeadaad0d227b5d710'
  is: empty
  says: the owner is an account without code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b49c41e2-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added in review (proxy of the removed implementation 0x262fa06c): MoonRover''s signed function
    0x6d512f9a recovers an ECDSA signature and compares it with the stored signing address, which the owner, a key
    account, can replace with setSigningAddress. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on bytecode
    evidence. The card verifier found ''only'' unbacked, so the card now says the function runs on that signature,
    and the direct-path question stays open.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok; slot 0x142 holds the signer, the implementation has no ERC-1271 selector, setSigningAddress is owner-only (EOA, 390 txs), so INFORMATIONAL PQ-17 follows; open questions keep it a candidate."
  claims: "eeafd919b17acb6d2bd280a9ab7b60fd8ba80ad0890e55ed5f2b262254932423"
related: []
---

## What happens

This MoonRover NFT contract has a function that runs only on an ECDSA signature from its stored signing key. If that key's account moves to real code, its signatures stop recovering and that function fails; an EIP-7702 delegation keeps working. The owner can set a new signing key.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x262fa06c81105844afc21f1182475e90b737a9cc#code) recovers signatures with ECDSA and compares them with the stored signing address.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x262fa06c (unverified). Function 0x6d512f9a takes a struct and a signature; a call with a 64-byte signature reverts with OpenZeppelin's 'ECDSA: invalid signature length', so it reaches the recovery. The bytecode hashes the message with the Ethereum Signed Message prefix, recovers through the precompile with all gas, and compares the result with the address in slot 0x142 (signingAddress()). setSigningAddress (0x31beb605) writes that slot and reverts for any caller but owner() 0x02f17d0b, an EOA with 390 transactions. The signing key 0xfc93d8f5 has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the bytecode has no isValidSignature selector 0x1626ba7e near the recovery; the comparison is a plain address equality (read from bytecode, not verified source).
- Ruled out: fixed gas: the precompile staticcall takes GAS, all remaining gas.
- Ruled out: an unset key: signingAddress() is non-zero at the block.

### Questions

- What does function 0x6d512f9a do once the signature matches (mint, claim, game action), and is it still open at the block? The code is unverified and the decompiler does not resolve its body.
- Is there a direct call that does the same act without a signature (for example an owner mint), which would make this a different pattern?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
