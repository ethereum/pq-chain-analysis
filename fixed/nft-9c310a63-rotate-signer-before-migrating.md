---
id: nft-9c310a63-rotate-signer-before-migrating
format: 2
title: 'NFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sold out: 3,000 of 3,000 minted. If the owner raises the cap, a signer with real code breaks buy; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14#code
  copies: 4
  family: c35192e889f7c8e6649c2a56b4e29e95
  upgradeable: 'no'
  admin: '0x16d2a9516e8ce2c3b99f6f002b643bb9d2ce8b4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  file: contracts/NFT.sol
  line: 171
  has: return _signerAddress == hash.recover(sig);
  says: checkSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  file: contracts/NFT.sol
  line: 209
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  fn: _signerAddress()(address)
  is: '0x0ab094221e13a4c781b908f0916c0ba0538b02b3'
  says: The signer it keeps in storage is 0x0ab094221e13a4c781b908f0916c0ba0538b02b3 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x0ab094221e13a4c781b908f0916c0ba0538b02b3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  file: contracts/NFT.sol
  line: 147
  has: require(nextTokenId + numTokens <= _getMaxSupply(), "Cannot exceed maxSupply");
  says: Every buy mints through _mintTokens, which needs the next token id plus the amount within the stored cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-slot
  storage: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  slot: 11
  is: '0x0000000000000000000000000000000000000000000000000000000000000bb9'
  says: _maxSupply (slot 11, low 16 bytes) is 3,001 and _locked (next byte) is false at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: next-id
  storage: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000bb9'
  says: The _owners array (slot 2) has 3,001 entries, so the next token id is 3,001 and no positive amount fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  fn: totalSupply()(uint256)
  is: '3000'
  says: 3,000 tokens exist at the block
  for:
  - what
  - justification
  - evidence-3
- id: cap-setter
  source: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  file: contracts/NFT.sol
  line: 214
  has: function updateMaxSupply(uint128 maxSupply) public onlyOwner
  says: The owner can raise the cap while the contract is not locked
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14'
  fn: owner()(address)
  is: '0x16d2a9516e8ce2c3b99f6f002b643bb9d2ce8b4c'
  says: The owner can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x16d2a9516e8ce2c3b99f6f002b643bb9d2ce8b4c'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x16d2a9516e8ce2c3b99f6f002b643bb9d2ce8b4c'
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
  note: "tools/verify_card.py, another model, from --prepare: buy's checkSig (NFT.sol:171) is the only recover; next id 3001 = cap 3001, _locked false; live EOA owner can updateMaxSupply and changeSigner"
  claims: "a6cabb7b32ba48eb75caaabb92454310d653e2724a4c0beb76ea022a61e53e7e"
related: []
---

## What happens

NFT sells tokens through buy, which needs the stored signer's ECDSA signature. It is dormant: all 3,000 tokens are minted and the cap is reached. The owner can raise the cap; then buys fail if the signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [buy](https://etherscan.io/address/0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14#code) checks an ECDSA signature against the stored signer, then mints only within the stored cap.
- [updateMaxSupply and changeSigner](https://etherscan.io/address/0x9c310a63ee5352d1cdbec32439ce22f0e89d5e14#code) raise the cap and replace the signer; only the owner can call them.
- 3,000 tokens exist and the cap is reached; the owner is [0x16d2…8b4c](https://etherscan.io/address/0x16d2a9516e8ce2c3b99f6f002b643bb9d2ce8b4c), an account without code.

## Reviewer notes

### Mechanism

checkSig (contracts/NFT.sol, line 157) recovers a signer on line 171 and tests it on line 171 against the signer it keeps in storage (_signerAddress() returns 0x0ab094221e13a4c781b908f0916c0ba0538b02b3). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/NFT.sol, line 209) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buy, the only function that recovers, mints through _mintTokens (line 147), which needs the next id (3,001, the _owners length in slot 2) plus at least 1 within _maxSupply (3,001, slot 11). The owner, an account without code that has sent transactions, can raise it with updateMaxSupply (line 214) while _locked is false; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the reached cap of 3,000 tokens and the owner's updateMaxSupply that reopens it; migration notice and rating stand.
