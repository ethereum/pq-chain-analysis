---
id: contract-d8682265-rotate-signer-before-migrating
format: 2
title: Price updates stop if too many RedStone oracle signer keys move to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key's account moves to real code; the key set is replaceable by the
  role holder first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  project: redstone-finance
  code: bytecode
  code_url: https://etherscan.io/address/0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d#code
  proxy_of: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6eb65da60aa3123fa63306b20cc95b9eb6b0707e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key whose account may take real code, through the registry's admin role, before it migrates.
evidence_level: bytecode
checks:
- id: minsigners
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: minSignersRequired()(uint256)
  is: 3
  says: the contract requires 3 signer matches to accept a price update
  for:
  - evidence-1
  - justification
  - what
- id: maxsigners
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: MAX_SIGNERS()(uint256)
  is: 10
  says: the signer set is capped at 10 keys
  for:
  - notes
- id: maxage
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: MAX_TIMESTAMP_AGE()(uint256)
  is: 600
  says: the freshness constant compiled into the code is 600 seconds
  for:
  - notes
- id: registryfn
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: roleRegistry()(address)
  is: '0xd93B38b0353C1A37fD1A7A833c637f7D82dC9ACc'
  says: the shared role registry this contract defers to
  for:
  - notes
- id: configslot
  storage: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  slot: '0'
  is: 55340232221128654908
  says: slot 0 packs the stored setting 60 and 3 required signers
  for:
  - notes
- id: sig1auth
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: true
  says: the first setup signer key is in the stored signer set
  for:
  - evidence-1
  - what
- id: sig2auth
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: true
  says: the second setup signer key is in the stored signer set
  for:
  - what
- id: sig3auth
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: true
  says: the third setup signer key is in the stored signer set
  for:
  - what
- id: sig4auth
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: true
  says: the fourth setup signer key is in the stored signer set
  for:
  - what
- id: sig5auth
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: true
  says: the fifth setup signer key is in the stored signer set
  for:
  - what
- id: sig1slot
  storage: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  slot: '0x8ec131c88bd0e5d128db87d5cd39566f4340e3e6d2dce912dbd143598656d7f2'
  is: 1
  says: the signer flag sits in the mapping slot the update path matches recovered addresses against
  for:
  - notes
- id: sig1code
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: the first signer key is an account with no code
  for:
  - what
- id: sig2code
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: the second signer key is an account with no code
  for:
  - what
- id: sig3code
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: the third signer key is an account with no code
  for:
  - what
- id: sig4code
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: the fourth signer key is an account with no code
  for:
  - what
- id: sig5code
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: the fifth signer key is an account with no code
  for:
  - what
- id: sig1nonce
  nonce: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: 0
  says: the first signer key has sent no transaction
  for:
  - what
- id: sig2nonce
  nonce: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: 0
  says: the second signer key has sent no transaction
  for:
  - what
- id: sig3nonce
  nonce: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: 0
  says: the third signer key has sent no transaction
  for:
  - what
- id: sig4nonce
  nonce: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: 0
  says: the fourth signer key has sent no transaction
  for:
  - what
- id: sig5nonce
  nonce: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: 0
  says: the fifth signer key has sent no transaction
  for:
  - what
- id: inittx
  tx: '0x9bed9534ffb5827c5253a89fb41d1a96d40ec55dfeeeccd9323cbcad05e6843d'
  ok: true
  says: the creation transaction that deployed and initialized the proxy succeeded
  for:
  - evidence-3
- id: addtx1
  tx: '0x8052f7b58c8a4edd8121042e7881a4ccaee3f43acc2b6746d018f63a8511a17e'
  to: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  ok: true
  says: the first signer key was added by a transaction to this proxy
  for:
  - evidence-3
  - what
- id: addtx2
  tx: '0x219312a0dffd0c5ee24aee2fd815f26eb16155d7ed518873b3ac15b8cebe3612'
  to: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  ok: true
  says: the second signer key was added by a transaction to this proxy
  for:
  - evidence-3
  - what
- id: addtx3
  tx: '0xcb5624a749a2f7979049be44c868bb846b581d55de1f674792830d75f0cd5bef'
  to: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  ok: true
  says: the third signer key was added by a transaction to this proxy
  for:
  - evidence-3
  - what
- id: addtx4
  tx: '0x9d4c7fffcdbcce728bb1ff3be31e1baeb4074e4be5590f32b19368fa04b02199'
  to: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  ok: true
  says: the fourth signer key was added by a transaction to this proxy
  for:
  - evidence-3
  - what
- id: addtx5
  tx: '0x3d630d28678993bb9804aa84baedfb74daa06dfcf0e2334f28c3551e73fd33b7'
  to: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  ok: true
  says: the fifth signer key was added by a transaction to this proxy
  for:
  - evidence-3
  - what
