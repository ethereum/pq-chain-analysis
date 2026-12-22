---
id: contract-3461fbef-rotate-signer-before-migrating
format: 2
title: Bridge validator stops unlocks if an oracle key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an oracle key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3461fbef855092283b614affb8990e1739229644'
  code: bytecode
  code_url: https://etherscan.io/address/0x3461fbef855092283b614affb8990e1739229644#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace an oracle key with setPrimaryOracle or setSecondaryOracle before that oracle's account moves to
  real code.
evidence_level: bytecode
checks:
- id: onlybridge
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146107c3
  says: createUnlock requires the caller to be the address stored in slot 5
  for:
  - what
- id: bridge
  call: '0x3461fbef855092283b614affb8990e1739229644'
  fn: bridge()(address)
  is: '0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4'
  says: the bridge contract allowed to call the validator
  for:
  - what
- id: primary
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661090b6108c183610f72565b88888080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f82011690508083019250505050505050610fa2565b73ffffffffffffffffffffffffffffffffffffffff1614610961
  says: the first recovered signer must equal the primary oracle in slot 3, else the unlock reverts
  for:
  - evidence-1
  - justification
  - what
- id: secondary
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166109f06109a683610f72565b86868080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f82011690508083019250505050505050610fa2565b73ffffffffffffffffffffffffffffffffffffffff1614610a46
  says: the second recovered signer must equal the secondary oracle in slot 4, else the unlock reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: '6001868484846040516000815260200160405260405161'
  says: the recovery calls precompile 1 (ecrecover) with the hash, v, r and s
  for:
  - what
- id: allgas
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 5afa
  says: the recovery forwards all remaining gas
  for:
  - justification
- id: no1271
  selector: '0x3461fbef855092283b614affb8990e1739229644'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: slot3
  storage: '0x3461fbef855092283b614affb8990e1739229644'
  slot: '0x3'
  is: '0x000000000000000000000000f1310dffd4ec2f30b0530c65b750067a37e8dfbf'
  says: the primary oracle key is set
  for:
  - evidence-1
  - what
- id: slot4
  storage: '0x3461fbef855092283b614affb8990e1739229644'
  slot: '0x4'
  is: '0x00000000000000004554480017882eb4724e0c8240be35af88c82bbef1f8e35d'
  says: the secondary oracle key is set (with the chain id ETH packed above it)
  for:
  - evidence-1
  - what
- id: oracle1code
  code: '0xf1310dffd4ec2f30b0530c65b750067a37e8dfbf'
  is: empty
  says: the primary oracle account has no code
  for:
  - what
- id: oracle2code
  code: '0x17882eb4724e0c8240be35af88c82bbef1f8e35d'
  is: empty
  says: the secondary oracle account has no code
  for:
  - what
- id: setprimary
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 5b610ce4610ea6565b73ffffffffffffffffffffffffffffffffffffffff16610d0261070a565b73ffffffffffffffffffffffffffffffffffffffff1614610d58576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610d4f906115ec565b60405180910390fd5b80600360006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setPrimaryOracle checks the caller is the owner and writes the new key to slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsecondary
  bytecode: '0x3461fbef855092283b614affb8990e1739229644'
  has: 610bcf610ea6565b73ffffffffffffffffffffffffffffffffffffffff16610bed61070a565b73ffffffffffffffffffffffffffffffffffffffff1614610c43576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610c3a906115ec565b60405180910390fd5b80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSecondaryOracle checks the caller is the owner and writes the new key to slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3461fbef855092283b614affb8990e1739229644'
  fn: owner()(address)
  is: '0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30'
  says: the owner that can replace the oracle keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30'
  min: 10
  says: the owner has sent transactions
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3461fbef, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge validator: an unlock passes only when the stored bridge calls it and both ECDSA-recovered
    signers match the primary and secondary oracle keys in storage, with no ERC-1271 path; the owner, a live plain
    account, can replace either key with setPrimaryOracle or setSecondaryOracle first. A key-rotation notice: re-rated
    from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "73182e5159658c3f5c2014b36fe89907053071d0c20e7809525aee7a6078be3b"
related: []
---

## What happens

This validator approves unlocks only when called by the bridge contract stored in it. Each unlock needs ECDSA signatures from two stored oracle keys. If either key's account moves to real code, unlocks fail until the owner sets a new key; an EIP-7702 delegation still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x3461fbef855092283b614affb8990e1739229644#code) rejects an unlock unless both signatures recover the two stored oracle keys.
- The [owner](https://etherscan.io/address/0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30), an account that has sent transactions, can replace either oracle key.

## Reviewer notes

### Mechanism

Unverified bytecode. createUnlock (0xceed2d3b, body at 0x733) first requires CALLER to equal the address in slot 5 (the bridge, 'Validator: caller is not the bridge'), checks the lock version and source chain, then hashes the lock data with the blockchainId as an Ethereum signed message. It recovers the first signature with the ecrecover precompile (one STATICCALL at 0xfeb, all gas forwarded) and requires it to equal slot 3, the primary oracle ('invalid primary signature'), then recovers the second and requires slot 4, the secondary oracle ('invalid secondary signature'). setPrimaryOracle (0xf2188066, body 0xcdc) writes slot 3 and setSecondaryOracle (0xd6e0c3b1, body 0xbc7) writes slot 4, both after the Ownable owner check against slot 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: the code has no isValidSignature selector, and the recovered address is compared directly with storage.
- Ruled out: a fixed gas amount: the only STATICCALL forwards all remaining gas (GAS before STATICCALL), so nothing breaks at activation with nobody migrating.
- Ruled out: an unset or already-migrated key: both oracle slots hold addresses with no code at the block, and the scanner's traces show these two addresses recovered in a transaction at block 26,208,079.
- Ruled out: a renounced owner: owner() returns an account with no code that has sent 10 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
