---
id: contract-3461fbef-signer-quorum
format: 2
title: "Bridge validator approves unlocks on two oracles' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged oracle keys unlock what the bridge holds; the owner can replace keys, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3461fbef855092283b614affb8990e1739229644"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3461fbef855092283b614affb8990e1739229644#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the bridge to a validator that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "primary"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661090b6108c183610f72565b88888080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f82011690508083019250505050505050610fa2565b73ffffffffffffffffffffffffffffffffffffffff1614610961"
  says: "the first recovered signer must equal the primary oracle in slot 3, else the unlock reverts"
  for:
  - evidence-1
  - what
- id: "secondary"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166109f06109a683610f72565b86868080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f82011690508083019250505050505050610fa2565b73ffffffffffffffffffffffffffffffffffffffff1614610a46"
  says: "the second recovered signer must equal the secondary oracle in slot 4, else the unlock reverts"
  for:
  - evidence-1
  - what
- id: "slot3"
  storage: "0x3461fbef855092283b614affb8990e1739229644"
  slot: "0x3"
  is: "0x000000000000000000000000f1310dffd4ec2f30b0530c65b750067a37e8dfbf"
  says: "the primary oracle key is set"
  for:
  - evidence-1
- id: "slot4"
  storage: "0x3461fbef855092283b614affb8990e1739229644"
  slot: "0x4"
  is: "0x00000000000000004554480017882eb4724e0c8240be35af88c82bbef1f8e35d"
  says: "the secondary oracle key is set (with the chain id ETH packed above it)"
  for:
  - evidence-1
- id: "setprimary"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "5b610ce4610ea6565b73ffffffffffffffffffffffffffffffffffffffff16610d0261070a565b73ffffffffffffffffffffffffffffffffffffffff1614610d58576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610d4f906115ec565b60405180910390fd5b80600360006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056"
  says: "setPrimaryOracle checks the caller is the owner and writes the new key to slot 3"
  for:
  - evidence-2
  - justification
  - action
- id: "setsecondary"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "610bcf610ea6565b73ffffffffffffffffffffffffffffffffffffffff16610bed61070a565b73ffffffffffffffffffffffffffffffffffffffff1614610c43576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610c3a906115ec565b60405180910390fd5b80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056"
  says: "setSecondaryOracle checks the caller is the owner and writes the new key to slot 4"
  for:
  - evidence-2
- id: "owner"
  call: "0x3461fbef855092283b614affb8990e1739229644"
  fn: "owner()(address)"
  is: "0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30"
  says: "the owner that can replace the oracle keys"
  for:
  - evidence-2
  - justification
  - action
- id: "ecrecover"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "6001868484846040516000815260200160405260405161"
  says: "the recovery calls precompile 1 (ecrecover) with the hash, v, r and s"
  for:
  - what
- id: "bridge"
  call: "0x3461fbef855092283b614affb8990e1739229644"
  fn: "bridge()(address)"
  is: "0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4"
  says: "the bridge contract allowed to call the validator"
  for:
  - what
- id: "onlybridge"
  bytecode: "0x3461fbef855092283b614affb8990e1739229644"
  has: "600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146107c3"
  says: "createUnlock requires the caller to be the address stored in slot 5"
  for:
  - what
- id: "oracle1code"
  code: "0xf1310dffd4ec2f30b0530c65b750067a37e8dfbf"
  is: "empty"
  says: "the primary oracle account has no code"
  for:
  - notes
  - justification
- id: "oracle2code"
  code: "0x17882eb4724e0c8240be35af88c82bbef1f8e35d"
  is: "empty"
  says: "the secondary oracle account has no code"
  for:
  - notes
  - justification
- id: "ownernonce"
  nonce: "0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30"
  min: 10
  says: "the owner has sent transactions"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
  - justification
- id: "bridge-uses"
  call: "0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4"
  fn: "validator()(address)"
  is: "0x3461FBeF855092283B614AFFb8990E1739229644"
  says: "the bridge uses this contract as its validator"
  for:
  - what
  - notes
- id: "bridge-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4"]
  is: "1313662406100000000"
  says: "the bridge holds 1.3137 ETH"
  for:
  - what
  - notes
- id: "unlock-active"
  source: "0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4"
  file: "Bridge.sol"
  line: 1580
  has: "bytes calldata signatureSecondary) external isActive {"
  says: "the bridge's unlock runs only while the bridge is active"
  for:
  - notes
- id: "unlock-reaches"
  call: "0xd5d6b2f2d7a7506c49bb0cb6fb39a67f065d6fc4"
  fn: "unlock(uint128,address,uint256,bytes4,bytes4,bytes32,bytes,bytes)()"
  args: ["1", "0x0000000000000000000000000000000000000001", "1", "0x00000000", "0x00000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x", "0x"]
  reverts_with: "Validator: wrong lock version"
  says: "an unlock passes the bridge's active check and reaches this validator"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: two oracle keys, owner live; the verified bridge using it is active and holds 1.31 ETH; MEDIUM per step 3."
  claims: "76ff73278842e20f89bfb5b501cc5d3322241f05d320229d1cac66fbebd354fd"
related:
- contract-3461fbef-rotate-signer-before-migrating
---

## What happens

A bridge asks this contract to approve each unlock, and it does when two stored oracle keys have signed with ECDSA. A quantum attacker who derives both keys can have the bridge unlock tokens to itself.

## Evidence

- The [contract code](https://etherscan.io/address/0x3461fbef855092283b614affb8990e1739229644#code) rejects an unlock unless both signatures recover the two stored oracle keys.
- The [owner](https://etherscan.io/address/0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30), an account that has sent transactions, can replace either oracle key.

## Reviewer notes

### Mechanism

Unverified bytecode. createUnlock (0xceed2d3b, body at 0x733) first requires CALLER to equal the address in slot 5 (the bridge, 'Validator: caller is not the bridge'), checks the lock version and source chain, then hashes the lock data with the blockchainId as an Ethereum signed message. It recovers the first signature with the ecrecover precompile (one STATICCALL at 0xfeb, all gas forwarded) and requires it to equal slot 3, the primary oracle ('invalid primary signature'), then recovers the second and requires slot 4, the secondary oracle ('invalid secondary signature'). setPrimaryOracle (0xf2188066, body 0xcdc) writes slot 3 and setSecondaryOracle (0xd6e0c3b1, body 0xbc7) writes slot 4, both after the Ownable owner check against slot 0. Rated MEDIUM (exposure rubric, step 3): the bridge needs a new validator contract. At the block the bridge, which holds 1.3137 ETH, uses this validator and is active: an unlock passes its active check and stops in the validator. Both oracles are key accounts without code, and the owner, a live key account, can replace them only with other keys.

### Checks

- eth_getCode at block 26,700,000: 7,521 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe29667f4f7ab97e81a49e29b9ebf18439cfcae30
- Sourcify and Etherscan for 0x3461fbef855092283b614affb8990e1739229644: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the oracles, the owner, the bridge that uses this validator, its active flag and its ETH read at the block; MEDIUM kept (exposure rubric, step 3: the bridge needs a new validator contract).