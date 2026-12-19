---
id: petopia-c31d52a0-rotate-signer-before-migrating
format: 2
title: 'Petopia: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims are off: all tokens are minted. If a minter adds tokens, a signer with real code breaks signed claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  name: Petopia
  code: verified
  code_url: https://etherscan.io/address/0xc31d52a017e523164ba0a09ac19385c10bc2b890#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  file: contracts/SignatureAction.sol
  line: 27
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  file: contracts/SignatureAction.sol
  line: 28
  has: success = !executed[_req.uid] && _isAuthorizedSigner(signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  file: contracts/Petopia.sol
  lines:
  - 143
  - 144
  has: 'if (tokenIdToMint + quantity > nextTokenIdToLazyMint) { revert("!Tokens");'
  says: claimWithSignature, the signed entry, reverts unless a lazy-minted token is left to mint
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  data: '0x7a70a8950000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '!Tokens'
  says: At the block a claim of one token reverts with !Tokens before the signature is read, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-supply
  call: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  fn: totalSupply()(uint256)
  is: 50
  says: 50 tokens are minted at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  file: contracts/Petopia.sol
  lines:
  - 114
  - 118
  has: 'function lazyMint( uint256 _amount, string calldata _baseURIForTokens, bytes calldata _data ) external onlyRole(MINTER_ROLE) returns (uint256 batchId) {'
  says: A holder of the minter role can lazy-mint more tokens with lazyMint
  for:
  - what
  - evidence-2
  - notes
- id: minter
  call: '0xc31d52a017e523164ba0a09ac19385c10bc2b890'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd8d7cc55608e0a72d18737852b89b8388d04870f'
  is: true
  says: 0xd8d7cc55608e0a72d18737852b89b8388d04870f holds the minter role and can reopen claims
  for:
  - what
  - evidence-2
  - notes
- id: minter-code
  code: '0xd8d7cc55608e0a72d18737852b89b8388d04870f'
  is: empty
  says: The minter is an account without code
  for:
  - what
  - notes
- id: minter-nonce
  nonce: '0xd8d7cc55608e0a72d18737852b89b8388d04870f'
  min: 1
  says: The minter has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSignature (Petopia.sol:129-147) checks a MINTER_ROLE signer via ECDSA; a one-token claim reverts !Tokens at the block, and a live MINTER_ROLE EOA can lazyMint (114-118) to reopen"
  claims: "fb15dd4466f96ed660169b9824dcb48bd18aff3e7fac65524b508a0b13bb7044"
related: []
---

## What happens

Petopia checks a signing-role holder's ECDSA signature for claims, but claims are off: every lazy-minted token is minted. A minter can lazy-mint more; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [verify](https://etherscan.io/address/0xc31d52a017e523164ba0a09ac19385c10bc2b890#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [lazyMint](https://etherscan.io/address/0xc31d52a017e523164ba0a09ac19385c10bc2b890#code) adds tokens to claim, and only a minter can call it; claims are off because every token is minted. grantRole changes who may sign.

## Reviewer notes

### Mechanism

verify (contracts/SignatureAction.sol, line 21) recovers a signer on line 27 and tests it on line 28 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 50 and a claim of one token reverts with !Tokens (contracts/Petopia.sol, line 143) before the signature is read, so claimWithSignature cannot run. A holder of the minter role can lazy-mint more tokens with lazyMint (line 114, onlyRole(MINTER_ROLE)); 0xd8d7cc55608e0a72d18737852b89b8388d04870f, an account without code that has sent transactions, holds that role, so the path is not closed for good. No signature recovery by this address is on record; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
