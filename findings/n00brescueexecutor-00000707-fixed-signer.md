---
id: n00brescueexecutor-00000707-fixed-signer
format: 2
title: 'n00bRescueExecutor: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, rescuers lose the rescue call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  name: n00bRescueExecutor
  code: verified
  code_url: https://etherscan.io/address/0x00000707fe2c9416baf1df3df986c31de293aef4#code
  copies: 2
  family: 98b1e27e9e9c5eeeb719b53042288955
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 286
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  file: n00bRescueExecutor.sol
  line: 52
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  file: n00bRescueExecutor.sol
  line: 27
  has: address public signer = 0x00000eC17b02b488F99A421B7d283f2630d5aec2;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  fn: signer()(address)
  is: '0x00000ec17b02b488f99a421b7d283f2630d5aec2'
  says: A signer fixed at deployment is 0x00000ec17b02b488f99a421b7d283f2630d5aec2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x00000ec17b02b488f99a421b7d283f2630d5aec2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xf729289471051613fa811423616fa77f1e2d65c85e2593616310c6ebaa92f4cb'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  file: 'n00bRescueExecutor.sol'
  line: 77
  has: 'require(verify(msg.sender, calls, nonce, expiry, signature), "Invalid signature");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  data: '0xe0ff95e600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Invalid signature"
  says: "a rescue call with a wrong signature stops at the signature"
  for: [notes]
- id: guard-1
  source: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  file: "n00bRescueExecutor.sol"
  lines: [76, 77]
  has: "require(block.timestamp <= expiry, \"Signature expired\");\n        require(verify(msg.sender, calls, nonce, expiry, signature), \"Invalid signature\");"
  says: "a deadline and the signature are all it tests"
  for: [notes]
- id: guard-2
  source: '0x00000707fe2c9416baf1df3df986c31de293aef4'
  file: "n00bRescueExecutor.sol"
  line: 75
  has: "uint256 nonce = nonces[msg.sender];"
  says: "the caller's own nonce goes into the signed data"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rescuers need the key's signature and lose the rescue call; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e0c3f2d3f16fe4f2fe8a1f914df31526576440fdaea896f447f8908a22471cb7"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "8d1af451d0404d28b705852415d9c9b3705d15353f97fe9716ae80801a59762d"
related: []
---

## What happens

n00bRescueExecutor checks an ECDSA signature in verify and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Rescuers can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [verify](https://etherscan.io/address/0x00000707fe2c9416baf1df3df986c31de293aef4#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x00000707fe2c9416baf1df3df986c31de293aef4#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x0000…aec2](https://etherscan.io/address/0x00000ec17b02b488f99a421b7d283f2630d5aec2), an account without code.

## Reviewer notes

### Mechanism

verify (n00bRescueExecutor.sol, line 43) recovers a signer on line 52 and tests it on line 52 against a signer fixed at deployment (signer() returns 0x00000ec17b02b488f99a421b7d283f2630d5aec2). Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 27 of n00bRescueExecutor.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Rescuers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: n00bRescueCall has no flag, window, cap, pause or owner. The signature covers the caller's next nonce and a deadline. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2026-11-17, recovering 0x0000…aec2; 286 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
