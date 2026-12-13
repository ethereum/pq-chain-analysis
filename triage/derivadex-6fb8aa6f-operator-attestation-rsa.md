---
id: derivadex-6fb8aa6f-operator-attestation-rsa
format: 2
title: 'DerivaDEX admits exchange operators on an Intel RSA attestation token'
status: candidate
severity: MEDIUM
justification: 'A forged Intel token registers a signer of the forger''s choosing; a DAO vote can fix it, and the impact is open'
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  name: "DerivaDEX"
  project: derivadex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6fb8aa6fc6f27e591423009194529ae126660027"
value:
  usd: 440350
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Through governance, replace the register facet so operator registration no longer rests on an RSA-signed attestation token.'
evidence_level: trace
primitive: rsa
checks:
- id: route
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  fn: facetAddress(bytes4)(address)
  args: ["0xebc1b8ff"]
  is: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  says: 'The diamond routes register(bytes32,bytes,bytes) to the facet 0x60b2e927.'
  for: [what, justification, evidence-1, notes]
- id: facet-claims
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "7367785f6d72656e636c617665"
  says: 'The register facet reads the sgx_mrenclave claim of an attestation token.'
  for: [what, justification, evidence-1, notes]
- id: facet-role
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "65786368616e67652d6f70657261746f72"
  says: 'The register facet names the exchange-operator role.'
  for: [what, justification, notes]
- id: facet-modexp
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "60056107d05a03fa"
  says: 'The register facet calls the modexp precompile (staticcall to address 5 with gas minus 2,000), the RSA step of a PKCS#1 check.'
  for: [what, justification, evidence-1, notes]
- id: facet-custodian-1
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "526567697374726174696f6e3a20637573746f6469616e206d75737420626520"
  says: 'The register facet carries the first half of its custodian revert reason ("custodian must be").'
  for: [what, notes]
- id: facet-custodian-2
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "617070726f76656420746f2072656769737465722061207369676e65722e"
  says: 'The second half ("approved to register a signer"), so registration needs an approved custodian.'
  for: [what, notes]
- id: reg-tx
  tx: "0x386629b150ec38191a23a235d2c5f2fca1b6afb3ae44b1bd2bc5be718b2c9a00"
  to: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  ok: true
  says: 'A registration whose token names RS256 and Intel Trust Authority keys, with a 384-byte (RSA-3072) signature.'
  for: [evidence-2, what, justification, notes]
- id: admin
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  fn: getAdmin()(address)
  is: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  says: 'The diamond is its own admin, so only its governance can change facets.'
  for: [admin, upgradeable, justification, action, notes]
- id: cut
  source: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  file: contracts/diamond/DiamondFacet.sol
  line: 33
  has: 'require(msg.sender == dsDerivaDEX.admin, "DiamondFacet: Must own the contract");'
  says: 'diamondCut can only be called by the admin.'
  for: [admin, upgradeable, action, evidence-3, justification, notes]
- id: project
  source: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  file: contracts/DerivaDEX.sol
  line: 42
  has: 'require(address(_ddxToken) != address(0), "DerivaDEX: ddx token is zero address.");'
  says: 'The verified source is DerivaDEX''s diamond.'
  for: [project]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a260ee-9989-72f0-8608-486b3fa339b8, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the diamond routes register to the unverified facet, the facet checks an RS256 Intel token, and governance can cut it; the withdrawal impact and RSA-3072 category stay open."
  claims: "49e9da871f6800967bd4b8a0f93bf22ed35fc44aa4b520bbf3a1f3c8401ab168"
related: []
---

## What happens

DerivaDEX admits exchange operators: an operator registers its signer with an Intel Trust Authority attestation token signed with RSA-3072, checked by an unverified facet. Forging that RSA signature lets an approved custodian register a signer of its own choosing.

## Evidence

- [register](https://etherscan.io/address/0x60b2e9277eb7890b8b143671f4c8bd3201e25e73) reads the token's SGX claims and checks its signature with the modexp precompile.
- [A registration](https://etherscan.io/tx/0x386629b150ec38191a23a235d2c5f2fca1b6afb3ae44b1bd2bc5be718b2c9a00) carries a token whose header names RS256 and Intel Trust Authority's keys, with a 384-byte signature.
- [diamondCut](https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code) needs the admin, which is the diamond itself: only governance can replace the facet.

## Reviewer notes

### Mechanism

The diamond (DerivaDEX, verified) routes register(bytes32,bytes,bytes) (selector 0xebc1b8ff) to facet 0x60b2e927 (unverified). The call carries a role (bytes32 "exchange-operator"), an Intel Trust Authority JWT (RS256, kid 9612356c..., attester_type SGX) and its 384-byte RSA signature. The facet parses the token's claims (sgx_mrenclave, sgx_isvsvn, sgx_report_data, attester_runtime_data), checks the signature with modexp (bytes 60056107d05a03fa), and records the signer bound in the report data. The facet also refuses a sender that is not an approved custodian (its revert reasons). RSA-3072 falls to a quantum computer, so a forged token would admit a signer of the forger's choosing. What a registered signer can release is not established (see Questions). The admin is the diamond itself (getAdmin), so a fix is a governance vote and a diamond cut.

### Checks

- eth_getCode at block 26,598,000: 5,883 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x6fb8aa6fc6f27e591423009194529ae126660027: verified, name DerivaDEX
- value at block 26,598,000: 0.00 ETH + 4 priced tokens = $440,350
- The signature is 384 bytes (RSA-3072); the token's header names RS256 and Intel Trust Authority (kid 9612356c...).
- Found by a structlog scan of callers of the modexp precompile (task #1139); the register transaction used 10,471,947 gas.
- The facet is unverified: its function, claims and modexp call are read from its bytecode and from a registration transaction's calldata.

### Questions

- Intel's RSA modulus is not a constant in the facet's code (no 384-byte constant), so it is read from storage, likely under keccak256("diamond.standard.diamond.storage.DerivaDEX.Registration"): which unverified facet sets it, and is that setter governance-only?
- Who approves custodians? A forger also needs an approved custodian as sender.
- Whether a registered signer's checkpoints can release the diamond's funds, how many signers a checkpoint needs, and what bond they post, is not established; the impact and rating depend on it.
- Category: the modulus is RSA-3072, above the 2048-bit line that the classical-exposure rule names. The card shows the pattern's category (classical-exposure); whether that is the right category is the same owners' question as #1160, left open.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: for #1341 the signature is 384 bytes (RSA-3072) and the register transaction used 10,471,947 gas; the RSA-3072 category and the checkpoint threshold stay open, so the entry stays a candidate.
- 2026-12-10: second reading for #1448; stays a candidate. Registration also needs an approved custodian (facet revert reasons); the key's location narrowed to storage.
