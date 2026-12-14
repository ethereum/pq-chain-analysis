---
id: contract-58050d82-rotate-signer-before-migrating
format: 2
title: Its 0x orders fail if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one signer key moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58050d82a0448617e419302223796b2307156741'
  code: bytecode
  code_url: https://etherscan.io/address/0x58050d82a0448617e419302223796b2307156741#code
  copies: 2
  family: 517b97301ceaad6cf6c257cb970e5e34
  upgradeable: 'no'
  admin: '0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x58050d82a0448617e419302223796b2307156741'
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code has the isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - justification
  - what
- id: selset
  selector: '0x58050d82a0448617e419302223796b2307156741'
  fn: setSigner(address)
  says: the runtime code has the setSigner(address) selector
  for:
  - evidence-3
- id: bytes-invalid
  bytecode: '0x58050d82a0448617e419302223796b2307156741'
  has: 494e56414c49445f5349474e4154555245
  says: the runtime code holds the text INVALID_SIGNATURE
  for:
  - evidence-1
- id: signer
  call: '0x58050d82a0448617e419302223796b2307156741'
  fn: signer()(address)
  is: '0x11259300560b2b56c9fddc0f9d4e318058c58444'
  says: signer() returns 0x11259300560b2b56c9fddc0f9d4e318058c58444
  for:
  - justification
  - what
- id: signereoa
  code: '0x11259300560b2b56c9fddc0f9d4e318058c58444'
  is: empty
  says: the signer address 0x11259300560b2b56c9fddc0f9d4e318058c58444 has no code
  for:
  - what
- id: valid2020
  call: '0x58050d82a0448617e419302223796b2307156741'
  data: '0x1626ba7e5ce51f36a0b64d2c6482c9901ee6bed2e23ac78b4b4eeff0b6dc6509dc80c4be000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411b0f77b109cc96cb90214b5523a4f2d8b7d87e4130a0d7803ec52b1d43e865198d0a862767cb950ec98b3b4ee55f08df88c0a8834615bf7214008ca997e1d3176d00000000000000000000000000000000000000000000000000000000000000'
  is: '0xb067138100000000000000000000000000000000000000000000000000000000'
  says: isValidSignature returns 0xb0671381 for the hash and signature of the order filled in 0x70114f6b… (December
    2020)
  for:
  - evidence-1
  - evidence-2
  - what
- id: junk
  call: '0x58050d82a0448617e419302223796b2307156741'
  data: '0x1626ba7e5ce51f36a0b64d2c6482c9901ee6bed2e23ac78b4b4eeff0b6dc6509dc80c4be000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411b1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNATURE
  says: isValidSignature reverts with INVALID_SIGNATURE for a junk signature over the same hash
  for:
  - evidence-1
  - justification
  - what
- id: order
  call: '0x080bf510fcbf18b91105470639e9561022937712'
  data: '0xc75e0a81000000000000000000000000000000000000000000000000000000000000002000000000000000000000000058050d82a0448617e419302223796b2307156741000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001d5ca2bee8058300000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005fc8adcc0000000000000000000000000000000000000000000000000000017627e33e7d000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000024f47261b0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024f47261b0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000055ce51f36a0b64d2c6482c9901ee6bed2e23ac78b4b4eeff0b6dc6509dc80c4be00000000000000000000000000000000000000000000000000000000004c4b40'
  says: getOrderInfo for an order with this address as maker returns status 5 (fully filled), its hash and 5,000,000
    filled
  for:
  - evidence-2
  - what
- id: fill2020
  tx: '0x70114f6bfe81b78ab1d7dc57adafbc0aba1c1265b8cbb2a5a7122fe711cee12b'
  to: '0x080bf510fcbf18b91105470639e9561022937712'
  ok: true
  says: the transaction to the 0x Exchange 0x080bf510fcbf18b91105470639e9561022937712 succeeded
  for:
  - evidence-2
  - what
- id: rotate
  call: '0x58050d82a0448617e419302223796b2307156741'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e'
  is: 0x
  says: setSigner(0x000000000000000000000000000000000000dEaD) called from 0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e
    does not revert
  for:
  - action
  - evidence-3
  - justification
