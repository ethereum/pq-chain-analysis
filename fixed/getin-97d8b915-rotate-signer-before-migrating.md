---
id: getin-97d8b915-rotate-signer-before-migrating
format: 2
title: 'GetIn: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed mint is shut with an unset signer; if the owner sets one, a signer with real code breaks it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  name: GetIn
  code: verified
  code_url: https://etherscan.io/address/0x97d8b91575dedc1122e09c88d4668296434c3006#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer with setSigner only if the mint is needed, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  file: contracts/SignedTokenVerifier.sol
  line: 69
  has: getAddress(_salt, _ticketId, _purchaseUsersId, _token, _address) ==
  says: verifyTokenForAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  file: contracts/Get-In.sol
  line: 43
  has: function setSigner
  says: setSigner changes the signer
  for: [action, evidence-2, justification, what]
- id: shut-signer-slot
  storage: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  slot: '0xa'
  is: 0
  says: 'slot 10, the stored signer, reads 0 at the block'
  for: [what, evidence-2, justification, notes]
- id: shut-verify-executed
  call: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  fn: 'verifyTokenForAddress(string,uint256[],uint256[],bytes,address)(bool)'
  args: ['x', [1], [1], '0x0bc233fd29c535290b689492ce5691b77b1bd8993a1e2791047c482d1fb745e475dc339847c51e8cd4cb659bd808e62f8072311f06682461469ddad1557d186e1b', '0x1234567890123456789012345678901234567890']
  is: false
  says: a well-formed signature from a live key still returns false while the signer slot is unset
  for: [what, justification, notes]
- id: shut-mint-executed
  call: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  fn: 'mint(uint256,uint256,bytes,string)'
  args: [1, 1, '0x0bc233fd29c535290b689492ce5691b77b1bd8993a1e2791047c482d1fb745e475dc339847c51e8cd4cb659bd808e62f8072311f06682461469ddad1557d186e1b', 'x']
  from: '0x1234567890123456789012345678901234567890'
  reverts_with: 'Unauthorized'
  says: mint reverts Unauthorized for a well-formed signature while the signer slot is unset
  for: [what, justification, notes]
- id: shut-paused
  call: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  fn: 'paused()(bool)'
  is: false
  says: the contract is not paused at the block
  for: [notes]
- id: owner-call
  call: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  fn: 'owner()(address)'
  is: '0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4'
  says: the owner at the block is 0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4
  for: [what, evidence-3, notes]
- id: owner-code
  code: '0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4'
  is: empty
  says: the owner's account has no code
  for: [evidence-3, notes]
- id: owner-nonce
  nonce: '0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4'
  is: 8
  says: the owner has sent transactions
  for: [evidence-3, notes]
- id: reopen-initialize
  source: '0x97d8b91575dedc1122e09c88d4668296434c3006'
  file: contracts/Get-In.sol
  line: 35
  has: 'function initialize(string memory baseURI, address _signer) public {'
  says: the public initialize sets an owner and a signer, unguarded
  for: [evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyTokenForAddress (SignedTokenVerifier.sol:69) compares an ECDSA recovery to stored _signer, no 1271 selector; owner-only setSigner (Get-In.sol:43) rotates it, owner is a live EOA."
  claims: "0afb36116a955497668f213089315e49f0f28cf97f2cadbff51d5eeff2a73011"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The unset signer slot and the two executed calls (verify false, mint Unauthorized) settle the shut state; owner reads settle who reopens via setSigner or the public initialize."
  claims: "6b5f1398446349be657ace985255e219b4eed2ffeb6138d3b5e0105e876b2779"
related: []
---

## What happens

GetIn's mint checks the stored signer's ECDSA signature and reverts Unauthorized for everyone while the signer slot is unset, as at the block. The owner can set a signer with setSigner; then a signer whose account takes real code breaks mint. Delegated accounts still verify. Rotate first.

## Evidence

- [verifyTokenForAddress](https://etherscan.io/address/0x97d8b91575dedc1122e09c88d4668296434c3006#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x97d8b91575dedc1122e09c88d4668296434c3006#code) changes the signer; only the owner can call it. The signer slot reads 0 at the block, and a well-formed signature from another key still fails.
- The owner at the block is [0xa5b221…dd4](https://etherscan.io/address/0xa5b221c871fba7fffdb60f97685f5bbc74f79dd4), an account without code; the public initialize (line 35) can also set an owner and a signer.

## Reviewer notes

### Mechanism

verifyTokenForAddress (contracts/SignedTokenVerifier.sol, line 61) recovers a signer on line 69 and tests it on line 69 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/SignedTokenVerifier.sol, line 16) writes it, called by setSigner. The signer sits in storage slot 10; it reads 0 at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the signer slot (10) reads 0 at the block, so verifyTokenForAddress returns false and mint reverts Unauthorized even for a well-formed signature from a live key (both executed; their ECDSA reverts on a recovery to zero, so nothing passes while the slot is unset). The contract is not paused. The owner, 0xa5b221…dd4 (nonce 8, no code), can set a signer with setSigner (line 43); the public initialize (line 35, no guard) can also set an owner and a signer. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset signer and how the owner, or anyone through initialize, reopens; migration notice and rating stand.
