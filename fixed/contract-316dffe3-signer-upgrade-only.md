---
id: contract-316dffe3-signer-upgrade-only
format: 2
title: Claim payouts need a signature from a signer set only an upgrade can replace
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code; claims then stop until an upgrade brings
  a new signer set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  project: binance
  code: bytecode
  code_url: https://etherscan.io/address/0x316dffe3df247ef6a334854d9a92d841a7e329fd#code
  proxy_of: '0x7c8045431a3bf3dbc6ed7a2d2dc529bdfd139067'
  copies: 2
  family: f737bf9dc462cd5f380551ff09de10f8
  upgradeable: 'yes'
value:
  usd: 59
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Before that account takes real code, upgrade the contract with a new signer set and re-issue outstanding
  claim signatures.
evidence_level: bytecode
checks:
- id: eip1967
  storage: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007c8045431a3bf3dbc6ed7a2d2dc529bdfd139067'
  says: the proxy's implementation slot points to the code this card reads
  for:
  - notes
- id: signer-flag
  storage: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  slot: '0x82b8daba48188a85b2d35d2b76a4297388c3bb5f5c9d20760cee1830d29e006a'
  is: 1
  says: the stored signer set flags the account the live claims' signatures recover
  for:
  - action
  - justification
  - what
- id: role-count
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0xca15c87339ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the claim path's submitter role has exactly one holder
  for:
  - what
- id: role-member
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x9010d07c39ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000c3a91f01e56fc59b5c67b5918c1a741087b877ce'
  says: that one holder is the relayer address that submits the claims
  for:
  - what
- id: claim-refused
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x5b8480820000000000000000000000000000000000000000000000000000000749918d930000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb000000000000000000000000000000000000000000000000111c7ef7a00e800000000000000000000000000084be84db5d24b35f963c7f32dc006ea9098da9e400000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc7a2f5dc733613f5b78d5babbc068271ed24a27526ee621dbdf5a57a2f75bb02c86f497206146f6cc242b06ca5d0aa7af39a0c8cd0e0381fb190e1f709590d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3a91f01e56fc59b5c67b5918c1a741087b877ce'
  reverts_with: '0xd855c4f4'
  says: a claim whose signature recovers to an address without the signer flag is refused, naming what it recovered
  for:
  - evidence-2
  - justification
  - what
- id: claim-pays-when-flagged
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x5b8480820000000000000000000000000000000000000000000000000000000749918d930000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb000000000000000000000000000000000000000000000000111c7ef7a00e800000000000000000000000000084be84db5d24b35f963c7f32dc006ea9098da9e400000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc7a2f5dc733613f5b78d5babbc068271ed24a27526ee621dbdf5a57a2f75bb02c86f497206146f6cc242b06ca5d0aa7af39a0c8cd0e0381fb190e1f709590d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3a91f01e56fc59b5c67b5918c1a741087b877ce'
  override:
    '0x316dffe3df247ef6a334854d9a92d841a7e329fd':
      stateDiff:
        '0x45db9e85acfe958f03632d7343daf26a46b2f058773c7a4036f5694c667e3791': '0x0000000000000000000000003fff6c91db512806763263e1e73e183c1d7344fc'
  is: 0x
  says: the same claim call succeeds once the recovered address carries the stored signer flag
  for:
  - evidence-2
  - what
- id: claim-once
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x5b8480820000000000000000000000000000000000000000000000000000000749918d920000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb000000000000000000000000000000000000000000000000111c7ef7a00e800000000000000000000000000084be84db5d24b35f963c7f32dc006ea9098da9e400000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc7a2f5dc733613f5b78d5babbc068271ed24a27526ee621dbdf5a57a2f75bb02c86f497206146f6cc242b06ca5d0aa7af39a0c8cd0e0381fb190e1f709590d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3a91f01e56fc59b5c67b5918c1a741087b877ce'
  reverts_with: '0x8be0cfb8'
  says: the claim id a real transaction already paid cannot pay again
  for:
  - notes
