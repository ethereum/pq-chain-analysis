---
id: survivalape-acfdbd07-rotate-signer-before-migrating
format: 2
title: 'SurvivalApe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  name: SurvivalApe
  code: verified
  code_url: https://etherscan.io/address/0xacfdbd07ed74bae426178185710d1dde9660cb9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a8320fae2035fa2bd672842fc9d0d3e99cd9910'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  file: contracts/SurvivalApe.sol
  line: 116
  has: address signerOwner = signatureWallet(msg.sender, _wlType, _mintAmount, _signature);
  says: preSaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  file: contracts/SurvivalApe.sol
  line: 117
  has: require(signerOwner == signer, "Not authorized to mint");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  file: contracts/SurvivalApe.sol
  line: 209
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x12035218023dfdd023c291ff72ad695bd52b1750'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  file: contracts/SurvivalApe.sol
  line: 104
  has: 'require(preSaleIsActive, "presale not open");'
  says: preSaleMint needs preSaleIsActive before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  fn: preSaleIsActive()(bool)
  is: 'false'
  says: preSaleIsActive is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  file: contracts/SurvivalApe.sol
  lines:
  - 221
  - 222
  has: 'function setPreSaleState(bool newState) external onlyOwner { preSaleIsActive = newState;'
  says: The owner can turn the presale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xacfdbd07ed74bae426178185710d1dde9660cb9f'
  fn: owner()(address)
  is: '0x5a8320fae2035fa2bd672842fc9d0d3e99cd9910'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x5a8320fae2035fa2bd672842fc9d0d3e99cd9910'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x5a8320fae2035fa2bd672842fc9d0d3e99cd9910'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint needs preSaleIsActive (off, SurvivalApe.sol:104) then signer match (116-117); owner codeless can setPreSaleState and setSigner"
  claims: "ebcafa4575aa676571bd45d9723e238400de391c2a7d739cb70ad9bb5024e789"
related: []
---

## What happens

SurvivalApe's signed preSaleMint is dormant: the presale is off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [preSaleMint](https://etherscan.io/address/0xacfdbd07ed74bae426178185710d1dde9660cb9f#code) needs preSaleIsActive on before its ECDSA signature against the stored signer is accepted.
- [setPreSaleState](https://etherscan.io/address/0xacfdbd07ed74bae426178185710d1dde9660cb9f#code) reopens the path; only the owner can call it. setSigner replaces the signer.
- preSaleIsActive is off; the owner is [0x5a83…9910](https://etherscan.io/address/0x5a8320fae2035fa2bd672842fc9d0d3e99cd9910), an account without code.

## Reviewer notes

### Mechanism

preSaleMint (contracts/SurvivalApe.sol, line 97) recovers a signer on line 116 and tests it on line 117 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SurvivalApe.sol, line 209) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleIsActive is off and preSaleMint (line 104) needs it before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPreSaleState (line 221); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale flag that is off and the owner's setPreSaleState that reopens it; migration notice and rating stand.
