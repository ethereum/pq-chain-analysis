---
id: llamab2e-480f3caf-rotate-signer-before-migrating
format: 2
title: "LlamaB2E: no more signed burns once its signer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Burning a token here needs the signer's signature, and nobody can replace the signer; users keep their tokens."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  name: LlamaB2E
  code: verified
  code_url: https://etherscan.io/address/0x480f3caff1ba1476c3ca02f4bb7028c1129208b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000000000ffe8b47b3e2130213b802212439497'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Deploy a new contract, with an owner that can act, before the signer's account moves to real code."
evidence_level: source
checks:
- id: recover
  source: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  file: src/LlamaB2E.sol
  line: 83
  has: address recovered = ECDSA.recover(message, signature);
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  file: src/LlamaB2E.sol
  line: 86
  has: if (recovered != signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  file: src/LlamaB2E.sol
  line: 73
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x480f3caff1ba1476c3ca02f4bb7028c1129208b2'
  fn: signer()(address)
  is: '0x0475bde21713376928b80d1219ec11e0ea985073'
  says: The signer it keeps in storage is 0x0475bde21713376928b80d1219ec11e0ea985073 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0475bde21713376928b80d1219ec11e0ea985073'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-now
  call: "0x480f3caff1ba1476c3ca02f4bb7028c1129208b2"
  fn: "owner()(address)"
  is: "0x0000000000ffe8b47b3e2130213b802212439497"
  says: "the owner is the public ImmutableCreate2Factory"
  for: [what, justification, evidence-2, notes]
- id: factory-only
  source: "0x0000000000ffe8b47b3e2130213b802212439497"
  file: "ImmutableCreate2Factory.sol"
  line: 34
  has: "function safeCreate2("
  says: "that contract only deploys new contracts; none of its functions calls another contract"
  for: [what, justification, notes]
- id: user-burns
  source: "0x480f3caff1ba1476c3ca02f4bb7028c1129208b2"
  file: "LlamaB2E.sol"
  line: 49
  has: "transferFrom(msg.sender, burnAddress, tokenID)"
  says: "the user burns its own token, so a refusal leaves the token with the user"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _checkSignature (src/LlamaB2E.sol:83-86) compares ECDSA.recover with the stored signer, which onlyOwner updateSigner (line 73) can replace; the signer 0x0475\u20265073 has no code and no 1271 path exists."
  claims: "3de84714710079b5c12657edcffad12c45b975c2626a5db673c22eacbc06e094"
- who: "skylenet:T-01a2c06e-142a-77b0-b217-b1805477a5da, GLM"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran clean: burn accepts only the stored signer's recovery, the factory owner has no call path to updateSigner, and the user sends the signed burn, so the key cannot vouch or be replaced."
  claims: "af2c779ec8670ed0bb01ae8ae9ce22a10fb190894631d0f12c34981d0e3e9b49"
related: []
---

## What happens

LlamaB2E lets a user burn a token only with an ECDSA signature from one stored signer. If the signer's account takes real code, burns are refused. Nobody can name another signer: the owner is a public deployment contract that can't call updateSigner. Users keep their tokens.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x480f3caff1ba1476c3ca02f4bb7028c1129208b2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x480f3caff1ba1476c3ca02f4bb7028c1129208b2#code) changes the signer; only the owner can call it, and the owner is the [ImmutableCreate2Factory](https://etherscan.io/address/0x0000000000ffe8b47b3e2130213b802212439497#code).
- The signer at the block is [0x0475…5073](https://etherscan.io/address/0x0475bde21713376928b80d1219ec11e0ea985073), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (src/LlamaB2E.sol, line 80) recovers a signer on line 83 and tests it on line 86 against the signer it keeps in storage (signer() returns 0x0475bde21713376928b80d1219ec11e0ea985073). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (src/LlamaB2E.sol, line 73) writes it, but only the owner may call it, and the owner is the factory that deployed the contract, which has no function that calls another contract. The user sends burn (line 43) with the signature, so the signer's code never runs to vouch: unfixed third-party (patterns.md, PQ-17). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: from fixed/ to triage/: the owner can't call the setter, so no direct call replaces the signer (#6132).