- id: deadline
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x5b8480820000000000000000000000000000000000000000000000000000000749918d920000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb000000000000000000000000000000000000000000000000111c7ef7a00e800000000000000000000000000084be84db5d24b35f963c7f32dc006ea9098da9e4000000000000000000000000000000000000000000000000000000006af00c6100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc7a2f5dc733613f5b78d5babbc068271ed24a27526ee621dbdf5a57a2f75bb02c86f497206146f6cc242b06ca5d0aa7af39a0c8cd0e0381fb190e1f709590d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3a91f01e56fc59b5c67b5918c1a741087b877ce'
  reverts_with: '0x603ab02f'
  says: the real claim's own calldata now fails the deadline check first, naming the two timestamps
  for:
  - notes
- id: tx-claim
  tx: '0xe722b03b1017553b87301f2b01d7e96d57fb6593bf24a6c53e02e98d0070097e'
  ok: true
  says: a real claim submitted by the relayer succeeded
  for:
  - evidence-1
- id: logs-transfer
  logs: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000316dffe3df247ef6a334854d9a92d841a7e329fd'
  - '0x00000000000000000000000084be84db5d24b35f963c7f32dc006ea9098da9e4'
  from: 26368137
  to: 26368137
  count: 1
  says: that claim moved tokens from this contract to the user's address
  for:
  - evidence-1
  - whose
- id: signer-code
  code: '0xb0c8bebb6b9485d02a0ab839de0ae38b7e194997'
  is: empty
  bytes: 0
  says: the flagged signing account holds no code today
  for:
  - what
- id: signer-nonce
  nonce: '0xb0c8bebb6b9485d02a0ab839de0ae38b7e194997'
  is: 0
  says: the flagged signing account has never sent a transaction
  for:
  - what
- id: ecrecover-allgas
  bytecode: '0x7c8045431a3bf3dbc6ed7a2d2dc529bdfd139067'
  has: 60015afa
  says: the recovery is a precompile staticcall forwarded all remaining gas, not a fixed amount
  for:
  - notes
- id: domain-name
  storage: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  slot: '0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102'
  is: '0x62696e616e636520616c70686120636c6f75642077616c6c6574000000000034'
  says: 'the contract''s stored signing-domain name reads ''binance alpha cloud wallet'' on chain: the team the
    card names is the contract''s own naming'
  for:
  - project
- id: upgrade-path
  tx: '0x9213fd3513ee853c4fa0b774a3917ddb21f40ec36662d264e3305c89201b34a9'
  ok: true
  says: an upgrade-to-and-call by one of the contract's admin addresses succeeded
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x91d14854df8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42000000000000000000000000250d3e0079016d693da39b63ee6d6a12fedeadfb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the admin address that upgraded holds the contract's admin role
  for:
  - action
- id: domain-call
  call: '0x316dffe3df247ef6a334854d9a92d841a7e329fd'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000316dffe3df247ef6a334854d9a92d841a7e329fd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001a62696e616e636520616c70686120636c6f75642077616c6c65740000000000000000000000000000000000000000000000000000000000000000000000000005302e312e300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the contract''s own ERC-5267 eip712Domain() call returns the name ''binance alpha cloud wallet'': the team
    is read on chain'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-316dffe3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Binance Alpha cloud-wallet claim vault (130-byte EIP-1967 proxy at this address, implementation
    0x7c8045431a3bf3dbc6ed7a2d2dc529bdfd139067, code unverified): campaign claims pay only when the signature recovers
    to an address flagged in a stored signer set, and the author read the set''s storage base (0x078a9a89...) appearing
    exactly once in the runtime code, in the claim''s read - no function writes the set, so the row''s old mechanism
    (grantRole/revokeRole replaces the signer) was wrong and only an upgrade can re-key the flagged signer. Moved
    from rotate-signer-before-migrating to signer-upgrade-only on that disproof of the row''s own mechanism. PQ-17,
    INFORMATIONAL (the row was LOW): the gate is proven behaviorally - the same claim call reverts InvalidSignature(recovered)
    and succeeds once a storage override flags the recovered address; under EIP-8151 a code-carrying signer recovers
    to 0x0, whose flag reads 0 on chain. project=binance named by a call the gate''s team-name rule accepts: the
    contract''s own ERC-5267 eip712Domain() call returns the signing-domain name ''binance alpha cloud wallet''
    (version 0.1.0) read on chain (check domain-call; the stored slot read corroborates). Open, not blocking: who
    holds the flagged signing EOA''s key (codeless, nonce 0) is not established - the notice holds whoever it is,
    since no call can re-key; the second address running this implementation code is the lead''s copy hunt. Re-settled
    twice on the gate''s team-name refusal: the accepted kind is the eip712Domain() call, byte-exact from the node.
    Refuter agreed with no objections (13 attempts, 7 re-run checks); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate proven: the same claim call reverts InvalidSignature unflagged and pays once the stored flag is set; real claim recovered the flagged codeless signer; upgrade path and admin role re-read."
  claims: "7c5b761e03c7d8e5974a7ebf333dcd79d6ac60dab345502b0570d389c8b23371"
