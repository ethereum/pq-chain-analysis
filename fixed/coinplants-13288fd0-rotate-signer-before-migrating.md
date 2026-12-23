---
id: coinplants-13288fd0-rotate-signer-before-migrating
format: 2
title: 'CoinPlants: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistBuy is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  name: CoinPlants
  code: verified
  code_url: https://etherscan.io/address/0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6490fb050a13f8305aee7346422b0dcb273d0b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: contracts/CoinPlants.sol
  line: 74
  has: )).recover(signature) == signer, "SIG_FAILED");
  says: whitelistBuy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: contracts/CoinPlants.sol
  line: 105
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  fn: signer()(address)
  is: '0xea001cbf1389ae4cf36ae0f8b11018bc7a812c37'
  says: The signer it keeps in storage is 0xea001cbf1389ae4cf36ae0f8b11018bc7a812c37 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xea001cbf1389ae4cf36ae0f8b11018bc7a812c37'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: CoinPlants.sol
  line: 68
  has: require(currentState == SaleState.PRESALE, "NOT_LIVE");
  says: whitelistBuy runs only in the presale
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-closed
  call: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  fn: currentState()(uint8)
  is: 0
  says: The sale state is the first one, CLOSED, at the block
  for:
  - what
  - evidence-3
  - notes
- id: state-setter
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: CoinPlants.sol
  lines:
  - 101
  - 102
  has: function setState(SaleState _state) external onlyOwner { currentState = _state;
  says: The owner can open the presale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  fn: owner()(address)
  is: '0xc6490fb050a13f8305aee7346422b0dcb273d0b8'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: 'CoinPlants.sol'
  line: 68
  has: 'require(currentState == SaleState.PRESALE, "NOT_LIVE");'
  says: 'whitelistBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  fn: 'currentState()(uint8)'
  is: 0
  says: 'currentState at the block: whitelistBuy is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  file: 'CoinPlants.sol'
  lines: [101, 102]
  has: 'function setState(SaleState _state) external onlyOwner { currentState = _state;'
  says: 'the owner can set the state it needs with setState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3'
  fn: 'owner()(address)'
  is: '0xc6490fb050a13f8305aee7346422b0dcb273d0b8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistBuy compares ECDSA recover with stored signer (CoinPlants.sol:74), no 1271 selectors; owner-only setSigner (line 105) rotates it; signer 0xea00\u20262c37 has no code."
  claims: "7326227338ed06a5d94713149768068c57d13bbd6e1733887350fe661a401727"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistBuy needs PRESALE (CoinPlants.sol:68) and currentState() is 0 (CLOSED); the owner can open it with setState (line 101)."
  claims: "7cd2e528780f9a9ac612941f9d3c8fdf539bfaf128cffcf15326776c2002cb6d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistBuy is shut at the block (currentState() read; CoinPlants.sol:68); the owner can reopen it with setState (line 101); recovery against the signer, no 1271 selector."
  claims: "cbe2083e9934789566adf2a3a7bc80b1c51d7947686fb62da03b3fc11776cf19"
related: []
---

## What happens

CoinPlants's whitelistBuy checks the stored signer's ECDSA signature and is shut at the block: currentState is not in the state whitelistBuy needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistBuy](https://etherscan.io/address/0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3#code) runs only in the presale and recovers the signature with ECDSA against the stored signer.
- [setState and setState](https://etherscan.io/address/0x13288fd0e2a2aa38a58e44057b2cb4642a47dbf3#code) change the signer and reopen whitelistBuy, which is shut at the block.
- The sale is closed; the owner is [0xc649…d0b8](https://etherscan.io/address/0xc6490fb050a13f8305aee7346422b0dcb273d0b8), an account without code.

## Reviewer notes

### Mechanism

whitelistBuy (contracts/CoinPlants.sol, line 67) recovers a signer on line 74 and tests it on line 74 against the signer it keeps in storage (signer() returns 0xea001cbf1389ae4cf36ae0f8b11018bc7a812c37). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CoinPlants.sol, line 105) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 0 (CLOSED) and whitelistBuy requires PRESALE (line 68). The owner, an account without code that has sent transactions, can open it with setState (line 101); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: currentState() is 0 at the block, so whitelistBuy reverts (line 68). The owner, an account without code that has sent transactions, can set the state it needs with setState (line 101); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed sale and the owner's way to open the presale; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