- id: keepergate
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  data: '0x1323a3d6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x367dccf7'
  says: the update path reverts as not allowed for a caller without the keeper role
  for:
  - what
- id: keeperpass
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  data: '0x1323a3d6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x11Bf6fEdfDddd108930C2394dF6a44C94D1A62bb'
  reverts_with: '0xe5f633bf'
  says: from a keeper-role holder the update path runs past the gate and fails on the absent price
  for:
  - what
- id: keeperfeed
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  data: '0x1323a3d6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x11Bf6fEdfDddd108930C2394dF6a44C94D1A62bb'
  reverts_with: '0xfffe941a'
  says: with a nonzero leading value the update path runs past the price check and fails on the next one
  for:
  - notes
- id: ecrecover
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x60015afa'
  says: the code recovers signatures by a staticcall to the precompile with all gas forwarded
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x1626ba7e'
  absent: true
  says: 'the final contract-signature selector is absent: no ERC-1271 path for signers'
  for:
  - what
- id: signhash
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a333200000000'
  says: the code wraps the report digest in the personal sign message header before recovering
  for:
  - notes
- id: addfn
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x5240eb32'
  says: the addAuthorizedSigner entry is present in the runtime code
  for:
  - action
  - justification
- id: removefn
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0xf62a4edb'
  says: the removeAuthorizedSigner entry is present in the runtime code
  for:
  - action
  - justification
- id: teamname
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x52656453746f6e6550756c6c'
  says: the runtime code carries the team's RedStonePull product name in its error strings
  for:
  - project
- id: teamref
  ref: https://github.com/redstone-finance/redstone-oracles-monorepo/blob/7671dfeebce5ac15fbac06c11378adc86a5360ed/README.md
  says: RedStone's own oracle monorepo, at a pinned commit
  for:
  - project
- id: rolemembers
  call: '0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0xd0c934f24ef5a377dc3832429ce607cbe940a3ca3c6cd7e532bd35b4b212d196'
  is:
  - '0x135995Fc39C6a6ae92AF217754F4ACa229F649c9'
  says: 'the admin role that adds and removes signers has one holder: the Safe 0x1359…49c9'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rolecheck
  call: '0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc'
  fn: hasProtocolRole(bytes32,address)(bool)
  args:
  - '0xd0c934f24ef5a377dc3832429ce607cbe940a3ca3c6cd7e532bd35b4b212d196'
  - '0x135995Fc39C6a6ae92AF217754F4ACa229F649c9'
  is: true
  says: the registry confirms the Safe holds the admin role over the signer set
  for:
  - evidence-2
- id: keepers
  call: '0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0xfc8737ab85eb45125971625a9ebdb75cc78e01d5c1fa80c4c6e5203f47bc4fab'
  is:
  - '0x7C7D0fC5BF32eE3cD5F7F2B5cb8621144f0104F8'
  - '0x11Bf6fEdfDddd108930C2394dF6a44C94D1A62bb'
  says: 'the keeper role that relays updates has two holders: a small contract and an active EOA'
  for:
  - notes
- id: upgraders
  call: '0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x7613a25ecc738585a232ad50a301178f12b3ba8887d13e138b523c4269c47689'
  is:
  - '0x6eb65da60aa3123fa63306b20cc95b9eb6b0707e'
  says: the upgrade role has one holder, a Safe, who can also change the implementation
  for:
  - admin
- id: proxydeleg
  source: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  file: Proxy.sol
  lines:
  - 22
  - 31
  has: delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the verified proxy source delegates every call with full gas to the implementation
  for:
  - notes
- id: addgate
  call: '0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d'
  data: '0x5240eb320000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x367dccf7'
  says: adding a signer key without the registry's admin role reverts as not allowed
  for:
  - action
  - justification
- id: no1271legacy
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x20c13b0b'
  absent: true
  says: 'the legacy contract-signature selector is absent too: no second signature scheme for signers'
  for:
  - what