related: []
---

## What happens

The contract pays campaign claims: a relayer holding a submitter role submits a signed claim, and the signature must recover to an address its stored signer set flags. If the flagged signing account takes real code, claims revert until an upgrade installs a new signer set.

## Evidence

- A claim paid a user 1.255 FLUID: [the transaction](https://etherscan.io/tx/0xe722b03b1017553b87301f2b01d7e96d57fb6593bf24a6c53e02e98d0070097e).
- A signature that recovers to an unflagged address is refused, and the same call pays once the flag is set: [the contract](https://etherscan.io/address/0x316dffe3df247ef6a334854d9a92d841a7e329fd#code).

## Reviewer notes

### Mechanism

EIP-1967 proxy; the implementation (18394 bytes, unverified) is UUPS with AccessControl and Pausable. The claim function (selector 0x5b848082; 13 calls in 90 days, the last in block 26,435,158) runs, in order: the caller must hold a submitter role (0x39ba2c7e..., one member: the relayer EOA); the deadline must be in the future; the claim id must not have paid (error 0x8be0cfb8(id)); then an EIP-712 digest over the claim fields, with the domain's name and version read from namespaced storage ('binance alpha cloud wallet', '0.1.0', chainId 1, this address), is recovered with the precompile (staticcall to 0x01 with all remaining gas, after the standard s-range check), and the recovered address must carry a flag in a stored set: a mapping hashed with the recovered address at base 0x078a9a89...093. A mismatch reverts InvalidSignature(recovered); success transfers the calldata's token and amount to the calldata's recipient and emits the claim event. The set's storage base appears exactly once in the runtime code, in that read: no function of this implementation writes the set, so only an upgrade (upgradeToAndCall by the admin role, four live members) can change its membership. The flagged account is an EOA with nonce 0 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The old row's mechanism (the signer set is the AccessControl roles, replaced by grantRole/revokeRole) is wrong: hasRole is false for the flagged signer on all three roles the contract exposes, and the set's storage base is distinct from the role mappings.
- Ruled out: A fixed-gas recovery: the precompile call forwards all remaining gas (PUSH1 1; GAS; STATICCALL, present once).
- Ruled out: An ERC-1271 fallback for a signer that holds code: after the recovery the claim reads the stored flag directly; a signature recovering to an unflagged address reverts at once, and setting that flag makes the identical call pay (both shown with storage overrides in eth_call). The only ERC-1271 selector bytes in the code are the return magic of the contract's own isValidSignature.
- Ruled out: A sender-gas-limit failure: the four claims in the study's two-week window succeeded; the dossier lists no replay for this family.
- Ruled out: A second address runs this code (the study's family table). This card covers this address only; the copy's signer flags and use were not read.

### Questions

- Who holds the flagged signing key's private key: the contract's own signing-domain name says 'binance alpha cloud wallet', but nothing on chain names the key's holder.
- Whether the second address running this code is in use, and what its signer set holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
