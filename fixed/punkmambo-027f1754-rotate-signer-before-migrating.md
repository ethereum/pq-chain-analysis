---
id: punkmambo-027f1754-rotate-signer-before-migrating
format: 2
title: 'PunkMambo: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "getMaxItems() equals totalSupply() (4,001); no positive amount can satisfy it. An operator can raise it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x027f175473f544f22b436a692d248df8c099a627'
  name: PunkMambo
  code: verified
  code_url: https://etherscan.io/address/0x027f175473f544f22b436a692d248df8c099a627#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x027f175473f544f22b436a692d248df8c099a627'
  file: contracts/PunkMambo.sol
  line: 410
  has: return hasRole(SIGNER_ROLE, ECDSA.recover(digest, signature));
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x027f175473f544f22b436a692d248df8c099a627'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x027f175473f544f22b436a692d248df8c099a627'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x027f175473f544f22b436a692d248df8c099a627'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x808e7fe985ee69b08216fe778ff5397028ce8c9f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-mint
  source: '0x027f175473f544f22b436a692d248df8c099a627'
  file: contracts/PunkMambo.sol
  line: 332
  has: require((amount + totalSupply()) <= _maxItems, "TOTAL_SUPPLY");
  says: mint needs amount + totalSupply() within _maxItems, checked after _verify
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-redeem
  source: '0x027f175473f544f22b436a692d248df8c099a627'
  file: contracts/PunkMambo.sol
  line: 289
  has: require(amount + totalSupply() <= _maxItems, "EXCEED_MAX_ITEMS");
  says: redeem needs the same cap, checked after _verify
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: max-items
  call: '0x027f175473f544f22b436a692d248df8c099a627'
  fn: getMaxItems()(uint256)
  is: '4001'
  says: getMaxItems() is 4,001 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: total-supply
  call: '0x027f175473f544f22b436a692d248df8c099a627'
  fn: totalSupply()(uint256)
  is: '4001'
  says: totalSupply() equals getMaxItems() at the block, leaving no room for amount > 0
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x027f175473f544f22b436a692d248df8c099a627'
  file: contracts/PunkMambo.sol
  lines:
  - 146
  - 150
  has: 'function setMaxItems(uint256 maxItems) external onlyRole(OPERATOR_ROLE) { _maxItems = maxItems;'
  says: An OPERATOR_ROLE holder can raise _maxItems
  for:
  - what
  - action
  - evidence-2
  - notes
- id: operator
  call: '0x027f175473f544f22b436a692d248df8c099a627'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x13254ef1c0dd22f054cc5876db0389b4b977a68b'
  is: 'true'
  says: 0x1325…a68b, the deployer, holds OPERATOR_ROLE and can raise the cap
  for:
  - what
  - action
  - evidence-3
  - notes
- id: operator-code
  code: '0x13254ef1c0dd22f054cc5876db0389b4b977a68b'
  is: empty
  says: The operator has no code
  for:
  - evidence-3
  - notes
- id: operator-nonce
  nonce: '0x13254ef1c0dd22f054cc5876db0389b4b977a68b'
  min: 1
  says: The operator's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: totalSupply()==getMaxItems()==4001 blocks mint (l.332) and redeem (l.289); OPERATOR_ROLE holder 0x1325\u2026a68b (EOA) can raise it via setMaxItems (l.146); _verify checks SIGNER_ROLE"
  claims: "a98364eca223901d624ba689c7751ffa7aee9e6965cac495afa71faecb9362ce"
related: []
---

## What happens

mint and redeem both need amount + totalSupply() <= getMaxItems(); totalSupply() already equals getMaxItems() (4,001), so neither can succeed. An OPERATOR_ROLE holder can raise maxItems with setMaxItems; then _verify checks ECDSA against SIGNER_ROLE, failing if that signer takes real code.

## Evidence

- [mint and redeem](https://etherscan.io/address/0x027f175473f544f22b436a692d248df8c099a627#code) both require amount + totalSupply() <= getMaxItems(), after recovering the ECDSA signature.
- [setMaxItems](https://etherscan.io/address/0x027f175473f544f22b436a692d248df8c099a627#code) raises the cap; only an OPERATOR_ROLE holder can call it.
- getMaxItems() and totalSupply() are both 4,001; an OPERATOR_ROLE holder is [0x1325…a68b](https://etherscan.io/address/0x13254ef1c0dd22f054cc5876db0389b4b977a68b), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/PunkMambo.sol, line 405) recovers a signer on line 410 and tests it on line 410 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint and redeem both need amount + totalSupply() <= getMaxItems() (lines 332, 289); getMaxItems() and totalSupply() are both 4,001. An OPERATOR_ROLE holder, an account without code that has sent transactions, can reopen it with setMaxItems (line 146); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the cap equal to supply and the operator's setMaxItems that reopens mint and redeem; migration notice and rating stand.
