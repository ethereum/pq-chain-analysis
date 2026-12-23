---
id: themambasofficial-101cfc08-rotate-signer-before-migrating
format: 2
title: 'TheMambasOfficial: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale window has passed. If the owner moves it, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  name: TheMambasOfficial
  code: verified
  code_url: https://etherscan.io/address/0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ba2e8a52700f2eddd27f1d611704940cf3d36f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: TheMambasOfficial.sol
  line: 1114
  has: return signerAddress == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),
    v, r,
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: TheMambasOfficial.sol
  line: 1092
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dormant-condition
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: 'TheMambasOfficial.sol'
  line: 1136
  has: 'require(preSaleIsActive(), "Pre-sale is not active.");'
  says: 'preSaleMint needs the presale window'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-window
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: 'TheMambasOfficial.sol'
  line: 1105
  has: 'return preSaleStartTimestamp <= block.timestamp && publicSaleStartTimestamp > block.timestamp;'
  says: 'The window closes at the public start'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-public-start
  call: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  fn: 'publicSaleStartTimestamp()(uint32)'
  is: '1638334800'
  says: 'The public start is 1638334800 (December 2021)'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-supply
  call: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  fn: 'totalSupply()(uint32)'
  is: '74'
  says: '74 tokens exist'
  for:
  - what
  - notes
- id: dormant-cap
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: 'TheMambasOfficial.sol'
  line: 1077
  has: 'uint32 public constant preSaleMaxSupply = 2000;'
  says: 'The presale cap is 2000'
  for:
  - what
  - notes
- id: dormant-setter
  source: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  file: 'TheMambasOfficial.sol'
  line: 1100
  has: 'function setPublicSaleStartTimestamp(uint32 timestamp) public onlyOwner {'
  says: 'The owner can move the public start'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a'
  fn: 'owner()(address)'
  is: '0x2ba2e8a52700f2eddd27f1d611704940cf3d36f0'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x2ba2e8a52700f2eddd27f1d611704940cf3d36f0'
  is: 'delegation'
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: 'The owner is an account with an EIP-7702 delegation'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x2ba2e8a52700f2eddd27f1d611704940cf3d36f0'
  min: 1
  says: 'The owner has sent transactions by the block'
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
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint shut: publicSaleStartTimestamp 1638334800 passed (line 1105); owner's setPublicSaleStartTimestamp reopens; setSignerAddress (line 1092); no 1271"
  claims: "0393e47c44825be460913152b8de7a9980046703ea2ebc643acf5611f454404a"
related: []
---

## What happens

TheMambasOfficial's preSaleMint is dormant: its window ended when the public sale began in 2021. The owner can move the public start later; presale mints then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a#code) runs only before the public sale start, then checks an ECDSA signature against the stored signer.
- [setPublicSaleStartTimestamp and setSignerAddress](https://etherscan.io/address/0x101cfc0850d25295a70e32b8faf1fb475d8c6c6a#code) move the public start and replace the signer; only the owner can call them.
- The public start is 1638334800; the owner is [0x2ba2…36f0](https://etherscan.io/address/0x2ba2e8a52700f2eddd27f1d611704940cf3d36f0), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

isValidAccessMessage (TheMambasOfficial.sol, line 1112) recovers a signer on line 1114 and tests it on line 1114 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (TheMambasOfficial.sol, line 1092) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp is 1638334800 (passed), so preSaleIsActive (line 1105) is false and preSaleMint fails at line 1136; 74 of 2,000 presale tokens exist. The owner, an account with an EIP-7702 delegation that has sent transactions, can move the start with setPublicSaleStartTimestamp (line 1100); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the passed presale window and the owner's setPublicSaleStartTimestamp that reopens it; migration notice and rating stand.
