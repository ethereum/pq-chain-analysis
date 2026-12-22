---
id: sehemmodularprivatedeals-4b20f19d-rotate-signer-before-migrating
format: 2
title: 'SehemModularPrivateDeals: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693'
  name: SehemModularPrivateDeals
  code: verified
  code_url: https://etherscan.io/address/0x64723cd66fddd06a836dbab11f31e4e3e4321f1d#code
  proxy_of: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  copies: 2
  family: 277a4f5fc9e4e43de6fd5f562843a8f3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setIdentityAttestor before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  file: contracts/modular/SHMCommunityDeals.sol
  line: 37
  has: require(ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(digest),signature)==identityAttestor,"Invalid
    id
  says: createCommunityDeal recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  file: contracts/modular/SHMCommunityDeals.sol
  line: 25
  has: function setIdentityAttestor
  says: setIdentityAttestor changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693'
  fn: identityAttestor()(address)
  is: '0x3ca35d77863dca818e701f04ebc7543306a2c4ce'
  says: The signer it keeps in storage is 0x3ca35d77863dca818e701f04ebc7543306a2c4ce at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3ca35d77863dca818e701f04ebc7543306a2c4ce'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-locked
  source: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  file: contracts/modular/SehemModularPrivateDeals.sol
  line: 8
  has: function _authorizeUpgrade(address) internal pure override {revert("Rules locked");}
  says: the running implementation's upgrade hook reverts with no condition, so upgradeToAndCall can never pass
  for:
  - upgradeable
  - notes
- id: upgrade-reverts
  call: '0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Rules locked
  says: an upgrade call through the proxy reverts at that hook
  for:
  - upgradeable
- id: running-impl
  storage: '0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x64723cd66fddd06a836dbab11f31e4e3e4321f1d'
  says: that implementation is the one the proxy runs
  for:
  - upgradeable
- id: no-proxy-admin
  storage: '0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the proxy has no EIP-1967 admin, so no admin can replace the implementation another way
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recovery (SHMCommunityDeals.sol:37), owner-only setIdentityAttestor (25), and the always-reverting _authorizeUpgrade (SehemModularPrivateDeals.sol:8) all hold on the node"
  claims: "1f390130f16046a056ebaacd6f29681dc7d9e2769104e5c5a01834c86d3b35ef"
related: []
---

## What happens

SehemModularPrivateDeals accepts a call to createCommunityDeal only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setIdentityAttestor changes the signer.

## Evidence

- [createCommunityDeal](https://etherscan.io/address/0x64723cd66fddd06a836dbab11f31e4e3e4321f1d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setIdentityAttestor](https://etherscan.io/address/0x64723cd66fddd06a836dbab11f31e4e3e4321f1d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x3ca3…c4ce](https://etherscan.io/address/0x3ca35d77863dca818e701f04ebc7543306a2c4ce), an account without code.

## Reviewer notes

### Mechanism

createCommunityDeal (contracts/modular/SHMCommunityDeals.sol, line 33) recovers a signer on line 37 and tests it on line 37 against the signer it keeps in storage (identityAttestor() returns 0x3ca35d77863dca818e701f04ebc7543306a2c4ce). Neither isValidSignature selector is in the code, so that account is never asked. setIdentityAttestor (contracts/modular/SHMCommunityDeals.sol, line 25) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Not upgradeable: the proxy (ERC1967Proxy, no admin slot) runs 0x6472…1f1d, whose `_authorizeUpgrade` (SehemModularPrivateDeals.sol line 8) reverts "Rules locked" with no condition; no other function writes the implementation. The fix named here, setIdentityAttestor, does not need an upgrade.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 2 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: upgradeable corrected from yes to no on issue 346 (the UUPS hook always reverts); rating unchanged, as a migration notice is INFORMATIONAL whoever can upgrade.
