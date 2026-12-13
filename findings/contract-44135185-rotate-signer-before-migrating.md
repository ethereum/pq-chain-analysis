---
id: contract-44135185-rotate-signer-before-migrating
format: 2
title: Price relay signers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Quotes stop counting only once a feed's key moves to real code; the governance Safe can then set
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4413518581addd44d8e28ca35074d540858056bf'
  code: bytecode
  code_url: https://etherscan.io/address/0x4413518581addd44d8e28ca35074d540858056bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 621
impact: liveness
action: Replace a feed's key with setSigner from the governance Safe before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 5f81815260208190526040902054909691169283156106f957
  says: the quote path loads the key stored for the feed from the slot-0 mapping and reverts if it is zero
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 6001600160a01b0316036106ea57
  says: the recovered address is compared with the stored key and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: feedcall
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 63dfc0bca1
  says: after the check the code calls the feed's update function 0xdfc0bca1
  for:
  - what
- id: rotate
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 7f000000000000000000000000b4e2d787d612f93f0dd4607d19c8f1fae02dc8f66001600160a01b0316330361044e576001600160a01b0316801561043f57805f525f6020528160018060a01b0360405f205416827f24779ce5fe2429146fb350e3dc834be089e40e789d4f53dac6905a26cbc97a8b5f80a45f90815260208190526040902080546001600160a01b0319169091179055
  says: setSigner reverts unless the caller is the governance Safe, then emits SignerChanged and writes the new
    key for the feed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sel
  selector: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: setSigner(address,address)
  says: the code dispatches setSigner(address,address)
  for:
  - notes
- id: gov
  call: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: governanceSafe()(address)
  is: '0xB4E2d787D612f93F0dd4607d19c8f1FAe02dC8F6'
  says: the governance address the setters check is the Safe 0xb4e2…c8f6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0xb4e2d787d612f93f0dd4607d19c8f1fae02dc8f6'
  fn: getThreshold()(uint256)
  is: 2
  says: the governance Safe needs two signatures
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0xb4e2d787d612f93f0dd4607d19c8f1fae02dc8f6'
  fn: getOwners()(address[])
  is:
  - '0x051eDc9CBDE20F2be20d8Bb3e9e0df4b15B67280'
  - '0x0A1a1791Ac811463bfc2a39655406BB1cC07Ee26'
  - '0x2704e02f734040BbAd1F5D7010c9798751B938A5'
  says: the governance Safe has three owners
  for:
  - notes
- id: safe-nonce
  call: '0xb4e2d787d612f93f0dd4607d19c8f1fae02dc8f6'
  fn: nonce()(uint256)
  is: 12
  says: the governance Safe has executed 12 transactions, so it is live
  for:
  - action
  - evidence-2
- id: not-paused
  call: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: paused()(bool)
  is: false
  says: the relay is not paused at the block
  for:
  - what
- id: pause-setter
  bytecode: '0x4413518581addd44d8e28ca35074d540858056bf'
  has: 7f000000000000000000000000b4e2d787d612f93f0dd4607d19c8f1fae02dc8f66001600160a01b0316330361044e577fd83d5281277e107f080e362699d46082adb74e7dc6a9bccbc87d8ae9533add449160209160ff196001541660ff821617600155
  says: setPaused reverts unless the caller is the governance Safe, then writes the paused flag in slot 1
  for:
  - notes
- id: no-1271
  selector: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: push-tx
  tx: '0x2fec7d9e20c70bf9c845bb5f1051096803bb527e6162c789907c8a97711e8155'
  to: '0x4413518581addd44d8e28ca35074d540858056bf'
  ok: true
  says: a batch push of six signed quotes to this relay succeeded
  for:
  - evidence-3
- id: key-a
  call: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: signerOf(address)(address)
  args:
  - '0x5411654537821a66f3b425a1d3c735be758e1020'
  is: '0xC11f6F8b2A4e718942Fb7cb2d753f40f01491C0C'
  says: feed 0x5411…1020 trusts key 0xc11f…1c0c
  for:
  - evidence-3
- id: key-b
  call: '0x4413518581addd44d8e28ca35074d540858056bf'
  fn: signerOf(address)(address)
  args:
  - '0x8b492d28c80512b3b7a01f3b930a2e6172819608'
  is: '0x3e7aE23248fC1eD6aC103f0707193cf1D9f927CA'
  says: feed 0x8b49…9608 trusts key 0x3e7a…27ca
  for:
  - evidence-3
- id: key-a-code
  code: '0xc11f6f8b2a4e718942fb7cb2d753f40f01491c0c'
  is: empty
  says: key 0xc11f…1c0c has no code
  for:
  - evidence-3
- id: key-b-code
  code: '0x3e7ae23248fc1ed6ac103f0707193cf1d9f927ca'
  is: empty
  says: key 0x3e7a…27ca has no code
  for:
  - evidence-3
