---
id: contract-4c511578-rotate-signer-before-migrating
format: 2
title: Signed checks fail if this verifier's signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can install a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new signer with proposeSigner and activateSigner before the current signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  fn: authorizedSigner()(address)
  is: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  says: the stored signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  min: 5000000
  says: the signer has sent over 5,000,000 transactions
  for:
  - evidence-2
- id: pass
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 600c54169160085493600954956040519a610db3
  says: the stored signer (slot 12) is loaded with slots 8 and 9 into the request sent to the verifier
  for:
  - evidence-1
  - what
- id: call4
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 50600480546040516358e3124760e11b
  says: a type-1 request calls 0xb1c6248e on the verifier stored in slot 4
  for:
  - evidence-1
  - what
- id: call6
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 5b6006546040516358e3124760e11b
  says: a type-2 request calls 0xb1c6248e on the verifier stored in slot 6
  for:
  - what
- id: v4slot
  storage: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  slot: '0x4'
  is: '0x000000000000000000000000a96161352b656ba90a6c90c1c002ba4949147926'
  says: slot 4 holds the type-1 verifier
  for:
  - evidence-1
- id: v4rec
  bytecode: '0xa96161352b656ba90a6c90c1c002ba4949147926'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f5284601c52603c5f20611e17565b5060
  says: the verifier hashes with the eth_sign prefix and recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: v4cmp
  bytecode: '0xa96161352b656ba90a6c90c1c002ba4949147926'
  has: 5b90506001600160a01b036103456115dd565b6001600160a01b03909216911614158261031456
  says: the recovered address is compared with the request word the signer is passed in
  for:
  - evidence-1
  - justification
  - what
- id: v4fail
  bytecode: '0xa96161352b656ba90a6c90c1c002ba4949147926'
  has: 5b5061032457602090604051908152f35b638baa579f60e01b5f5260045ffd
  says: a mismatch reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: v6rec
  bytecode: '0x10c9c98cac8c48a6a4d0ed28d1ee8536ee32412b'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f5284601c52603c5f20611864565b5060
  says: the type-2 verifier recovers the same way
  for:
  - what
- id: v6cmp
  bytecode: '0x10c9c98cac8c48a6a4d0ed28d1ee8536ee32412b'
  has: 5b508115610a1e575b50610a0f57602090604051908152f35b638baa579f60e01b5f5260045ffd
  says: the type-2 verifier reverts with InvalidSignature on a mismatch
  for:
  - what
- id: owner
  call: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  fn: owner()(address)
  is: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  says: the owner at the block
  for:
  - evidence-3
  - justification
- id: owner-eoa
  code: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: onlyowner
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 5b5f546001600160a01b0316330361063b5756
  says: the owner check reverts unless the caller is the owner in slot 0
  for:
  - action
  - evidence-3
- id: propose
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 610753611282565b80158015
  says: proposeSigner (0x3f8a2b2c) runs the owner check, then rejects a zero signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: activate
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: 6104b8611282565b600d54
  says: activateSigner (0x97326b4a) runs the owner check and reads the proposal in slot 13
  for:
  - action
  - evidence-3
  - justification
  - what
- id: activate-write
  bytecode: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  has: ffffffffff8160a01c16421061053057600c80546001600160a01b031981168417909155
  says: once the activation time has passed, activateSigner writes the proposed signer to slot 12
  for:
  - action
  - evidence-3
- id: delay
  storage: '0x4c511578f4cedb38261428a0084f7fa9e8506412'
  slot: '0xd'
  is: '0x0000000151800000000000000000000000000000000000000000000000000000'
  says: the proposal delay is 86,400 seconds (one day) and no proposal is pending
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c511578, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified contract that passes its stored signer 0xf70da978 to one of two verifiers (slots 4 and
    6), each requiring an ECDSA recovery to that signer, no ERC-1271; the owner installs a new signer with proposeSigner
    and activateSigner after a one-day delay. PQ-17 migration notice, INFORMATIONAL, candidate (bytecode evidence;
    who calls it and who holds the key stay open). Refuter agreed; it noted the card does not say what the signed
    request authorises, which stays among the open questions.'
- who: "reader-78"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check passes at the block; only the name, code and source lookups could not run (Blockscout HTTP 500, Sourcify 404 for unverified code)."
  claims: "a78eb636618d00903e3cec56731ed566dd3ff72154a6371c89205e58c577b0bd"
related: []
---

## What happens

It hands its stored signer to a verifier contract, which accepts a request only with an ECDSA signature from that signer. If that signer's account moves to real code, these checks stop passing until the owner installs a new signer after a one-day wait. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code) passes its stored signer to a [verifier](https://etherscan.io/address/0xa96161352b656ba90a6c90c1c002ba4949147926#code) that reverts unless an ECDSA signature recovers to it.
- The [signer](https://etherscan.io/address/0xf70da97812cb96acdf810712aa562db8dfa3dbef) is an account without code that has sent over 5,000,000 transactions.
- Only the [owner](https://etherscan.io/address/0x38cead400a1cec1cbb81827bdd923a54665e60e9), an account without code, can propose a new signer and activate it after a one-day wait.

## Reviewer notes

### Mechanism

Read from the runtime bytecode (unverified). The two view entry points (0x6e88abbe, 0x3604bdb1) check the depository and verifier code hashes, then build an 11-word request whose eighth word is authorizedSigner (slot 12), with slots 8 and 9, and call b1c6248e on the verifier in slot 4 (type 1) or slot 6 (type 2), forwarding all gas. Each verifier copies the request into a self-call (ce0080d3 / 33f85026), where authorizedSigner sits at calldata 0x124; it hashes with the eth_sign prefix, recovers with the ecrecover precompile (all gas), and reverts InvalidSignature (0x8baa579f) unless recovery succeeds and the result equals that word (and an address in the request). authorizedSigner changes only through proposeSigner (owner, new nonzero signer different from the current one, activation time = now + delay from slot 13, 86,400 s) and activateSigner (owner, after that time, writes slot 12); revokeSigner (owner) clears it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither verifier nor this contract contains selector 0x1626ba7e.
- Ruled out: a fixed gas amount: this contract's call to the verifier and the verifiers' ecrecover calls all pass GAS.
- Ruled out: a dead owner: owner() is an account without code with 26 transactions sent, so the rotation path is live; no signer proposal is pending at the block (slot 13 low bits zero).
- Ruled out: the second verifier (slot 6, 0x10c9c98c): it recovers with the same eth_sign prefix and compares to calldata 0x124, so it trusts the same signer.

### Questions

- Which contracts call this verifier, and is it in use? The depository at slot 2 (0x4cd00e38…) has its code hash pinned here but does not embed this address; only logs or traces would show callers.
- Who holds the signer key 0xf70da978…, an account with over 5,000,000 transactions sent and about 134.8 ETH at the block?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
