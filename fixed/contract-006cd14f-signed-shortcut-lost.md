---
id: contract-006cd14f-signed-shortcut-lost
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
  address: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2#code
  copies: 15
  family: b3cc36f4aba958f0b4a9f1fd90aa411b
value:
  usd: 0
  basis: held
activity: {}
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
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: threshold()(uint16)
  is: '2'
  says: two owners must agree
  for:
  - evidence-2
  - what
- id: owner-count
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: ownerCount()(uint16)
  is: '5'
  says: the multisig has five owners
  for:
  - evidence-2
  - what
- id: proxy-target
  bytecode: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  has: 73d54cb65224410f3ff97a8e72f363f224419f4fb05af4
  says: the code delegate-calls the constant address 0xd54cb652
  for:
  - evidence-2
- id: owner2-delegated
  code: '0x0578944c0cf5f70f360b8b6c5527669f7b804547'
  is: delegation
  says: one owner holds an EIP-7702 delegation, not real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers owners by ecrecover (Multisig.sol:152-153) while approve() and sender entries (lines 150, 176-178) still count; threshold 2 of 5 confirmed."
  claims: "7231cedc670a1c46b90bebe7d3299a9fe4895e3398daf06b2b4d4e5a99930dd2"
related: []
---

## What happens

This multisig needs two of its five owners for each transaction. An owner counts by an ECDSA signature, by sending the call itself, or by approving the hash on chain. An owner whose account takes real code loses only the signature; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code) recovers each owner's signature with ECDSA, or accepts an owner who sent the call or approved the hash.
- [This address](https://etherscan.io/address/0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2#code) forwards every call to that code, with a threshold of two owners out of five.

## Reviewer notes

### Mechanism

The address's 45-byte code delegate-calls every call to the verified Multisig code at 0xd54cb652. execute (lines 134-174) builds the EIP-712 hash of the call and nonce and, unless the caller is the executor, takes threshold 65-byte entries: v = 0 names an owner that must be the caller or have set approved[owner][hash] through approve (lines 176-178); any other v is recovered with ecrecover. Each signer must be an owner, in ascending order. Under EIP-8151 an owner whose account takes real code is no longer recovered, but it still counts through approve or by sending execute itself. Owners at the block: two plain accounts, two EIP-7702 delegations (still recovered), and one that already has real code (a 45-byte delegating contract), which cannot sign with ECDSA and counts only through approve or by sending execute.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a path that breaks with nobody migrating: ecrecover is a Solidity call that forwards all gas (lines 125, 153).
- Ruled out: an unused address: it is initialized (threshold 2, five owners) and its nonce counter is at 76.
- Ruled out: rotating an owner key before migrating: not needed, since an owner with real code keeps counting by approve or by sending execute itself.
- Ruled out: the executor 0x00000000a72a30ad: its source is not read here; the card claims nothing about it.
- Ruled out: this address differs from the parent card's multisig (0x0068c20b): five owners and nonce 76 there are three owners and nonce 4.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