- id: signermap
  bytecode: '0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0'
  has: '0x600260205260ff60405f2054'
  says: after each recovery the code reads mapping slot 2's low byte for the recovered address - the stored signer
    set
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d8682265, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone-Core pull-oracle proxy, the live copy of the family whose implementation 0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0
    was removed as unused (this row was added in review; bytecode evidence, card stays a candidate): price updates
    need a KEEPER_ROLE relayer carrying a report with at least 3 of the 5 stored signer keys, each recovered by
    the ecrecover precompile with full gas and matched against the authorizedSigners mapping; no ERC-1271, no code-size
    branch, no unsigned price write. Rotation is gated by the registry''s PROTOCOL_ADMIN_ROLE whose sole holder
    is the live 2-of-3 Safe 0x135995Fc39C6a6ae92AF217754F4ACa229F649c9 — the refuter executed addAuthorizedSigner
    and removeAuthorizedSigner from that Safe successfully, so the rotation path is real. Corrections to the removal
    round''s background, folded in: the rotation role is PROTOCOL_ADMIN_ROLE (not the generic signer-management
    wording), and the freshness setting is a stored 60-second value beside a 600-second MAX_TIMESTAMP_AGE constant.
    Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — updates stall below 3 live keys once a required signer''s
    account takes real code, until the Safe swaps the key; an EIP-7702 delegation keeps working. /bin/bash held;
    no feed update found in sampled log windows (kept as an open question with which contracts read prices and whether
    the five setup keys are the complete set). Author and refuter agree (48 re-run checks); no correction to the
    draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check matches the node: 3-of-5 stored signer set, no ERC-1271 fallback, and eth_call from the rotation Safe succeeds for both add and remove, so the rotate-first action holds."
  claims: "5f30a149b2f3a4aaae0f066186cc402e1d28c0953ed55a7c526018dcc148ab22"
related: []
---

## What happens

Price updates need a keeper relayer and signatures from at least 3 stored signer keys. A signer key whose account takes real code stops counting; below 3 live keys updates stop. The five setup signer keys have no code and sent nothing; the Safe holding the rotation role can swap them first.

## Evidence

- [The contract's code](https://etherscan.io/address/0xd8682265d8b30a9e1b2b56d693c22c11b51abe9d#code) recovers every update signature with the precompile and matches it against the stored signer set.
- The [role registry](https://etherscan.io/address/0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc#code) lists one holder for the admin role that manages the signer set: the Safe 0x1359…49c9.
- The [setup transaction](https://etherscan.io/tx/0x9bed9534ffb5827c5253a89fb41d1a96d40ec55dfeeeccd9323cbcad05e6843d) created the proxy and initialized it; five transactions then added the signer keys.

## Reviewer notes

### Mechanism

The proxy (verified OpenZeppelin ERC1967Proxy) delegates every call to the unverified implementation 0x6c67fa38ed954e605c72b388f1c4d6cda430b4b0. Its update entry (selector 0x1323a3d6) first calls the role registry 0xd93b38b0353c1a37fd1a7a833c637f7d82dc9acc (hasProtocolRole(0xfc8737ab…, caller)) and reverts with a not-allowed error naming KEEPER_ROLE when the caller lacks it; then requires a nonzero leading value and a registered feed, bounds the report timestamp against the block time (a 600-second constant sits in these comparisons) and the stored feed timestamp, then verifies signatures: the digest is wrapped as a personal sign message and each 65-byte signature is recovered by a staticcall to the ecrecover precompile with all gas forwarded; each recovered address is tested against the signer-set mapping (mapping slot 2, the low byte the public authorizedSigners read returns) and the matched count must reach minSignersRequired (byte 8 of slot 0; 3), else a not-enough-signers error reverts. addAuthorizedSigner and removeAuthorizedSigner call the same registry with an immutable role hash (0xd0c934f2…), the registry's protocol-admin role (the gate's error names PROTOCOL_ADMIN_ROLE); getRoleMembers on the registry returns one holder, the Safe 0x135995Fc39C6a6ae92AF217754F4ACa229F649c9 (Safe 1.4.1, 2 of 3). The settings have role-gated setters. UUPS upgradeToAndCall is gated by a third registry role whose sole holder is a Safe 1.4.1 (0x6eb65DA60aA3123fA63306B20cc95b9Eb6b0707e).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the final isValidSignature selector (0x1626ba7e) is absent from the implementation's runtime code.
- Ruled out: One recovery site: the runtime code holds a single ecrecover precompile call with forwarded gas; the study's scan counted one recovery site.
- Ruled out: The keeper gate is on the relayer, not the keys: the keeper holders relay updates; the report must recover the stored signer keys - the exposed keys are the signers'.
- Ruled out: The proxy is the only account running this implementation at the block (the study's scan lists one proxy; the tool's facts).
- Ruled out: No price update near the block: sampled log windows hold only the seven setup events; whether any update ever succeeded stays open.
- Ruled out: The rotation Safe (2-of-3) and the upgrade Safe are wallet-key leads of their own, not this contract's issue.

### Questions

- Whether the contract has any registered feed or ever accepted a price update: sampled log windows hold only the setup events; the full event history needs log reads.
- Which contracts read prices from this oracle is not established; stalled updates would land on them.
- Whether the five setup keys are the complete signer set needs the full signer event history.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
