---
id: contract-7eacb00e-rotate-signer-before-migrating
format: 2
title: Metapad quotes stall only on signer code that does not answer the check
status: candidate
severity: INFORMATIONAL
justification: Quotes stop if the key's account takes code that does not answer the contract-signature check; the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  project: metapad
  code: bytecode
  code_url: https://etherscan.io/address/0x7eacb00ecafaf8a1807095a565368da1e2b17b4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x964b2206c00de2322ea68d161814ceb290f49191'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: If the signing key's account will take code, make its code answer the contract-signature check, or set a
  new quoteSigner first.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  slot: '6'
  is: '0x28f0853123d5d1efaed63d8036ee0d93291d69b4'
  says: the one signing key the contract trusts sits in storage slot 6 and is 0x28f085...69b4 at the block
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x28f0853123d5d1efaed63d8036ee0d93291d69b4'
  is: empty
  says: the signing key's account holds no code today, so quotes verify by plain signature recovery
  for:
  - what
- id: signer-nonce
  nonce: '0x28f0853123d5d1efaed63d8036ee0d93291d69b4'
  is: 0
  says: the signing key has never sent a transaction; it signs from off chain
  for:
  - notes
- id: owner-call
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  fn: owner()(address)
  is: '0x964b2206c00de2322ea68d161814ceb290f49191'
  says: the contract's owner, the only account that can replace the signing key, is 0x964b2206...9191 at the block
  for:
  - what
- id: owner-code
  code: '0x964b2206c00de2322ea68d161814ceb290f49191'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, which EIP-8151 keeps working, so rotation stays available
  for:
  - notes
- id: owner-nonce
  nonce: '0x964b2206c00de2322ea68d161814ceb290f49191'
  is: 26
  says: the owner's account is active (26 transactions), so the rotation path is live
  for:
  - notes
- id: setter-gate
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  fn: setQuoteSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  says: 'an account other than the owner cannot replace the signing key: the setter reverts Unauthorized'
  for:
  - action
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: 60015afa
  says: the recovery precompile is called with all remaining gas, not a fixed 3,000
  for:
  - evidence-1
  - what
- id: erc1271-branch
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: 630b135d3f
  says: the bytecode contains a standard contract-signature check twice (selector and magic 0x1626ba7e, encoded
    shifted one bit)
  for:
  - justification
  - what
- id: entry-dispatch
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: 631e7630ce14610aba
  says: the signed quote entry (selector 0x1e7630ce) exists in the dispatch table
  for:
  - evidence-1
  - what
- id: twin-dispatch
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: 633e8aed6714610808
  says: a second deployment entry (selector 0x3e8aed67) exists in the dispatch table
  for:
  - what
- id: expiry-call
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  data: '0x1e7630ce00000000000000000000000000000000000000000000000000000000000000a0383fb6fa9b4dad7c044fdbf09443b7c96a5ccade0c3e8286799c1457eddc043c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aa8d78a00000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000de53386f0740de856c64600f39ca7a1de34e3df800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000deb7d5b0afe48000000000000000000000000000000000000000000037790968dc8efffd100000000000000000000000000000000000000000000000295be96e640669720000000000000000000000000000000000000000000000000a56fa5b99019a5c80000000000000000000000000000000000000000000000000000000000000000000007456c797369756d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004184bfe3797a2359e03c86b044327c24c8ca40687cb5a3de71dc7cd95e052f3eaa46140f541b3ffc1de8358f574c427676f8a69424d19dfa46cc5736a25423841c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xde53386f0740de856c64600f39ca7a1de34e3df8'
  reverts_with: '0x8727a7f9'
  says: 'replaying a real quote at the block reverts QuoteExpired: the deadline is checked against the block time
    before the signature is read'
  for:
  - what
