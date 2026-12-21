---
id: erc721pepeminter-6c6e21ff-rotate-signer-before-migrating
format: 2
title: 'ERC721PepeMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mint is closed: the pepe contract now names another minter. Its owner can point it back here.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  name: ERC721PepeMinter
  code: verified
  code_url: https://etherscan.io/address/0x6c6e21ff463f406745b665322c7157b1d7c0ac6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  file: contracts/ERC721PepeMinter.sol
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  file: contracts/ERC721PepeMinter.sol
  line: 78
  has: require(signer == authorizedSigningAddress, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  file: contracts/ERC721PepeMinter.sol
  line: 34
  has: function setAuthorizedSigningAddress
  says: setAuthorizedSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  fn: authorizedSigningAddress()(address)
  is: '0xc1a8d67fa85cc49971b98992def84759ca416e9a'
  says: The signer it keeps in storage is 0xc1a8d67fa85cc49971b98992def84759ca416e9a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc1a8d67fa85cc49971b98992def84759ca416e9a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  call: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  fn: 'pepeContract()(address)'
  is: '0x3cf314571da3e56eaee61af2b30af56f75d3a602'
  says: 'This minter mints on the pepe contract 0x3cf3…a602'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-2
  source: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  file: 'contracts/ERC721PepeMinter.sol'
  line: 83
  has: 'IERC721Pepe(pepeContract).mint(msg.sender, imageHash);'
  says: 'mint ends with a call to the pepe contract'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-3
  source: '0x3cf314571da3e56eaee61af2b30af56f75d3a602'
  file: 'contracts/ERC721Pepe.sol'
  line: 46
  has: 'require(msg.sender == minter, "must be minter");'
  says: 'The pepe contract mints only for its minter'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-4
  call: '0x3cf314571da3e56eaee61af2b30af56f75d3a602'
  fn: 'minter()(address)'
  is: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  says: 'The pepe contract names another minter, 0x521dd916, at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-5
  source: '0x3cf314571da3e56eaee61af2b30af56f75d3a602'
  file: 'contracts/ERC721Pepe.sol'
  line: 25
  has: 'function setPepeMinter(address minterContract) external onlyOwner {'
  says: 'Only the pepe owner re-points its minter'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-6
  call: '0x3cf314571da3e56eaee61af2b30af56f75d3a602'
  fn: 'owner()(address)'
  is: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
  says: 'The pepe contract owner at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-7
  call: '0x6c6e21ff463f406745b665322c7157b1d7c0ac6b'
  fn: 'owner()(address)'
  is: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
  says: 'The same account owns this minter'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-8
  code: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-9
  nonce: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
  is: 161
  says: 'The owner has sent 161 transactions'
  for:
  - notes
  - what
  - justification
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ecrecover output with stored authorizedSigningAddress (lines 77-78), no 1271 path; onlyOwner setter at line 34, live EOA owner; signer 0xc1a8\u20266e9a has no code"
  claims: "4ff3089682b67d6f2f7132594548b970ee812fb1ac9aea758a8c5a4afd2d8e9c"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pepe contract's minter is 0x521dd916, so mint reverts; the same live owner EOA (nonce 161) owns both and can setPepeMinter back and rotate the signer"
  claims: "c018a0f98c60eafb989ab5f0c84f18d1f356ac3cf51a5a9519d6cb68c4641254"
related: []
---

## What happens

ERC721PepeMinter checks an ECDSA signature, then mints on the pepe contract, which now names another minter, so every mint reverts. The pepe owner, who also owns this minter, reopens it with setPepeMinter. A signer with real code then fails; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x6c6e21ff463f406745b665322c7157b1d7c0ac6b#code) mints through the [pepe contract](https://etherscan.io/address/0x3cf314571da3e56eaee61af2b30af56f75d3a602#code), which now accepts another minter; its owner can point it back with setPepeMinter.
- [setAuthorizedSigningAddress](https://etherscan.io/address/0x6c6e21ff463f406745b665322c7157b1d7c0ac6b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc1a8…6e9a](https://etherscan.io/address/0xc1a8d67fa85cc49971b98992def84759ca416e9a), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/ERC721PepeMinter.sol, line 57) recovers a signer on line 77 and tests it on line 78 against the signer it keeps in storage (authorizedSigningAddress() returns 0xc1a8d67fa85cc49971b98992def84759ca416e9a). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigningAddress (contracts/ERC721PepeMinter.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: mint reverts "must be minter" at the block: pepeContract 0x3cf3…a602 names minter 0x521dd916…70db (ERC721Pepe.sol:46). Its owner 0x4d65…e2d5, also this minter's owner (no code, nonce 161), reopens with setPepeMinter (line 25).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the signed mint reverting because the pepe contract names another minter and how it reopens; migration notice and rating stand.
