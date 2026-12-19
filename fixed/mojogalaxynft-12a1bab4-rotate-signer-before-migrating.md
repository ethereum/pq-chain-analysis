---
id: mojogalaxynft-12a1bab4-rotate-signer-before-migrating
format: 2
title: 'MojoGalaxyNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is not active at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  name: MojoGalaxyNFT
  code: verified
  code_url: https://etherscan.io/address/0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05934c15217e85c3ccc54d610d4491c8d2ef2b6a'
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
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: contracts/MojoGalaxyNFT/Signed.sol
  line: 22
  has: return _signer == _recoverSigner( _createHash( data ), signature );
  says: _isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: contracts/MojoGalaxyNFT/MojoGalaxyNFT.sol
  line: 120
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: MojoGalaxyNFT.sol
  lines:
  - 77
  - 83
  has: else if( cfg.saleState == SaleState.PRESALE ){ require( _signer != address(0), "Invalid signer" ); require( _isAuthorizedSigner( abi.encodePacked(quantity), signature ), "Account not authorized" ); } else{ revert( "sale is not active" );
  says: mint checks the signature only in the presale and reverts when no sale is open
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-none
  call: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  fn: config()(uint64,uint16,uint16,uint16,uint8)
  is:
  - 0
  - 2
  - 2
  - 5555
  - 0
  says: The sale state is the first one, NONE, at the block
  for:
  - what
  - evidence-3
  - notes
- id: config-setter
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: MojoGalaxyNFT.sol
  line: 112
  has: function setConfig( MintConfig calldata newConfig ) external onlyDelegates{
  says: A delegate can set the sale state
  for:
  - what
  - action
  - evidence-2
  - notes
- id: delegate-setter
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: Delegated.sol
  line: 25
  has: function setDelegate( address addr, bool isDelegate_ ) public onlyOwner{
  says: The owner names the delegates
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  fn: owner()(address)
  is: '0x05934c15217e85c3ccc54d610d4491c8d2ef2b6a'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: 'MojoGalaxyNFT.sol'
  lines: [77, 82]
  has: 'else if( cfg.saleState == SaleState.PRESALE ){ require( _signer != address(0), "Invalid signer" ); require( _isAuthorizedSigner( abi.encodePacked(quantity), signature ), "Account not authorized" ); } else{ revert( "sale is not active" );'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  fn: 'config()(uint64,uint16,uint16,uint16,uint8)'
  is: [0, 2, 2, 5555, 0]
  says: 'config at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  file: 'MojoGalaxyNFT.sol'
  line: 112
  has: 'function setConfig( MintConfig calldata newConfig ) external onlyDelegates{'
  says: 'the owner can set the presale state with setConfig'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a'
  fn: 'owner()(address)'
  is: '0x05934c15217e85c3ccc54d610d4491c8d2ef2b6a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Signed.sol:22 compares the ECDSA-recovered signer with the stored _signer, with no 1271 selector; setSigner (MojoGalaxyNFT.sol:120) rotates it, and the delegate/owner is a live EOA."
  claims: "38a3132fb076a15942be2d2f881f4e831bea449df012d33e46a0d60f4da4e76f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks the signature only in PRESALE and reverts with no sale (MojoGalaxyNFT.sol:77-83); config() has saleState 0; a delegate can open it with setConfig (line 112)."
  claims: "e57ca7efa4e258c744713701e1002e652a40494cf1b80174a10d499ffbc5f536"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (config() read; MojoGalaxyNFT.sol:77); the owner can reopen it with setConfig (line 112); recovery against the signer, no 1271 selector."
  claims: "13ec5e92cd9092746026932f98155ef5c05f81bdb2027edf58129393f0f8e417"
related: []
---

## What happens

MojoGalaxyNFT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the sale state is NONE. The owner can set the presale state; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a#code) checks the signature only in the presale and reverts when no sale is open.
- At the block the sale state is NONE; the owner can set the presale state with [setConfig](https://etherscan.io/address/0x12a1bab489f5a75e0ae74ddfdd497e62d63aca7a#code).
- No sale is open; the owner is [0x0593…2b6a](https://etherscan.io/address/0x05934c15217e85c3ccc54d610d4491c8d2ef2b6a), an account without code.

## Reviewer notes

### Mechanism

_isAuthorizedSigner (contracts/MojoGalaxyNFT/Signed.sol, line 21) recovers a signer on line 22 and tests it on line 22 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/MojoGalaxyNFT/Signed.sol, line 29) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: config() has saleState 0 (NONE), so mint reverts on line 83 before any signature. A delegate can open the presale with setConfig (line 112), and the owner, an account without code that has sent transactions, names delegates; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: config() has saleState 0, NONE, so mint reverts at line 82 ("sale is not active"). The owner, an account without code that has sent transactions and a delegate, can set PRESALE with setConfig (line 112); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no sale is open and how a delegate can open the presale; migration notice and rating stand.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