- id: twin-exec
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  data: '0x3e8aed6700000000000000000000000000000000000000000000000000000000000000a0383fb6fa9b4dad7c044fdbf09443b7c96a5ccade0c3e8286799c1457eddc043c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aa8d78a00000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000dead6c64600f39ca7a1de34e3df800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000deb7d5b0afe48000000000000000000000000000000000000000000037790968dc8efffd100000000000000000000000000000000000000000000000295be96e640669720000000000000000000000000000000000000000000000000a56fa5b99019a5c80000000000000000000000000000000000000000000000000000000000000000000007456c797369756d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004184bfe3797a2359e03c86b044327c24c8ca40687cb5a3de71dc7cd95e052f3eaa46140f541b3ffc1de8358f574c427676f8a69424d19dfa46cc5736a25423841c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: '0x00000000000000000000000098b8cb4c75f163e91c345e575ea45afc190f60aa'
  says: the second entry deployed a launchpad for a fresh address with zero value and no signature, returning its
    address
  for:
  - what
- id: count-call
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  fn: launchpadCount()(uint256)
  is: 3
  says: three launchpads had been started through this contract at the block
  for:
  - notes
- id: tx1
  tx: '0x04e4fd5155a303ac735cab2c3121ee823a276d9ee7005409bf9fc5174be418e3'
  to: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  ok: true
  says: a real quote call to this contract succeeded (block 25,980,675)
  for:
  - evidence-2
  - what
- id: tx2
  tx: '0xf43dafa15bce1921c32cf034645450ac8169049556bc9f33114632f0ced7ffb7'
  to: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  ok: true
  says: a second real quote call to this contract succeeded (block 25,980,598)
  for:
  - evidence-2
- id: metapad-name
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007eacb00ecafaf8a1807095a565368da1e2b17b4d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000074d65746170616400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-712 domain view answers name "Metapad" (4d657461706164), version "1", chainId 1, this contract:
    the project names itself on chain'
  for:
  - project
- id: clone-target
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: 000000000000000000000000b0a0bed0a7977c3f26c3b3398dfcfb673d26537b
  says: the deployed launchpads are minimal clones of the account implementation 0xb0A0bED0...37b
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  is: 0
  says: the contract holds no ether at the block
  for:
  - notes
- id: slot6-read
  bytecode: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  has: '600654'
  says: the code loads storage slot 6 (the signing key) in the quote entry, beside the quoteSigner getter
  for:
  - evidence-1
  - evidence-2
  - what
- id: erc1271-live
  call: '0x7eacb00ecafaf8a1807095a565368da1e2b17b4d'
  data: '0x1e7630ce00000000000000000000000000000000000000000000000000000000000000a0383fb6fa9b4dad7c044fdbf09443b7c96a5ccade0c3e8286799c1457eddc043d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000de53386f0740de856c64600f39ca7a1de34e3df800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000deb7d5b0afe48000000000000000000000000000000000000000000037790968dc8efffd100000000000000000000000000000000000000000000000295be96e640669720000000000000000000000000000000000000000000000000a56fa5b99019a5c80000000000000000000000000000000000000000000000000000000000000000000007456c797369756d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004184bfe3797a2359e03c86b044327c24c8ca40687cb5a3de71dc7cd95e052f3eaa46140f541b3ffc1de8358f574c427676f8a69424d19dfa46cc5736a25423841c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xde53386f0740de856c64600f39ca7a1de34e3df8'
  override:
    '0x28f0853123d5d1efaed63d8036ee0d93291d69b4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x000000000000000000000000f05a9dc4542fc2c54f05e071fac747f91b7b37ca'
  says: the same signed quote with the stored signer given code that answers the contract-signature check succeeds
    and returns the launchpad address
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7eacb00e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Metapad launchpad (bytecode evidence, 5,776-byte runtime; card stays a candidate): the signed
    quote entry checks the quote signature against the one key stored at slot 6 (0x28f085...69b4, a nonce-0 EOA),
    replaceable only by the owner-gated setQuoteSigner (owner 0x964b2206..., live, EIP-7702-delegated), and a twin
    entry deploys the same launchpad with no signature, so users keep an unsigned path. Re-rated LOW to INFORMATIONAL:
    PQ-17 migration notice, corrected while settling — the bytecode''s contract-signature branch is live: when the
    key''s account holds code, the check asks that code (magic 0x1626ba7e, stored shifted one bit, compared as a
    full word) and accepts a matching answer; an executed probe with such code at the key runs the same quote end
    to end and returns the launchpad address (check erc1271-live, deadline and salt patched to live values), while
    other answer shapes revert InvalidQuote. So quotes stall only if the key''s account takes code that does not
    answer the check — a migration notice narrower than first drafted (the author''s simulations returned the magic
    right-aligned and wrongly showed refusal; the card check rejected the original card as false, the reader moved
    refute.json aside, corrected the draft, added the probe, and answered the open question with it). The first
    refuter had agreed with the original draft; the correction is the reader''s. Open question kept: who holds the
    signing key (the chain cannot say). Author''s 20 checks and the refuter''s 23 re-ran through the gateway.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold at the block: the card's ERC-1271 probe re-run returns the recorded launchpad address, a non-answering stub at the signer reverts, owner setQuoteSigner succeeds; bytecode and storage reads match; no duplicate."
  claims: "87bf2eeb9ab03af95e8e72edd409f023234458f206bceaa6843982e59c8e7849"
