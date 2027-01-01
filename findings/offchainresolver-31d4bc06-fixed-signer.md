---
id: offchainresolver-31d4bc06-fixed-signer
format: 2
title: ENS offchain resolver stops if its gateway signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, name users lose the lookup and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d4bc0685844232aae3507180b729620a98cb25'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code
  copies: 7
  family: '4279b86c2b7557ff80226f08abfcc250'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the gateway signing key free of real code, or deploy a new resolver with another signer before that
  key migrates.
evidence_level: source
checks:
- id: check
  source: '0x31d4bc0685844232aae3507180b729620a98cb25'
  file: contracts/OffchainResolver.sol
  lines:
  - 57
  - 61
  has: signers[signer]
  says: resolveWithProof requires the recovered signer to be in the signers set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x31d4bc0685844232aae3507180b729620a98cb25'
  file: contracts/OffchainResolver.sol
  lines:
  - 23
  - 27
  has: signers[_signers[i]] = true;
  says: the signers set is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x31d4bc0685844232aae3507180b729620a98cb25'
  file: contracts/SignatureVerifier.sol
  line: 29
  has: ECDSA.recover(
  says: the signer is recovered with ECDSA
  for:
  - justification
  - what
- id: url
  call: '0x31d4bc0685844232aae3507180b729620a98cb25'
  fn: url()(string)
  is: https://www.exe.ai/api/ens/lookup/{sender}/{data}.json
  says: the resolver sends lookups to this gateway
  for:
  - what
- id: newsigners
  logs: '0x31d4bc0685844232aae3507180b729620a98cb25'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 24646563
  to: 24646563
  has: 80f3c988b995cbfeeb2ce3d551acca592d76aafe
  says: the deployment's NewSigners event names 0x80f3c988 as the signer
  for:
  - what
- id: is-signer
  call: '0x31d4bc0685844232aae3507180b729620a98cb25'
  fn: signers(address)(bool)
  args:
  - '0x80f3c988b995cbfeeb2ce3d551acca592d76aafe'
  is: 'true'
  says: 0x80f3c988 is in the signer set at the block
  for:
  - what
- id: signer-code
  code: '0x80f3c988b995cbfeeb2ce3d551acca592d76aafe'
  is: empty
  says: the signer is a plain account
  for:
  - what
- id: "who-sends"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/OffchainResolver.sol"
  line: 57
  has: "function resolveWithProof(bytes calldata response, bytes calldata extraData) external view returns(bytes memory) {"
  says: "anyone who looks a name up brings the gateway's signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-31d4bc06, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENS OffchainResolver (verified): accepts a gateway answer only if signed by a key in its signer
    set, written only in the constructor; the deployment''s NewSigners event names one signer, 0x80f3c988 (plain,
    nonce 0; signers() true at the block). Re-rated from MEDIUM to INFORMATIONAL PQ-17. Reader addition: the signer
    and its checks (the author had left it a question). Holds nothing. Stays a candidate (which names use it). The
    refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers is written only in the constructor (OffchainResolver.sol:23-28), resolveWithProof requires an ECDSA-recovered signer in it, and 0x80f3c988 is a set, codeless signer"
  claims: "5bd1d4035c430185d0548588209c2a2138c1c03c855c5dcb926d668e7668fd35"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "cea475c6f24c8c81ae8046789241147451acdfb44d75e012f3a88d68b563c94f"
related: []
---

## What happens

This ENS resolver accepts an answer from an offchain gateway only if a key in its signer set signed it. The set is written once, at deployment; its signer is a plain account. If that takes real code, answers stop verifying and name users can't make it vouch; a 7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code) accepts a gateway answer only from a signer the constructor stored.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol 41-52) reverts with OffchainLookup pointing clients to the gateway URL. resolveWithProof (57-63) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover over the request and result hash (SignatureVerifier.sol 94-102) and then requires signers[signer]. The signers mapping is written only in the constructor (23-29); the contract has no setter, owner or upgrade path. The contract holds no value; resolution is a view call. The deployment (tx 0x33a15b1e08fbd30b0c0cfa93e22826d910a96840515bdd19b8f745107f2537ec, block 24,646,563) emitted NewSigners([0x80f3c988b995cbfeeb2ce3d551acca592d76aafe]); signers(0x80f3c988) is true and the account has no code and nonce 0 at the block. Amended text: name users need the key's signature and lose the lookup when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify uses ECDSA.recover only (SignatureVerifier.sol 97).
- Ruled out: a setter or upgrade: the source has none, and the tool read no proxy slot and no owner().
- No ENS name uses this resolver up to the block: no NewResolver event of the ENS registry names it since block 15,000,000. A name can still be set to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
