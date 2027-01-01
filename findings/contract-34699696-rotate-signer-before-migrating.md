---
id: contract-34699696-rotate-signer-before-migrating
format: 2
title: "Bridge gateway users' ETH locks if two of its five signers take real code"
status: confirmed
severity: HIGH
justification: "If two of five signers take real code, users can't unwrap; only the live owner's upgrade prevents a lock."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34699696d60259bd5278518d043328be3c6179e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x34699696d60259bd5278518d043328be3c6179e6#code
  proxy_of: '0x94e124528f1d3e273ed9acaf158a9e4d76801b33'
  copies: 2
  family: a6348d824814223e377f64b4f19e448c
  upgradeable: 'yes'
  admin: '0x7345e8036c5bd171d36db09285d77f987016e0da'
value:
  usd: 2665
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Rotate a signer's key with updateSigners, or upgrade the gateway, before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: signers()(address[])
  is:
  - '0x01665bb8f78fda7d7afd4d7a68d91d837dd748df'
  - '0xa69b069950410b1cdfd027d6a89f28893798b4df'
  - '0x1a19c09bfbbc8d4cbf656ffe7f39d90e33252833'
  - '0x2d39eb4e5fdba85f784f1df73939dd0bde2443a8'
  - '0x67bc8522fd5d89cb19cc4dba288f2c524c98835d'
  says: the gateway stores five signer addresses
  for:
  - evidence-1
  - what
- id: quorum5
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: quorum(uint256)(uint256)
  args:
  - 5
  is: 4
  says: with five signers, four signatures are needed
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: updateSigners(bytes)()
  args:
  - '0x0000000000000000000000000000000000000000010000000000000000000000000000000100'
  reverts_with: no quorum
  says: updateSigners refuses a message without the signers' quorum
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: unwrapq
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: unwrap(bytes)()
  args:
  - '0x0000000000000000000000000000000000000000010000000000000000000000000000000100'
  reverts_with: no quorum
  says: unwrap refuses a message without the signers' quorum
  for:
  - justification
  - notes
  - what
- id: invalid
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  data: '0xcd11c9fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012e040073018991065e1f1f2ad75ab180950145b956e1c2b9d6efcad9a8e65f3223c82b406b6bd29362bbbeece4cb513825b0bbfce8c1bac9d173fc21156a77b7eb02af0101c76fbd87dd6c5cf7fc4404886bfabca2a056a796e8f01fd5de16d666b6d47b713a9e7fcf77523967079a125a34e52bc884acfcff90a2927ff3f716ba043408ba0102dc1e4931d5961ee80df3a12ad68302c5aa27ae9d7a62e1cd34890e8afe550ffe19b785175611ec419c89167bd101ccb0bf4c28f6717c8fd6c99ee1de3b97ba0600030d4bdb4d87525bc185983e64734ffa58128f0bfa37142f811a3eb396bfc828f142a278d81c5b3f1597ba5c91a6ecc3e8e586beeba02e6a0b9f177a13ec5c66b10000000000000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000000000000'
  reverts_with: 'GatewayMessageParser: signature is invalid'
  says: 'four valid ECDSA signatures from keys outside the stored list are refused: each recovered address must
    match a stored signer'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x94e124528f1d3e273ed9acaf158a9e4d76801b33'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation hashes with the Ethereum signed-message prefix used for ECDSA signatures
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x94e124528f1d3e273ed9acaf158a9e4d76801b33'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the implementation
  for:
  - notes
- id: no1271legacy
  bytecode: '0x94e124528f1d3e273ed9acaf158a9e4d76801b33'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation
  for:
  - notes
- id: owner
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: owner()(address)
  is: '0x7345e8036c5bd171d36db09285d77f987016e0da'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x7345e8036c5bd171d36db09285d77f987016e0da'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: ownernonce
  nonce: '0x7345e8036c5bd171d36db09285d77f987016e0da'
  is: 5
  says: the owner has sent 5 transactions
  for:
  - notes
- id: upgrade
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  data: '0x3659cfe600000000000000000000000094e124528f1d3e273ed9acaf158a9e4d76801b33'
  from: '0x7345e8036c5bd171d36db09285d77f987016e0da'
  is: 0x
  says: the owner can call upgradeTo at the block
  for:
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  data: '0x3659cfe600000000000000000000000094e124528f1d3e273ed9acaf158a9e4d76801b33'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: upgradeTo is limited to the owner
  for:
  - evidence-2
