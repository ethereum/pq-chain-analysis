---
id: contract-c34ff143-fixed-signer
format: 2
title: Paymaster's fixed signer stops sponsoring if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; no function can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  code: bytecode
  code_url: https://etherscan.io/address/0xc34ff143eba068773e44130b781c96471fe2a3ce#code
  copies: 2
  family: '0xf22dfc2ca4f00a0cf58e689a7f99be15fe9ad157995722ef134ef80bd9341f82'
  upgradeable: 'no'
  admin: '0x291e87d32e40a013f8ff006b2c8050ee15401f84'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with another signer and withdraw the deposit before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  has: 457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes an Ethereum signed message for recovery
  for:
  - evidence-1
  - justification
  - what
- id: ozerr
  bytecode: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  has: f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error
  for:
  - evidence-1
  - what
- id: getter
  call: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: verifyingSigner()(address)
  args: []
  is: '0x291e87d32e40a013f8ff006b2c8050ee15401f84'
  says: the verifying signer at the block
  for:
  - justification
  - what
- id: scode
  code: '0x291e87d32e40a013f8ff006b2c8050ee15401f84'
  is: delegation
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: noset
  selector: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset2
  selector: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner
  for:
  - justification
  - what
- id: noproxy
  storage: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: not an EIP-1967 proxy
  for:
  - justification
  - what
- id: owner
  call: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: owner()(address)
  args: []
  is: '0x291e87d32e40a013f8ff006b2c8050ee15401f84'
  says: the owner is the signer
  for:
  - action
- id: wd
  selector: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: withdrawTo(address,uint256)
  says: the owner can withdraw the deposit
  for:
  - action
- id: deposit
  call: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  fn: getDeposit()(uint256)
  args: []
  is: '22713018566680'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
- id: validate-sel
  bytecode: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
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
- id: signer-embedded
  bytecode: '0xc34ff143eba068773e44130b781c96471fe2a3ce'
  has: 291e87d32e40a013f8ff006b2c8050ee15401f84
  says: the signer key is written into the runtime code, so no storage write replaces it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c34ff143, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Paymaster''s fixed signer stops sponsoring if it takes real code. This paymaster checks an ECDSA
    signature from a verifying signer fixed at deployment before it sponsors user operations. If that signer''s
    account takes real code, sponsoring stops for good; today it holds an EIP-7702 delegation, which works. It holds
    no ETH; its EntryPoint deposit is 0.00002 ETH. Deploy a new paymaster with another signer and withdraw the deposit
    before the signer''s account takes real INFORMATIONAL PQ-17 (candidate), moved from the old INFORMATIONAL entry.
    Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "94e7ee54a04d1b8d44fba380e07633da41be39b1ae46df7d1185e43bdd6f6d8d"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer 0x291e87d3 is in the runtime code (signer-embedded ok; getter unchanged with storage emptied), no setVerifyingSigner or setSigner; unfixed no-vouch stands. Owner equals signer."
  claims: "024e3ed2572de03bd2677c98d2a51bc87574bcd032e4ed2d4995a4598e2d6b37"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifying signer is an immutable, today a 7702 delegation, which still recovers; no setter or proxy; the deposit is as stated and the owner can take it out."
  claims: "357772ec3d0a289f9dab8ffb21c76a826c8743da034df7b3244541ad4c1c706a"
related: []
---

## What happens

This paymaster checks an ECDSA signature from a verifying signer fixed at deployment before it sponsors user operations. If that signer's account takes real code, sponsoring stops for good; no vouch can be set in the bundler's validation. It holds no ETH; its EntryPoint deposit is 0.00002 ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc34ff143eba068773e44130b781c96471fe2a3ce#code) builds an Ethereum signed message, carries OpenZeppelin's ECDSA error and has no signer setter.

## Reviewer notes

### Mechanism

The code is unverified. Its dispatch table holds validatePaymasterUserOp, getHash, verifyingSigner (no storage read; a constant set at deployment), owner functions, deposit and stake functions, and no signer setter. It hashes an Ethereum signed message and carries OpenZeppelin's ECDSAInvalidSignature error. It is not a proxy. The verifying signer is also the owner and holds an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: none in the dispatch table.
- Ruled out: a break with nobody migrating: not tested; no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): the key is fixed in code and no direct call replaces it, so unfixed no-vouch stands.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
