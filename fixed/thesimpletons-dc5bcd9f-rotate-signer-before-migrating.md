---
id: thesimpletons-dc5bcd9f-rotate-signer-before-migrating
format: 2
title: 'TheSimpletons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both sale flags are off. The owner can toggle either back on; a signer with real code then breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  name: TheSimpletons
  code: verified
  code_url: https://etherscan.io/address/0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8ec99e97f53b08aae8e0eb5c9dd0a60b7f352457'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  line: 98
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  line: 138
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa8734c4989b880e386517fe8153b6e6920fff6c7'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-condition
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  line: 36
  has: require(isSaleActive == true && isPreSaleActive == false, "Check sale status");
  says: mint requires the public sale flag, before matchAddresSigner is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-condition
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  line: 51
  has: require(isSaleActive == false && isPreSaleActive == true, "Check sale status");
  says: mintPreSale requires the presale flag, before matchAddresSigner is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-off
  call: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  fn: hasSaleStarted()(bool)
  is: 'false'
  says: The public sale flag is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-off
  call: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  fn: hasPreSaleStarted()(bool)
  is: 'false'
  says: The presale flag is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  fn: totalSupply()(uint256)
  is: '121'
  says: 121 of 3,000 tokens exist, room remains
  for:
  - notes
- id: toggle-sale
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  lines:
  - 146
  - 149
  has: 'function toggleSale() external onlyOwner { isPreSaleActive = false; isSaleActive = !isSaleActive;'
  says: The owner can turn the public sale back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: toggle-presale
  source: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  file: contracts/TheSimpletons.sol
  lines:
  - 151
  - 154
  has: 'function togglePreSale() external onlyOwner { isSaleActive = false; isPreSaleActive = !isPreSaleActive;'
  says: The owner can turn the presale back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe'
  fn: owner()(address)
  is: '0x8ec99e97f53b08aae8e0eb5c9dd0a60b7f352457'
  says: The owner is a live account that can reopen either sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8ec99e97f53b08aae8e0eb5c9dd0a60b7f352457'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8ec99e97f53b08aae8e0eb5c9dd0a60b7f352457'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: matchAddresSigner (TheSimpletons.sol:98) checks stored signer; both sale flags off; owner EOA can toggle sales and setSignerAddress (:138); no 1271"
  claims: "9e1018131c3e9b2f20d9cf57a75af034a388599b5dc2eae21bce6989a35689c0"
related: []
---

## What happens

TheSimpletons' two signed mints are dormant: mint needs the sale flag and mintPreSale the presale flag, both off. The owner can toggle either on; the signed path then fails if the stored signer takes real code. EIP-7702 delegations still work. The owner can replace it first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress, toggleSale and togglePreSale](https://etherscan.io/address/0xdc5bcd9fceb2b7c2a224d98b7131efc7abb43dfe#code) replace the signer and turn either sale back on; only the owner can call them.
- Both sale flags are off; the owner is [0x8ec9…2457](https://etherscan.io/address/0x8ec99e97f53b08aae8e0eb5c9dd0a60b7f352457), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/TheSimpletons.sol, line 97) recovers a signer on line 98 and tests it on line 98 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/TheSimpletons.sol, line 138) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both signed mints are dormant: mint (line 36) requires isSaleActive and mintPreSale (line 51) requires isPreSaleActive, and hasSaleStarted() / hasPreSaleStarted() both read false. 121 of 3,000 tokens exist, room remains. The owner, an account without code that has sent transactions, can reopen either with toggleSale (line 146) or togglePreSale (line 151); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both sale flags off, and the owner's toggles that reopen either; migration notice and rating stand.
