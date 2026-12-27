---
id: contract-49f26881-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  code: bytecode
  code_url: https://etherscan.io/address/0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97#code
  proxy_of: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the owner add a new signer with addSigner and remove the old one before its account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  has: 457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes an Ethereum signed message for recovery
  for:
  - evidence-1
  - justification
  - what
- id: getter
  call: '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  fn: signers(address)(bool)
  args:
  - '0x0448a151a5d5ebb7f45a14857c955d5f4ca33edd'
  is: 'true'
  says: the stored signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: scode
  code: '0x0448a151a5d5ebb7f45a14857c955d5f4ca33edd'
  is: empty
  says: the signer's account has no real code today
  for:
  - what
- id: set
  selector: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  fn: addSigner(address)
  says: the code has the signer setter
  for:
  - action
  - justification
  - what
- id: setok
  call: '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  data: '0xeb12d61e0000000000000000000000000448a151a5d5ebb7f45a14857c955d5f4ca33edd'
  from: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  is: 0x
  says: the owner can call the setter
  for:
  - action
  - justification
  - what
- id: setno
  call: '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  data: '0xeb12d61e0000000000000000000000000448a151a5d5ebb7f45a14857c955d5f4ca33edd'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot
  for:
  - action
  - justification
- id: owner
  call: '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  fn: owner()(address)
  args: []
  is: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  is: empty
  says: the owner is an account key
  for:
  - action
  - justification
- id: deposit
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  fn: balanceOf(address)(uint256)
  args:
  - '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  is: '73394785495175565'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
- id: ozerr
  bytecode: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  has: f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error
  for:
  - evidence-1
  - what
- id: rm
  selector: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  fn: removeSigner(address)
  says: the code can remove a signer
  for:
  - action
- id: validate-sel
  bytecode: '0x1e169a45fc37359e7b57d98402b23c10131546e3'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd"
  is: "0x"
  says: the owner replaces the signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x49f26881b5ea4d3f3d451c7faa4bca1b4aebcd97"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49f26881, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer must be rotated before its account takes real code. This paymaster checks an ECDSA
    signature from a stored signer before it sponsors user operations. If that signer''s account takes real code,
    sponsored operations fail until the owner adds another; an EIP-7702 delegation keeps working. It holds no ETH;
    its EntryPoint deposit is about 0.073 ETH. Have the owner add a new signer with addSigner and remove the old
    one before its account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry.
    Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "6ad4d6aa5fea80023dd5f875744d3455d1aef56bf55aa8013160a7c835781906"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "338898b0ccb11f518ee5d568830cd7526f9f65bf5fa33e8188b69a683e824c50"
related: []
---

## What happens

This paymaster checks an ECDSA signature from a stored signer before it sponsors user operations. If that signer's account takes real code, sponsored operations fail until the owner adds another; no vouch can be set in the bundler's validation. Its EntryPoint deposit is about 0.073 ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1e169a45fc37359e7b57d98402b23c10131546e3#code) builds an Ethereum signed message, carries OpenZeppelin's ECDSA error and keeps a signers mapping.

## Reviewer notes

### Mechanism

The code is unverified. validatePaymasterUserOp is in its dispatch table; builds an Ethereum signed message, carries OpenZeppelin's ECDSA error and keeps a signers mapping. The stored signer reads as 0x0448a151a5d5ebb7f45a14857c955d5f4ca33edd at the block (no code, nonce 0). addSigner(address) succeeds when called from the owner 0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd and reverts from another address (read-only calls at the block). The proxy runs implementation 0x1e169a45fc37359e7b57d98402b23c10131546e3, which the owner can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: not tested; the code is unverified and no replay is listed.
- Covered: the owner 0x5a9d…28fd replaces the signer by addSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
