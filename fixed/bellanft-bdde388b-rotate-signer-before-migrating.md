---
id: bellanft-bdde388b-rotate-signer-before-migrating
format: 2
title: 'BellaNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The allow-list sale ended. If the owner moves its end, a signer with real code breaks it; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  name: BellaNFT
  code: verified
  code_url: https://etherscan.io/address/0xbdde388b752e44936eff56dd6784a1f87497ac10#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80172b72a4516d5f02dd1205bbcf3d5461591437'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  file: contracts/Bella.sol
  line: 129
  has: require((ECDSA.recover(x, signature) == SIGNER),"error sign");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  file: contracts/Bella.sol
  line: 176
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0be1a47ada1a649ffae7f3927afd10568297a7a8'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: end-condition
  source: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  file: contracts/Bella.sol
  line: 124
  has: require((getDate()<SELL_END_TIME),"timeout");
  says: whitelistMint runs only before the end time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: date-is-now
  source: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  file: contracts/ERC721A.sol
  lines:
  - 149
  - 151
  has: function getDate() internal view returns(uint){ uint time = block.timestamp; return(time);
  says: getDate is the block time
  for:
  - what
  - notes
- id: end-time
  call: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  fn: SELL_END_TIME()(uint256)
  is: '1676602740'
  says: The end time is 2023-02-17, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  fn: SUPPLY()(uint48)
  is: '792'
  says: 792 of 1,800 tokens are minted
  for:
  - notes
- id: allow-used
  call: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  fn: ALLOW_SUPPLYED()(uint48)
  is: '0'
  says: No allow-list token is used
  for:
  - notes
- id: end-setter
  source: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  file: contracts/Bella.sol
  lines:
  - 237
  - 241
  has: function setEndTime(uint _time) external onlyOwner { SELL_END_TIME = _time;
  says: The owner can move the end time
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xbdde388b752e44936eff56dd6784a1f87497ac10'
  fn: owner()(address)
  is: '0x80172b72a4516d5f02dd1205bbcf3d5461591437'
  says: The owner can move the end time and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x80172b72a4516d5f02dd1205bbcf3d5461591437'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x80172b72a4516d5f02dd1205bbcf3d5461591437'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint needs time < SELL_END_TIME (Bella.sol:124), ended 2023-02-17; owner EOA can setEndTime and setSigner (lines 176,237)"
  claims: "40546940927ff8a9321ce02b1d1b82f0f329a4d8bddf6503fdb48030e5f22b8c"
related: []
---

## What happens

BellaNFT's only signed function, whitelistMint, is closed: its sale end time has passed. The owner can move that time; then it needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xbdde388b752e44936eff56dd6784a1f87497ac10#code) runs only before the sale end time and recovers the signature with ECDSA against the stored signer.
- [setSigner and setEndTime](https://etherscan.io/address/0xbdde388b752e44936eff56dd6784a1f87497ac10#code) replace the signer and move the end time; only the owner can call them.
- The end time is 2023-02-17; the owner is [0x8017…1437](https://etherscan.io/address/0x80172b72a4516d5f02dd1205bbcf3d5461591437), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Bella.sol, line 118) recovers a signer on line 129 and tests it on line 129 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Bella.sol, line 176) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SELL_END_TIME() is 1676602740 (2023-02-17), long before the block, and whitelistMint requires block.timestamp < SELL_END_TIME (line 124). The other limits leave room: 792 of 1,800 minted, 0 of 1,700 allow-list tokens used. The owner, an account without code that has sent transactions, can move the end time with setEndTime (lines 237-241); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the passed sale end time and the owner's way to move it; migration notice and rating stand.
