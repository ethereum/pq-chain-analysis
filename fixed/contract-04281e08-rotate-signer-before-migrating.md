---
id: contract-04281e08-rotate-signer-before-migrating
format: 2
title: Pack-opening signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Pack opening stops if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  code: bytecode
  code_url: https://etherscan.io/address/0x04281e08fe7ec58755c57fdf0bd9a1e97532b587#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new pack auth signer with the owner's setter before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 5b6001600160a01b031614613dda5760405162461bcd60e51b8152602060048201526011602482015270092dcecc2d8d2c840e0c2c6d640c2eae8d607b1b
  says: the recovered address is compared with the stored signer; a mismatch reverts 'Invalid pack auth'
  for:
  - evidence-1
  - justification
  - what
- id: domain
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 43726561746f72507972616d696452616365436f6e74726f6c6c65723a7061636b2d61757468
  says: the signed message names 'CreatorPyramidRaceController:pack-auth'
  for:
  - evidence-1
- id: no1271
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call in the code
  for:
  - what
- id: signer
  storage: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  slot: 11
  is: '0x6df4132b066974d5c52cc9ce880524b23915178d'
  says: the stored pack auth signer at the block
  for:
  - what
- id: signer-code
  code: '0x6df4132b066974d5c52cc9ce880524b23915178d'
  is: empty
  says: the signer is an account without code
  for:
  - notes
- id: setter
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 5b600b80546001600160a01b0319166001600160a01b0383169081179091556040
  says: the setter writes the new signer address into slot 11
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 5b612b6961372a565b6001600160a01b038116612bbf57
  says: the setter first runs the onlyOwner check and refuses the zero address
  for:
  - action
  - what
- id: setter-live
  call: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  data: '0x7f30c216000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  is: 0x
  says: the owner can call the signer setter at the block
  for:
  - action
  - evidence-2
  - justification
- id: setter-refused
  call: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  data: '0x7f30c216000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - notes
- id: owner
  call: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  fn: owner()(address)
  is: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
- id: locked
  call: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  fn: configLocked()(bool)
  is: 'true'
  says: the configuration is locked at the block
  for:
  - evidence-2
- id: halted-code
  bytecode: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  has: 5b600f54610100900460ff16156138245760405162461bcd60e51b815260206004820152600c60248201526b141858dadcc81a185b1d195960a21b
  says: the pack functions revert 'Packs halted' when the second byte of slot 15 is set
  for:
  - what
- id: halted-slot
  storage: '0x04281e08fe7ec58755c57fdf0bd9a1e97532b587'
  slot: 15
  is: '0x0000000000000000000000000000000000000000000000000000000000010000'
  says: slot 15's 'Packs halted' byte is zero; only the config-lock byte is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-04281e08, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17, pack authorisations checked by ecrecover against one stored signer
    that the owner Safe (2-of-2) can replace. Bytecode evidence, stays a candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode ecrecover vs stored signer, 'Invalid pack auth'; owner Safe 2-of-2 setter passes despite lock; state stated: signer set, packs not halted"
  claims: "4e9919d3d8fd1a1062b1a4d3e9f674fc345ae28b6fdd2007947f7e1f8d3feb42"
related: []
---

## What happens

This pack contract opens packs with an ECDSA authorization from one stored signer key, which the owner can replace. If that signer's account takes real code, its signatures stop recovering and packs cannot open; an EIP-7702 delegation keeps working. The signer is set and packs are not halted.

## Evidence

- The [contract code](https://etherscan.io/address/0x04281e08fe7ec58755c57fdf0bd9a1e97532b587#code) recovers the authorization with ecrecover and reverts "Invalid pack auth" unless it matches the stored signer.
- The owner, a 2-of-2 [Safe](https://etherscan.io/address/0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee), can replace the signer even though the configuration is locked.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. The pack functions (selectors 0xa4bd0e1a and 0x26de2dcc) build an EIP-191 hash under the domain 'CreatorPyramidRaceController:pack-auth', revert 'Pack auth signer unset' if slot 11 is zero, recover the signature through OpenZeppelin ECDSA (staticcall to precompile 1 with all gas, offset 0x45b9), and compare the result with slot 11 (offset 0x3d39 loads it, 0x3d9a compares), reverting 'Invalid pack auth' on a mismatch. There is no ERC-1271 branch. Slot 11 holds 0x6df4132b066974d5c52cc9ce880524b23915178d, an account without code that has never sent a transaction. Selector 0x7f30c216 (offset 0x2b61) calls the onlyOwner check (0x372a: slot 0 == caller), refuses the zero address and writes slot 11; it does not read the config lock. The owner in slot 0 is a Safe 1.4.1 with threshold 2 of 2 owners; an eth_call of the setter from it succeeds at the block. Slot 15 is 0x010000: the config-lock byte is set, the 'Packs halted' byte (read at 0x37dd) is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the ecrecover staticcall forwards all gas (GAS before STATICCALL at 0x45ce), so nothing breaks with nobody migrating.
- Ruled out: The setter being frozen by lockConfig: an eth_call from the owner Safe at the block returns without revert, and the setter's code reads no lock flag.
- Ruled out: The owner Safe's own owners sign with ECDSA; that is a separate wallet concern, not this contract's signer.
- Ruled out: Copies and proxies: the dossier lists no copies, no proxies and no dependents; the address is used directly (22 transactions in 90 days in the dossier, sent through a Safe calling selector 0x638487b5).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