- id: notadmin
  call: '0x58050d82a0448617e419302223796b2307156741'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x11259300560b2b56c9fddc0f9d4e318058c58444'
  reverts_with: onlyAdmin
  says: setSigner called from the signer 0x11259300560b2b56c9fddc0f9d4e318058c58444 reverts with onlyAdmin
  for:
  - action
- id: admin
  call: '0x58050d82a0448617e419302223796b2307156741'
  fn: admin()(address)
  is: '0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e'
  says: admin() returns 0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e
  for:
  - action
  - evidence-3
- id: admineoa
  code: '0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e'
  is: empty
  says: the admin address 0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e has no code
  for:
  - evidence-3
- id: idle
  logs: '0x080bf510fcbf18b91105470639e9561022937712'
  topic: '0x0bcc4c97732e47d9946f229edb95f5b6323f601300e4690de719993f3c371129'
  topics:
  - '0x00000000000000000000000058050d82a0448617e419302223796b2307156741'
  from: 26437000
  count: 0
  says: the 0x Exchange emitted no Fill log with maker 0x58050d82a0448617e419302223796b2307156741 in blocks 26,437,000
    to 26,438,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58050d82, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the only check reads seven hours of Fill logs, not 90 days, and reverted fills or direct
    calls leave no Fill; drop the sentence (activity is shown in the header) or back it with a read covering the
    90 days (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: isValidSignature trusts one stored ECDSA signer
    that the 0x v2 Exchange relies on; the admin can replace it with setSigner. Refuter''s one objection (dormancy
    wording) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e942c1bf610259d40cc13ec1aa0839c1e280a76d12c5795615fee66964033f86"
related: []
---

## What happens

It is the maker of orders on the 0x v2 Exchange, which asks its isValidSignature whether an order is signed. It accepts one stored ECDSA key, so if that account takes real code, orders stop validating; an EIP-7702 delegation keeps working. Records show no calls in 90 days, no fills in 2,000 blocks.

## Evidence

- [The bytecode](https://etherscan.io/address/0x58050d82a0448617e419302223796b2307156741#code) answers isValidSignature only for a signature of its stored signer and reverts INVALID_SIGNATURE otherwise.
- A [fill on the 0x Exchange](https://etherscan.io/tx/0x70114f6bfe81b78ab1d7dc57adafbc0aba1c1265b8cbb2a5a7122fe711cee12b) used an order of this maker whose signature the current signer made.
- The [admin](https://etherscan.io/address/0xa724bd2c9883a3ec1fc7c7a953b8ce3012393b9e), an account without code, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (selector 0x1626ba7e) requires a stored signer that is not zero and a signature of at least 65 bytes, recovers an address with ecrecover and requires it to equal the stored signer (revert INVALID_SIGNATURE), then returns 0xb0671381, the legacy 0x wallet magic value. The 0x v2 Exchange 0x080bf510fcbf18b91105470639e9561022937712 calls it for orders whose maker is this contract and whose signature type is Wallet. setSigner (0x6c19e783) is onlyAdmin and overwrites the signer; transferAdmin and claimAdmin move the admin role. Other functions (withdrawToken, withdrawEth, withdrawWethByEth for the withdrawer; a call function for operators restricted to a call-to group) take no signature. One key is on the signed path: the signer 0x11259300560b2b56c9fddc0f9d4e318058c58444.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the decompiled isValidSignature only compares the ecrecover result with the stored signer; nothing calls the signer.
- Ruled out: an unset key: the signer is 0x11259300560b2b56c9fddc0f9d4e318058c58444, the code requires a non-zero signer, and a junk signature reverts INVALID_SIGNATURE.
- Ruled out: a closed path: the stored signer still validates a December 2020 order signature at the block, and the admin's setSigner call succeeds in a simulation; no recent fill: no Fill log for this maker in the 2,000 blocks to the block.
- Ruled out: a rated issue: nothing fails under the change unless the signer key holder moves to real code; no fixed gas amount was seen and the dossier lists no replays.
- Ruled out: the old note's addOperator and removeOperator: operators are allowed callers of the call function, not signature keys.

### Questions

- The code is unverified and was judged from a decompiler's reading; a second reading should confirm that isValidSignature has no other branch.
- Can the operator contracts 0x6d6761e7b5a644cab1b7002fb097749604a2549e and 0x746c84b3414a97fe000c044beea05daa31be4b02 approve orders for this maker through the 0x Exchange in its call-to group (preSign) without the signer key? Not tested.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
