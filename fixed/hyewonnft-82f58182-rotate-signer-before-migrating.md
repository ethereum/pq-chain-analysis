---
id: hyewonnft-82f58182-rotate-signer-before-migrating
format: 2
title: 'HyewonNft: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its last round has ended. If the owner starts a new one, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  name: HyewonNft
  code: verified
  code_url: https://etherscan.io/address/0x82f58182be996df3f8b9922dfa0e8f8acf71f76c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  file: contracts/HyewonNft.sol
  line: 879
  has: return ecrecover(hash, v, r, s) == _signer;
  says: _verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  file: contracts/HyewonNft.sol
  line: 761
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state-condition
  source: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  file: contracts/HyewonNft.sol
  lines:
  - 782
  - 783
  has: revert MintingNotAllowed();
  says: whitelistMint reverts unless the round is in its minting state
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-state
  call: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  fn: getState()(uint8)
  is: '3'
  says: The state is 3 (END_MINTING) at the block, not 2 (ON_MINTING)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-setter
  source: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  file: contracts/HyewonNft.sol
  line: 292
  has: ') external onlyOwner {'
  says: newRound, which the owner alone calls, starts a round with new times
  for:
  - what
  - action
  - evidence-2
  - notes

- id: owner
  call: '0x82f58182be996df3f8b9922dfa0e8f8acf71f76c'
  fn: owner()(address)
  is: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  says: The owner can reopen the sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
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
  note: "tools/verify_card.py, another model, from --prepare: getState is 3 (END_MINTING), whitelistMint needs ON_MINTING (HyewonNft.sol:782); owner newRound and updateSigner; ecrecover match line 879"
  claims: "b526ac17c7518f4511154376418975de01c951c998b40136a7c07dfa72d39fd5"
related: []
---

## What happens

HyewonNft's whitelist mint is dormant: it runs only while a round is minting, and the last round has ended. The owner can start a new round; then whitelist mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x82f58182be996df3f8b9922dfa0e8f8acf71f76c#code) runs only while the round is minting, then checks an ECDSA signature against the stored signer.
- [newRound and updateSigner](https://etherscan.io/address/0x82f58182be996df3f8b9922dfa0e8f8acf71f76c#code) start a new round and replace the signer; only the owner can call them.
- The round has ended; the owner is [0x457c…33e1](https://etherscan.io/address/0x457cb106060ea01e996f85c1ac7e8612c74433e1), an account without code.

## Reviewer notes

### Mechanism

_verifySig (contracts/HyewonNft.sol, line 873) recovers a signer on line 879 and tests it on line 879 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/HyewonNft.sol, line 761) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signature path is dormant: whitelistMint, the one caller of _verifySig, needs getState() 2 (ON_MINTING) and it is 3 (END_MINTING). The owner (no code, 34 transactions) can call newRound.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended round and how it reopens; migration notice and rating stand.