related: []
---

## What happens

A user starts a launchpad here by presenting a signed quote checked against one stored signing key. Quotes stop only if that key's account takes code that does not answer the contract-signature check; answering code keeps the path working. The same deployment is also open without any signature.

## Evidence

- The quote entry point recovers each signature and compares it with the one key the contract stores; the recovery precompile gets all remaining gas. [The contract's code page](https://etherscan.io/address/0x7eacb00ecafaf8a1807095a565368da1e2b17b4d#code).
- Two real quote calls on 15 September 2026 recovered the stored key and each deployed a launchpad. [First one](https://etherscan.io/tx/0x04e4fd5155a303ac735cab2c3121ee823a276d9ee7005409bf9fc5174be418e3).

## Reviewer notes

### Mechanism

The quote entry (selector 0x1e7630ce) takes a payload blob, a salt, a deadline and a 65-byte signature. It reverts QuoteExpired once the block time is past the deadline, builds the EIP-712 message with QUOTE_TYPEHASH 0x9a011ec8... under the domain named "Metapad" (version "1"), recovers the signature at the precompile with all remaining gas, and requires the recovered address to equal the address at storage slot 6, else InvalidQuote. Slot 6 is quoteSigner(); only setQuoteSigner(address) writes it, which requires the caller to be the owner (else Unauthorized), refuses the zero address and stores the new key. On success the entry deploys an EIP-1167 clone of 0xb0A0bED0... with CREATE2 over a salt bound to the caller, calls 0x1f826287 on the clone with the quote payload, and raises launchpadCount. A second entry (0x3e8aed67) does the same deployment with no signature check, asking only the launchpadFee (zero at the block); a call from a fresh address with zero value returned a launchpad address. When the signing key's account holds code, the check asks that code instead of the precompile (the branch at 0x112a, magic 0x1626ba7e stored shifted one bit) and accepts a full-word magic answer; an executed probe with such code at the key returns a launchpad address. The owner is 0x964b2206..., a live EIP-7702-delegated account (nonce 26); the signing key 0x28f085... is an externally owned account that has never sent a transaction (nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: the precompile is called with all remaining gas, so no 3,000-gas failure is coded in.
- Ruled out: A signature checked after the fact: the quote is verified inside the same call that deploys; nothing re-checks it later.
- Ruled out: The study's third traced transaction calls 0xdb9b1e94..., not this address; only the two 0x1e7630ce transactions reach this contract.
- Ruled out: The owner being unable to rotate: the gate checks only the caller, and the owner is a live EIP-7702-delegated account (nonce 26).
- Ruled out: A proxy or upgrade path: implementation() returns a constant; the code is standalone and not upgradeable.
- Ruled out: A dead signing key: it has never sent a transaction, and the signed path took real quotes on 15 September 2026.
- Ruled out: A signer whose new code answers the contract-signature check: an executed probe shows the same quote succeeding with such code at the key, so the refusal is narrower than first written.

### Questions

- Who holds the signing key 0x28f085...69b4: the chain cannot say (it has never sent a transaction); the reader may know the operator behind it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
