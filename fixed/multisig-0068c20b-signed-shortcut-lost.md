---
id: multisig-0068c20b-signed-shortcut-lost
format: 2
title: Multisig owners whose accounts take real code lose their signed approval
status: confirmed
severity: INFORMATIONAL
justification: An owner that moves to real code loses only its ECDSA signature; on-chain approval still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  name: Multisig
  code: bytecode
  code_url: https://etherscan.io/address/0x0068c20b863745219b6f9542e86b1263029a1c2f#code
  copies: 15
  family: b3cc36f4aba958f0b4a9f1fd90aa411b
value:
  usd: 58
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an owner moves its account to real code, have it approve transactions with approve() or send execute()
  itself.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  lines:
  - 152
  - 153
  has: ecrecover(hash, uint8(sigs[o + 64])
  says: execute recovers an owner's entry with ECDSA when v is not zero
  for:
  - evidence-1
  - justification
  - what
- id: approved-path
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 150
  has: require(msg.sender == signer || approved[signer][hash], InvalidSig());
  says: an entry with v = 0 counts the owner who sent the call or approved the hash on chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  lines:
  - 176
  - 178
  has: approved[msg.sender][hash] = ok;
  says: an owner approves a hash by its own call, with no signature
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: threshold()(uint16)
  is: '2'
  says: two owners must agree
  for:
  - evidence-2
  - what
- id: owner-count
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: ownerCount()(uint16)
  is: '3'
  says: the multisig has three owners
  for:
  - evidence-2
  - what
- id: proxy-target
  bytecode: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  has: 73d54cb65224410f3ff97a8e72f363f224419f4fb05af4
  says: the code delegate-calls the constant address 0xd54cb652
  for:
  - evidence-2
- id: name
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 4
  has: contract Multisig {
  says: the code this address runs is the verified contract Multisig
  for:
  - name
- id: nonce
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: nonce()(uint32)
  is: '4'
  says: four transactions have been executed or queued
  for:
  - notes
- id: owner3-delegated
  code: '0xb03f5438f9a243de5c3b830b7841ec315034cd5f'
  is: delegation
  says: one owner holds an EIP-7702 delegation, not real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0068c20b-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 2-of-3 Multisig clone (45-byte code delegate-calling the verified Multisig 0xd54cb652...):
    execute counts each owner by an ECDSA signature, by an approval the owner gave with its own approve call, or
    by the owner sending execute itself; its ERC-1271 answer also accepts an on-chain approval. An owner whose account
    takes real code loses only the off-chain signature path: PQ-19, INFORMATIONAL (was LOW). Fix: such an owner
    approves on chain before migrating. Owners at the block: two accounts without code, one with an EIP-7702 delegation.
    The multisig''s executor() is 0x00000000a72a...; calls from it skip the owner check (line 141). Whether that
    executor acts for this multisig and how it checks owners is not settled here (its source is unverified; the
    refuter read a flag of 0 there); the card claims nothing about it. whose left empty (0.032 ETH, nobody shown).
    The gas-limit issue of this address is a separate card (multisig-0068c20b-sender-gas-limits). Refuter agreed,
    no objection; it noted the card omits the one-day queue delay, which changes nothing claimed. My one correction:
    a ruled-out note said owner rotation was the second row of this address, reviewed separately; that row is settled
    covered by this card, so the note now says rotation is not needed.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers non-zero-v entries with ecrecover (Multisig.sol:152-153) while v=0 entries count the caller or an approve() hash (150, 176-178); threshold 2 of 3 read on chain"
  claims: "7ed20d40b8ab07b339289b72a3d809f23adf53490facc86e6d3c8b70ea519467"
related: []
---

## What happens

This multisig needs two of its three owners for each transaction. An owner counts by an ECDSA signature, by sending the call itself, or by approving the hash on chain. An owner whose account takes real code loses only the signature; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code) recovers each owner's signature with ECDSA, or accepts an owner who sent the call or approved the hash.
- [This address](https://etherscan.io/address/0x0068c20b863745219b6f9542e86b1263029a1c2f#code) forwards every call to that code, with a threshold of two owners out of three.

## Reviewer notes

### Mechanism

The address's 45-byte code delegate-calls every call to the Multisig code at 0xd54cb652. execute() (lines 134-174) builds the EIP-712 hash of the call and the nonce, and unless the caller is the executor takes threshold 65-byte entries: v = 0 names an owner that must be the caller or have set approved[owner][hash] through approve() (lines 176-180); any other v is recovered with ecrecover. Each signer must be an owner, in ascending order. isValidSignature (lines 107-132) does the same for messages, with the approve() path instead of the caller. The executor at the block is the TimelockExecutor 0x00000000a72a30ad, whose forward() checks the owners the same way (ECDSA, caller or approved hash). Under EIP-8151 an owner whose account takes real code gets nothing back from ecrecover, so its ECDSA entry fails; approve() and the caller entry still count it.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a path that breaks with nobody migrating: ecrecover is a Solidity call that forwards all gas (lines 125, 153), and no replay is listed for this code.
- Ruled out: an owner already unable to sign: two owners have no code and the third holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: an unused address: it is initialized (threshold 2, three owners) and its nonce counter is at 4.
- Ruled out: rotating an owner key (addOwner/removeOwner) before migrating: not needed, since an owner with real code keeps counting by approve or by sending execute itself; the stored-signer claim on this address is settled as covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
