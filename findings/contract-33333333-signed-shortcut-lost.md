---
id: contract-33333333-signed-shortcut-lost
format: 2
title: "testus's bridge minter loses signed mints if it takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Only the signer's own move to real code stops its signatures; the same act stays open to it by a direct call."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x333333335a28ae8a579b0f513f7baf1b7881d9d3#code
  proxy_of: "0x975a534001fe665915485d13355029c3057244bc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Let a minter with real code mint with mint, or name another minter with setMinter first."
evidence_level: bytecode
checks:
- id: bridge
  selector: "0x975a534001fe665915485d13355029c3057244bc"
  fn: "bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32))"
  says: "the code has bridgeIn, which mints on a signature"
  for: [what, evidence-1, notes]
- id: signed
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  data: "0x6c7644ec00000000000000000000000000000000000000000000000000000000000bdb2900000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000001bae64acb69e792f7ff7acba81aaee8944c9133f443afc65381c5af84f04f96edf3b11ab1c7b5d099d1c9d2e9d882ecc9d31d5ff254dfb16329e7176c9bf8206a8"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x333333335a28ae8a579b0f513f7baf1b7881d9d3":
      stateDiff:
        "0x8fd1e7e42cfd7687e58262e386f009cc8441be7c4e99ca33ce9f0544d4495b40": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "a mint signed by a test key passes once that key is a minter"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  data: "0x6c7644ec00000000000000000000000000000000000000000000000000000000000bdb2900000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000001bae64acb69e792f7ff7acba81aaee8944c9133f443afc65381c5af84f04f96edf3b11ab1c7b5d099d1c9d2e9d882ecc9d31d5ff254dfb16329e7176c9bf8206a8"
  from: "0x00000000000000000000000000000000000000cc"
  reverts_with: "0x8baa579f"
  says: "the same mint is refused while it is not"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x975a534001fe665915485d13355029c3057244bc"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, justification, notes]
- id: minter
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  fn: "isMinter(address)(bool)"
  args: ["0xff73f6b027e74232107ca67b41b6b838aa324a8d"]
  is: true
  says: "this account is a minter"
  for: [what, evidence-2, notes]
- id: minter-key
  code: "0xff73f6b027e74232107ca67b41b6b838aa324a8d"
  is: "empty"
  says: "it has no code"
  for: [what, evidence-2, notes]
- id: direct
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000005"
  from: "0xff73f6b027e74232107ca67b41b6b838aa324a8d"
  is: "0x"
  says: "a minter mints by a direct call, with no signature"
  for: [what, evidence-2, justification, action, notes]
- id: set
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  data: "0xcf456ae700000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
  is: "0x"
  says: "the owner names another minter by a direct call"
  for: [action, notes]
- id: set-other
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  data: "0xcf456ae700000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  fn: "owner()(address)"
  is: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
  says: "the owner"
  for: [notes]
- id: supply
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no token exists"
  for: [what, notes]
- id: name
  call: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  fn: "name()(string)"
  is: "testus"
  says: "the token's name"
  for: [what, notes]
- id: logic
  storage: "0x333333335a28ae8a579b0f513f7baf1b7881d9d3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000975a534001fe665915485d13355029c3057244bc"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn mints on a minter's signature, and the same minter can call mint directly (runs ok, other keys refused); supply 0 and setMinter is the owner's. INFORMATIONAL PQ-19, covered."
  claims: "122417641825513db28543fc46014e6342dd9ff3014a09e255f4bb446f8b9f36"
related: []
---

## What happens

The token testus mints when a stored minter signed a bridge instruction by ECDSA. A minter whose account takes real code loses that way; an EIP-7702 delegation keeps working, and the minter can still mint by a direct call. No token exists at this block.

## Evidence

- bridgeIn in [the code](https://etherscan.io/address/0x975a534001fe665915485d13355029c3057244bc#code) mints on a minter's signature; the same instruction signed by another key is refused.
- [A minter](https://etherscan.io/address/0xff73f6b027e74232107ca67b41b6b838aa324a8d) without code can call mint directly at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x975a534001fe665915485d13355029c3057244bc, whose source isn't verified. bridgeIn (0x6c7644ec) recovers the signer of the instruction and looks it up among the minters. Under EIP-8151 a minter with real code recovers to nothing and the call reverts with InvalidSignature. mint(address,uint256) checks the caller against the same list, so the minter keeps the act. The owner, 0x830bfab6, adds and removes minters with setMinter.

### Checks

- eth_getCode at block 26,732,540: 843 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x975a534001fe665915485d13355029c3057244bc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4
- Sourcify and Etherscan for 0x333333335a28ae8a579b0f513f7baf1b7881d9d3: not verified
- Sourcify and Etherscan for 0x975a534001fe665915485d13355029c3057244bc: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The instruction was signed with a key made for the test, once with that key set as a minter and once as the contract stands. The digest uses this address's own signing domain.
- Other tokens of the same owner have the same functions, such as 0xe661493a; each proxy has an implementation of its own.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