- id: key-a-nonce
  nonce: '0xc11f6f8b2a4e718942fb7cb2d753f40f01491c0c'
  is: 0
  says: key 0xc11f…1c0c has never sent a transaction
  for:
  - notes
- id: key-b-nonce
  nonce: '0x3e7ae23248fc1ed6ac103f0707193cf1d9f927ca'
  is: 0
  says: key 0x3e7a…27ca has never sent a transaction
  for:
  - notes
- id: feed-relay
  storage: '0x5411654537821a66f3b425a1d3c735be758e1020'
  slot: '0x0'
  is: '0x0000000000000000000000004413518581addd44d8e28ca35074d540858056bf'
  says: feed 0x5411…1020 stores this relay
  for:
  - what
- id: feed-last
  storage: '0x5411654537821a66f3b425a1d3c735be758e1020'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000006a8bcd53000000000000138d'
  says: feed 0x5411…1020 was last updated at round 0x138d, time 0x6a8bcd53 (2026-08-24)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44135185, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the relay has had no call since 2026-08-24 and its six feeds were last posted then; the
    card should say it has been dormant since 2026-08-24 and the Safe''s keepers can restart it, not describe it
    as live (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: the price relay accepts a quote only with an ECDSA signature
    from the feed''s stored key; only the 2-of-3 governance Safe can replace it with setSigner (call from the Safe
    succeeds, from a key reverts). LOW to INFORMATIONAL, candidate. Refuter''s objection resolved: the card now
    says the relay is unused since 2026-08-24 but not paused, so it can resume.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner only from the governance Safe (call checks); quote needs the feed key by ECDSA; dormant since 2026-08-24, not paused, so it can resume"
  claims: "2db98b82c16d1ee8c352dd4e82a083ac078c28581dc314e06e6fb2a8fca73e27"
related: []
---

## What happens

This relay pushes signed quotes into price feeds; each needs an ECDSA signature from the feed's stored key. Unused since 2026-08-24 but not paused, so pushes can resume. If that key's account moves to real code, its quotes fail until the governance Safe sets a new key; a 7702 delegation still works.

## Evidence

- [The code](https://etherscan.io/address/0x4413518581addd44d8e28ca35074d540858056bf#code) recovers the quote's signer, compares it with the key stored for the feed, and reverts on a mismatch.
- [setSigner](https://etherscan.io/address/0x4413518581addd44d8e28ca35074d540858056bf#code) replaces a feed's key; only the governance Safe, a 2-of-3 Safe that has executed 12 transactions, can call it.
- [A push of six quotes](https://etherscan.io/tx/0x2fec7d9e20c70bf9c845bb5f1051096803bb527e6162c789907c8a97711e8155) succeeded on 2026-08-24; each feed's key is one of two accounts without code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x26c926f1 (a batch) and 0xe1aec06b (one quote) take a feed address, a round, a timestamp, a value and a signature. The path first reverts if the paused flag in slot 1 is set, then loads the key stored for the feed in a mapping at slot 0 and reverts if it is zero. It hashes the quote under an EIP-712 domain, recovers the signer through the ecrecover precompile with all remaining gas (OpenZeppelin ECDSA.recover, which reverts on a zero result), compares it with the stored key and reverts on a mismatch, then calls the feed's 0xdfc0bca1 with the round, value and timestamp and logs the caller. Anyone may relay a quote. setSigner(feed, key) writes the mapping and emits SignerChanged; setPaused(bool) writes the flag; both revert unless the caller is the constant governance Safe 0xb4e2d787d612f93f0dd4607d19c8f1fae02dc8f6, a Safe 1.4.1 with threshold 2 of 3 owners and nonce 12. At the block the relay is not paused, and the six feeds pushed in the cited transaction hold keys 0xc11f6f8b2a4e718942fb7cb2d753f40f01491c0c or 0x3e7ae23248fc1ed6ac103f0707193cf1d9f927ca, both without code and with nonce 0 (off-chain signers). Feed 0x5411654537821a66f3b425a1d3c735be758e1020 stores this relay in slot 0 and its last update time in slot 3 (2026-08-24).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for keys with code: the code has one STATICCALL, to the ecrecover precompile, and no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the precompile call is made with GAS (all remaining gas), so EIP-8151's higher price alone does not break it; the cited push used 260,759 of a 343,194 gas limit.
- Ruled out: a closed path: paused() is false at the block, and the keys of the six feeds read are set; setPaused is callable only by the governance Safe, which is live (nonce 12).
- Ruled out: a proxy: the code holds no delegatecall and the tool reads it as not upgradeable; the dossier lists no copies.

### Questions

- What reads these feeds and what value rests on them? The feeds' code is unverified and the dossier names no dependents.
- Can the feeds be updated by any path other than this relay (their own governance functions)? Each feed stores this relay in slot 0, but their setters were not read.
- Who holds the two signer keys? Both have never sent a transaction; the action is addressed to the governance Safe, which can replace them.
- Why have pushes stopped since 2026-08-24 (the dossier's last call is block 25,822,747) while the relay is not paused?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
