---
id: derivadex-6fb8aa6f-operator-attestation-rsa
format: 2
title: 'DerivaDEX admits exchange operators on an Intel RSA attestation token'
status: candidate
severity: MEDIUM
justification: "Forged Intel tokens register signers, who sign the balances users are paid from; only a DAO vote replaces the check."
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
- id: modulus-setter
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0xa0185f540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Registration: must be called by Gov."
  says: "each setter of the facet that stores the key data refuses anyone but governance"
  for: [justification, action, notes]
- id: modulus-setter-2
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x092d9a910000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Registration: must be called by Gov."
  says: "the second one too"
  for: [notes]
- id: modulus-setter-3
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x74959f290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Registration: must be called by Gov."
  says: "and the third"
  for: [notes]
- id: custodian-setter
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0xf5004d040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Registration: must be called by Gov."
  says: "a setter of the custodian facet refuses anyone but governance"
  for: [notes]
- id: quorum-setter
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x29f103270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Checkpoint: must be called by Gov."
  says: "the checkpoint settings are governance's too"
  for: [notes]
- id: modulus-facet
  bytecode: "0xf543ce429ec47e0506f0562ee376c29c119d3554"
  has: "526567697374726174696f6e3a206d6f64756c7573206d757374206265203338"
  says: "that facet checks the size of the modulus it stores"
  for: [notes]
- id: checkpoint-info
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x48aa2bc0"
  is: "0x00000000000000000000000000000000000000000000000000000000000000330000000000000000000000000000000000000000000000000000000000000002"
  says: "a checkpoint needs two signers and 51 percent"
  for: [what, justification, notes]
- id: checkpoint-signed
  tx: "0x2bdb5ba173c5636331d80bb3dbb387062626f25eef401737e97c6297a6a9d727"
  to: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  ok: true
  says: "an operator posted a checkpoint signed by registered signers"
  for: [what, notes]
- id: withdraw-runs
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x90f757200000000000000000000000000000000000000000000002a0fd7a0dd9a4f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e3f5e29000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001994c50ae7868d6548449585066af1eba2239d31f7e27f5f4c36cabd163d780e9cc3d8b2e50afb76b0f2538b7830be50946fe5c175772c8d06755c8475d3762789cbd9dfa528250ce7b9e54d28962615b5b0af5ac028c1a088046a64141bd425fefce366e860216f650cffbd1532cf966e0b84c3299db6d008da4110c6a7bd3c4a3012dfaab6c2bd64d2650f82a5f08b98ffbc27969a8e834603758470c4f61140f84d4842394ac477c034c6650f97c939e6f6bb03f8271b405e87530c54e79bf39663a9491224b5379f01a0c191450fab0babd62b555074dc56813559d3368fd2ba4e9ec7d49a360e2c2a9ae096a400750fba5d21e0d7bed5ce8152e8acbc9ac11882733f7ad114b9011bba6a720714c2c7950fcd8a674b4f34aed1d794b49dfd99dbcb92ec5710bb75bde166f3bfb4b4c23b5fd50fdb12d45b4d64a20a450012e7d387335b658cf461ba7b726d72b039037d5fa478450fec576b96b46f2ab13d7a8b24ef9137286fbc5e08cf92bad4921c6d74f434813a350ff356351cf219db29ae2cb6e09ba613a5b58bce2b7432d6e4715b8b6a899cf6e8900000000000000"
  from: "0xe24390e8c71dfa7a7df7a0616825b06823b21658"
  at: 24743990
  is: "0x"
  says: "one block before it was sent, a user's real withdrawal goes through"
  for: [what, justification, notes]
