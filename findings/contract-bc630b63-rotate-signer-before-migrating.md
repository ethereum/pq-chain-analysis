---
id: contract-bc630b63-rotate-signer-before-migrating
format: 2
title: Voucher signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signer that moves its account to real code stops recovering, so its vouchers fail until the owner
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f#code
  copies: 2
  family: 33948b938614e748768c378bc1357485
  upgradeable: 'no'
  admin: '0x4f57bc18c2ae7deb7ef20f739121b6e2401338aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: 'Replace each voucher signer before its account takes real code: add the new key with the owner''s signer
  function, then clear the old one.'
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: 82805260015afa1561072857
  says: the runtime code calls the ecrecover precompile with all gas (GAS then STATICCALL) and acts on the answer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signerset
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: 5f5260205260ff60405f20541615
  says: after the recovery the code hashes the recovered address with the version's mapping slot, loads it and requires
    a nonzero byte
  for:
  - evidence-1
  - justification
  - what
- id: version
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: '6003548552600760205260408520'
  says: the signer set is keyed by storage slot 3 under slot 7, so the owner's version bump starts a new empty set
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: 6383ee6c7314
  says: the dispatcher routes selector 0x83ee6c73, the function that writes a voucher signer
  for:
  - action
  - justification
  - what
- id: signerevent
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: 4c75ea28b1b9a17f6f054daf86214638889648414f516eec6225d2ee34f274bb
  says: that function emits VoucherSignerSet(address,bool), whose keccak hash is this topic
  for:
  - notes
- id: payout
  bytecode: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  has: 63a9059cbb
  says: the contract can pay a voucher out in a token with transfer(address,uint256)
  for:
  - evidence-1
  - what
- id: owner
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  fn: owner()(address)
  is: '0x4f57bc18c2ae7deb7ef20f739121b6e2401338aa'
  says: the owner at the block is that account
  for:
  - action
  - evidence-3
- id: eoa
  code: '0x4f57bc18c2ae7deb7ef20f739121b6e2401338aa'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-3
- id: paused
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: claim
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  data: '0x989bbe600000000000000000000000000000000000000000000000000000000000001111000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: '0xc9d4e063'
  says: a well-formed claim whose signature recovers to an address outside the set is refused with InvalidVoucherSignature
  for:
  - evidence-2
  - what
- id: addsigner
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  data: '0x83ee6c73000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4f57bc18c2ae7deb7ef20f739121b6e2401338aa'
  is: 0x
  says: 'the owner can add a voucher signer: the call succeeds and returns nothing'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notowner
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  data: '0x83ee6c73000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: any other sender is refused with NotOwner
  for:
  - action
  - evidence-3
  - what
- id: versionnow
  storage: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  slot: '0x3'
  is: 0
  says: the signer-set version is 0, so the owner writes voucherSigners[0]
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: signer-set
  call: '0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f'
  fn: isVoucherSigner(address)(bool)
  args:
  - '0xd76a2dca6e6878226c1e227ee3e6eb26ff7b6f14'
  is: true
  says: 0xd76a2dca is a voucher signer at the block
  for:
  - notes
