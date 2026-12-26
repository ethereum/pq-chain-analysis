---
id: wooonen-eb4fe1b6-fixed-signer
format: 2
title: 'Wooonen: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  name: Wooonen
  code: verified
  code_url: https://etherscan.io/address/0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x671b0f312a23debed6519a758eb7b9f248c94485'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  file: wooonen.sol
  line: 48
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid signer");
  says: whiteMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  file: wooonen.sol
  line: 34
  has: cSigner = 0x97591D4C59b35b7A3842735c5C3E3D131aB32251;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  fn: cSigner()(address)
  is: '0x97591d4c59b35b7a3842735c5c3e3d131ab32251'
  says: A signer fixed at deployment is 0x97591d4c59b35b7a3842735c5c3e3d131ab32251 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x97591d4c59b35b7a3842735c5c3e3d131ab32251'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4'
  file: 'wooonen.sol'
  line: 47
  has: 'bytes32 digest = sha256(abi.encodePacked(msg.sender, num.toString()));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "3ccbb8ac2f8f97bbf4339b659d5243ac79bdf75f02dd08c38554ffaaca2a4326"
related: []
---

## What happens

Wooonen accepts a call to whiteMint only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [whiteMint](https://etherscan.io/address/0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xeb4fe1b6149cc53362f2012e1c215731fe3fcdc4#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x9759…2251](https://etherscan.io/address/0x97591d4c59b35b7a3842735c5c3e3d131ab32251), an account without code.

## Reviewer notes

### Mechanism

whiteMint (wooonen.sol, line 42) recovers a signer on line 48 and tests it on line 48 against a signer fixed at deployment (cSigner() returns 0x97591d4c59b35b7a3842735c5c3e3d131ab32251). Neither isValidSignature selector is in the code, so that account is never asked. cSigner is written on line 34 of wooonen.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2023-08-26, recovering 0x9759…2251; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