- id: init
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  data: '0xc6c8602c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer that sets the first signer list cannot run again
  for:
  - notes
- id: paused
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: locked
  call: '0x34699696d60259bd5278518d043328be3c6179e6'
  fn: lockedAmount(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 1476692244132548874
  says: the gateway counts 1.4767 ETH as locked by users who wrapped it
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34699696d60259bd5278518d043328be3c6179e6'
  is: 1476692244132548874
  says: the gateway holds exactly the ETH it counts as locked
  for:
  - whose
- id: s1
  code: '0x01665bb8f78fda7d7afd4d7a68d91d837dd748df'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s2
  code: '0xa69b069950410b1cdfd027d6a89f28893798b4df'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s3
  code: '0x1a19c09bfbbc8d4cbf656ffe7f39d90e33252833'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: s4
  code: '0x2d39eb4e5fdba85f784f1df73939dd0bde2443a8'
  is: empty
  says: signer 4 has no code
  for:
  - notes
- id: s5
  code: '0x67bc8522fd5d89cb19cc4dba288f2c524c98835d'
  is: empty
  says: signer 5 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-34699696, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bridge gateway: unwrap, updateSigners and upgrade need ECDSA signatures from 4
    of its 5 stored signers (plain keys), no ERC-1271 path; the quorum can replace signers with updateSigners, or
    the owner can upgrade: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. It holds 1.4767
    ETH, exactly what users locked. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers lists 5, quorum(5)=4, the invalid call shows recovered addresses must match the list, rotate and unwrap need quorum, owner-only upgradeTo works; header facts match the re-read"
  claims: "b2cc597d22a9457ed9f30e50cbddd47f9553da241efd3cf310412d969029bb04"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-5 signers (quorum(5)=4); two migrating leave 3<4; owner upgradeTo onlyOwner (live nonce 5); holds 1.4767 ETH; HIGH."
  claims: "f549bda0b6afab33cb46612c83c3acdef65aca3eb2ec78c7287d64f2312cb7ae"
---

## What happens

This bridge gateway holds users' ETH, 1.48 ETH at the block, and returns it only on signatures from four of its five signers. If two signers' accounts take real code, users can't get it back or make a signer vouch, and the signer list can't change either. Only the owner's upgrade can still help.

## Evidence

- The [code](https://etherscan.io/address/0x94e124528f1d3e273ed9acaf158a9e4d76801b33#code) recovers each signature with ECDSA, matches it to the stored signer list and needs 4 of the 5.
- updateSigners replaces the list when the current signers sign; the [owner](https://etherscan.io/address/0x7345e8036c5bd171d36db09285d77f987016e0da) can also upgrade the code.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy. Every signed function (updateSigners, unwrap, upgrade(bytes), registerGateway, registerAsset and others) parses one message: a count byte, then 66-byte signatures (signer index, r, s, v-27) in ascending index order, then a body (uint32 nonce, 32-byte target chain that must equal netChainId, payload). It hashes the body twice with keccak, refuses a hash already used, requires at least quorum(n) = 2n/3+1 signatures (4 of the 5 stored signers), adds the Ethereum signed-message prefix and calls ecrecover with all remaining gas, reverting with 'signature is invalid' when a recovered address differs from signers[index]. updateSigners' payload is a count byte and 32-byte words of addresses; a local fork simulation at the block, with the stored list set to five test keys, replaced the list after a 5-signature message. upgradeTo and upgradeToAndCall are onlyOwner; the owner is a plain account that has sent 5 transactions. Amended text: users of the bridge send the key's signature and lose their unwrap when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The owner can also upgrade the gateway: that is an update path, not a direct replacement of the keys.

Rated HIGH (#6011): the ETH counted as locked is what users wrapped on the other chain, and only a signed unwrap returns it. The owner is live and can upgrade.

### Checks

- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's bytecode, and the recovered address is compared directly with the stored list.
- Ruled out: a gas amount fixed in the code: the ecrecover staticcall forwards all remaining gas (GAS before STATICCALL at offset 0x390f), so the price change alone breaks nothing.
- Ruled out: an owner function that sets signers directly: the owner functions are pause, unpause, fee settings, fee recipient, ownership and upgrade; the initializer reverts as already initialized.
- Ruled out: the signers already moved: all five signer addresses have no code at the block.
- The team: neither the code nor a label names who runs the gateway or holds the five signer keys; the action does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