- id: withdraw-altered
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  data: "0x90f757200000000000000000000000000000000000000000000002a0fd7a0dd9a4f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e3f5e29100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001994c50ae7868d6548449585066af1eba2239d31f7e27f5f4c36cabd163d780e9cc3d8b2e50afb76b0f2538b7830be50946fe5c175772c8d06755c8475d3762789cbd9dfa528250ce7b9e54d28962615b5b0af5ac028c1a088046a64141bd425fefce366e860216f650cffbd1532cf966e0b84c3299db6d008da4110c6a7bd3c4a3012dfaab6c2bd64d2650f82a5f08b98ffbc27969a8e834603758470c4f61140f84d4842394ac477c034c6650f97c939e6f6bb03f8271b405e87530c54e79bf39663a9491224b5379f01a0c191450fab0babd62b555074dc56813559d3368fd2ba4e9ec7d49a360e2c2a9ae096a400750fba5d21e0d7bed5ce8152e8acbc9ac11882733f7ad114b9011bba6a720714c2c7950fcd8a674b4f34aed1d794b49dfd99dbcb92ec5710bb75bde166f3bfb4b4c23b5fd50fdb12d45b4d64a20a450012e7d387335b658cf461ba7b726d72b039037d5fa478450fec576b96b46f2ab13d7a8b24ef9137286fbc5e08cf92bad4921c6d74f434813a350ff356351cf219db29ae2cb6e09ba613a5b58bce2b7432d6e4715b8b6a899cf6e8900000000000000"
  from: "0xe24390e8c71dfa7a7df7a0616825b06823b21658"
  at: 24743990
  reverts_with: "Stake: Did not recover state root"
  says: "with its balance changed it is refused: it must match the signed state root"
  for: [what, justification, notes]
- id: withdraw-tx
  tx: "0xc36b4d41850a2beb84fa8c7fa3f08a17ce0d30163db2fe015e4f9c731d3e0b78"
  to: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  ok: true
  says: "a user's withdrawal was paid from the diamond this way"
  for: [whose, what, notes]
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

DerivaDEX admits exchange operators on an Intel token signed with RSA-3072. Forging that signature lets an approved custodian register a signer of its choosing. Two registered signers can post a checkpoint, and withdrawals are paid from it, so forged tokens can take users' money.

## Evidence

- [register](https://etherscan.io/address/0x60b2e9277eb7890b8b143671f4c8bd3201e25e73) reads the token's SGX claims and checks its signature with the modexp precompile.
- [A registration](https://etherscan.io/tx/0x386629b150ec38191a23a235d2c5f2fca1b6afb3ae44b1bd2bc5be718b2c9a00) carries a token whose header names RS256 and Intel Trust Authority's keys, with a 384-byte signature.
- [diamondCut](https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code) needs the admin, which is the diamond itself: only governance can replace the facet.

## Reviewer notes

### Mechanism

The diamond (DerivaDEX, verified) routes register(bytes32,bytes,bytes) (selector 0xebc1b8ff) to facet 0x60b2e927 (unverified). The call carries a role (bytes32 "exchange-operator"), an Intel Trust Authority JWT (RS256, kid 9612356c..., attester_type SGX) and its 384-byte RSA signature. The facet parses the token's claims (sgx_mrenclave, sgx_isvsvn, sgx_report_data, attester_runtime_data), checks the signature with modexp (bytes 60056107d05a03fa), and records the signer bound in the report data. The facet also refuses a sender that is not an approved custodian (its revert reasons). RSA-3072 falls to a quantum computer, so a forged token would admit a signer of the forger's choosing. The admin is the diamond itself (getAdmin), so a fix is a governance vote and a diamond cut.

### Checks

- What a signer can release: checkpoints (0x65f1ec1e) carry the registered signers' signatures; two signers and 51 percent pass one (`checkpoint-info`). A withdrawal (0x90f75720) proves its amount against the checkpoint's state root, so a false checkpoint pays out the diamond's funds.
- A forger also has to send as an approved custodian, whose own account is an ECDSA key a quantum computer derives as well.
- Intel's modulus is stored by facet 0xf543ce42, and custodians are approved by facet 0xd7d28b9b; the setters answer only to governance.
- eth_getCode at block 26,598,000: 5,883 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x6fb8aa6fc6f27e591423009194529ae126660027: verified, name DerivaDEX
- value at block 26,598,000: 0.00 ETH + 4 priced tokens = $440,350
- The signature is 384 bytes (RSA-3072); the token's header names RS256 and Intel Trust Authority (kid 9612356c...).
- Found by a structlog scan of callers of the modexp precompile (task #1139); the register transaction used 10,471,947 gas.
- The facet is unverified: its function, claims and modexp call are read from its bytecode and from a registration transaction's calldata.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: for #1341 the signature is 384 bytes (RSA-3072) and the register transaction used 10,471,947 gas; the RSA-3072 category and the checkpoint threshold stay open, so the entry stays a candidate.
- 2026-12-10: second reading for #1448; stays a candidate. Registration also needs an approved custodian (facet revert reasons); the key's location narrowed to storage.
- 2026-12-29: the questions are answered from the facets' bytecode and reverts; the rating stays MEDIUM, a governance vote. The category is the pattern's (AGENTS.md) (#6034).
- 2026-12-30: the check that shows whose money it is now says so (#209).
