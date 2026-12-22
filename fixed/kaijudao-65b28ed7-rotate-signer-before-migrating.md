---
id: kaijudao-65b28ed7-rotate-signer-before-migrating
format: 2
title: 'KaijuDAO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale supply is used up. If the owner raises it, a signer with real code breaks presale mints until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  name: KaijuDAO
  code: verified
  code_url: https://etherscan.io/address/0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8a19e96530294523d4f6a9f08bb822420043b4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  file: KaijuDAO.sol
  line: 302
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  file: KaijuDAO.sol
  line: 352
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
  is: delegation
  target: '0xe6cae83bde06e4c305530e199d7217f42808555b'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  file: KaijuDAO.sol
  line: 178
  has: 'require(minted + amount <= MAX_TOKENS_GEN0-remain_airdrops_gen0, "minted out");'
  says: preSaleETH needs room under the sale supply, which the last airdrop is held out of
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition-sos
  source: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  file: KaijuDAO.sol
  line: 212
  has: 'require(minted + amount <= MAX_TOKENS_GEN0-remain_airdrops_gen0, "minted out");'
  says: preSaleSOS has the same limit
  for:
  - what
  - evidence-1
  - notes
- id: minted
  call: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  fn: minted()(uint16)
  is: 9999
  says: 9,999 tokens are minted
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max
  call: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  fn: MAX_TOKENS_GEN0()(uint256)
  is: 10000
  says: The first-generation supply is 10,000
  for:
  - evidence-3
  - notes
- id: airdrops
  call: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  fn: remain_airdrops_gen0()(uint256)
  is: 1
  says: One airdrop is held back, so 9,999 can be sold and no positive amount fits
  for:
  - evidence-3
  - notes
- id: presale-flag
  call: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  fn: preSaleETH(bytes,uint16)
  args:
  - '0x'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'sig invalid'
  says: 'The presale flag is on, so a call gets past it to the signature check'
  for:
  - notes
- id: cap-setter
  source: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  file: KaijuDAO.sol
  lines:
  - 344
  - 345
  has: 'function setSupplyGen0(uint256 supply) public onlyOwner { MAX_TOKENS_GEN0=supply;'
  says: The owner can raise the supply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7'
  fn: owner()(address)
  is: '0xc8a19e96530294523d4f6a9f08bb822420043b4c'
  says: The owner can raise the supply and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc8a19e96530294523d4f6a9f08bb822420043b4c'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc8a19e96530294523d4f6a9f08bb822420043b4c'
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: 9,999 minted with 1 airdrop held of 10,000 so no presale amount fits; owner (no code, nonce 6) can setSupplyGen0 and setSigner"
  claims: "c6bcbe2635248454007195bfc312afc8f0804eb1b49fe00800c1e46fd696e9aa"
related: []
---

## What happens

KaijuDAO's presale mints, its only signed functions, are dormant: the sale supply is used up. The owner can raise it; then presale mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [preSaleETH and preSaleSOS](https://etherscan.io/address/0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7#code) need room under the sale supply and check an ECDSA signature against the stored signer.
- [setSupplyGen0 and setSigner](https://etherscan.io/address/0x65b28ed75c12d8ce29d892de9f8304a6d2e176a7#code) raise the supply and replace the signer; only the owner can call them.
- 9,999 of 9,999 sale tokens are minted; the owner is [0xc8a1…3b4c](https://etherscan.io/address/0xc8a19e96530294523d4f6a9f08bb822420043b4c), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (KaijuDAO.sol, line 298) recovers a signer on line 302 and tests it on line 302 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (KaijuDAO.sol, line 352) writes it. The signer's account holds an EIP-7702 delegation to 0xe6cae83bde06e4c305530e199d7217f42808555b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: minted() is 9,999 and both presale functions (lines 178, 212) need minted + amount within MAX_TOKENS_GEN0 (10,000) less remain_airdrops_gen0 (1). The presale flag is on: a call reaches the signature check. The owner, an account without code that has sent transactions, can raise the supply with setSupplyGen0 (line 344); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the used-up presale supply and the owner's setSupplyGen0 that reopens it; migration notice and rating stand.