- id: signer-code
  code: '0xd76a2dca6e6878226c1e227ee3e6eb26ff7b6f14'
  is: empty
  bytes: 0
  says: the voucher signer is an account with no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xd76a2dca6e6878226c1e227ee3e6eb26ff7b6f14'
  is: 0
  says: the voucher signer has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc630b63, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Contract 0xbc630b63: a PQ-17 migration notice, kept (candidate, unverified code). The runtime''s
    one ecrecover builds an EIP-712 digest and requires voucherSigners[version][recovered], then pays the voucher;
    the owner-only setter replaces a signer. The refuter answered the draft''s open question: the set holds 0xd76a2dca6e6878226c1e227ee3e6eb26ff7b6f14,
    an account with no code and nonce 0 (signer-set, signer-code, signer-nonce), so I removed the question and stated
    it in the notes before checking the card again. The pause does not gate the claim.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime's one ecrecover builds the EIP-712 digest and requires voucherSigners[version][recovered] (signerset, version), pays on the claim, and the owner-only setter can replace a signer; the set holds 0xd76a2dca, an account with no code."
  claims: "de68834dc282741fcfdfd9168f44ffc6f5503bc16c0d7a7e435e04138381a8dc"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the runtime recovers the voucher signature with the ecrecover precompile and requires the recovered address to sit in the owner's versioned signer set (a claim outside the set reverts InvalidVoucherSignature), the owner is a live codeless EOA whose add-signer call succeeds while others' revert with NotOwner, the contract is paused as the card states, and no ERC-1271 selector is in the 4,254 bytes."
  claims: "de68834dc282741fcfdfd9168f44ffc6f5503bc16c0d7a7e435e04138381a8dc"
related: []
---

## What happens

The contract pays out a voucher, in ETH or a token, only when its 65-byte signature recovers to an address the owner put in its signer set. A signer that moves its account to real code stops recovering, so its vouchers fail until the owner replaces it. The contract is paused today.

## Evidence

- The [runtime code](https://etherscan.io/address/0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f#code) recovers the signer from the signature and pays only an address in the owner's signer set.
- A claim whose signature recovers to any other address is refused with InvalidVoucherSignature ([code](https://etherscan.io/address/0xbc630b637fe37f36ff10b6c673b5a5a4fe9e986f#code)).
- The [owner](https://etherscan.io/address/0x4f57bc18c2ae7deb7ef20f739121b6e2401338aa) is an account with no code and can add or clear a signer at any time.

## Reviewer notes

### Mechanism

One ecrecover in the runtime code, in the function at selector 0x989bbe60. It parses a 65-byte signature (r, s, v), builds an EIP-712 digest (domain name HularSolver, version 1, chain id and this address; one struct typehash, four static fields) and calls the precompile with all gas (GAS then STATICCALL, no fixed amount). It then loads sload(3) with slot 7, hashes, hashes the recovered address with that inner slot and requires a nonzero byte: voucherSigners[version][recovered]. Otherwise it reverts InvalidVoucherSignature (0xc9d4e063). The owner-only 0x83ee6c73 writes voucherSigners[sload(3)][addr] = bool and emits VoucherSignerSet(address,bool), topic 0x4c75ea28...; the owner-only 0x7db75a60 increments slot 3, so a new version starts with an empty set. After the check the function marks voucherUsed[id] in slot 6, pays the voucher amount in ETH through a value call (0x0f97) or in the token it names through transfer (0x0fc1), emits topic 0x1210398d..., and clears the reentrancy lock. There is no ERC-1271 path. At the block the set holds one signer, 0xd76a2dca6e6878226c1e227ee3e6eb26ff7b6f14, an account with no code and no transactions (checks signer-set, signer-code, signer-nonce); the owner is a live EOA with 70 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (GAS then STATICCALL), so the root issue fixed-gas-recovery does not apply here
- Ruled out: an ERC-1271 path for a signer with code: none; the recovered address is only compared with the stored mapping
- Ruled out: the executor functions (0x5a6bdf99, 0x744b828d, 0xfe060094) check msg.sender against executors[msg.sender], not a signature, so EIP-8151 does not change them
- Ruled out: the pause: the voucher claim does not read the pause flag; the claim call below reached the signer check while the contract is paused, so the pause does not close the path
- Ruled out: a replay: the dossier lists none for this code, and the study's two-week window saw no call to it
- Ruled out: the signer set: no VoucherSignerSet event for this address is indexed on Blockscout (checked 2026-12-11), so it may be empty; the gateway refuses a log read wider than 2,000 blocks to an agent, so the members are left as a question
- Ruled out: copies: one other address runs this code; this card states this address's own state

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
