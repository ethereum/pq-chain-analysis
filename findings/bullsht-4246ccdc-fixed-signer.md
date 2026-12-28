---
id: bullsht-4246ccdc-fixed-signer
format: 2
title: 'Bullsht: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  name: Bullsht
  code: verified
  code_url: https://etherscan.io/address/0x4246ccdc8f3dcd9c593b4057c9c85521387b8952#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53aab061e1e4a1560191d85d16f49c83c32eb3fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  file: contracts/Bullsht.sol
  line: 132
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: _isTrustedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  file: contracts/Bullsht.sol
  line: 47
  has: address private _signerAddress = 0xf018e4f943C8579da3435a069BB81c843890dA96;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf018e4f943c8579da3435a069bb81c843890da96'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap
  source: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  file: contracts/Bullsht.sol
  line: 63
  has: require(totalSupply() + quantity <= collectionSize, "Reached max supply");
  says: saleMint requires the supply after the mint to stay within collectionSize
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply
  call: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  fn: totalSupply()(uint256)
  is: 6969
  says: 6,969 tokens are minted at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: size
  call: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  fn: collectionSize()(uint16)
  is: 6969
  says: The cap is 6,969 at the block, so the supply check fails for any positive quantity
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: public-on
  call: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  fn: isPublicSaleOn()(bool)
  is: true
  says: The public sale is on at the block
  for:
  - what
  - evidence-3
  - notes
- id: whitelist-on
  call: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  fn: isWhitelistSaleOn()(bool)
  is: true
  says: The whitelist sale is on at the block
  for:
  - what
  - evidence-3
  - notes
- id: cap-setter
  source: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  file: contracts/Bullsht.sol
  line: 196
  has: function setCollectionSize(uint16 newSize) external onlyOwner {
  says: The owner can raise the cap, which reopens saleMint
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x4246ccdc8f3dcd9c593b4057c9c85521387b8952'
  fn: owner()(address)
  is: '0x53aab061e1e4a1560191d85d16f49c83c32eb3fa'
  says: The owner is 0x53aab061e1e4a1560191d85d16f49c83c32eb3fa at the block
  for:
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x53aab061e1e4a1560191d85d16f49c83c32eb3fa'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x53aab061e1e4a1560191d85d16f49c83c32eb3fa'
  is: 9
  says: The owner has sent 9 transactions
  for:
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x4246ccdc8f3dcd9c593b4057c9c85521387b8952"
  file: "contracts/Bullsht.sol"
  line: 82
  has: "_safeMint(msg.sender, quantity);"
  says: "saleMint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: supply 6969 = collectionSize so saleMint cap fails (Bullsht.sol:63); live owner can raise it via setCollectionSize (line 196); signer fixed at line 47, no other write"
  claims: "a14077a7676dbc16f8da434eff1ee63416b66a4a70a34ae67d96d9e2a835fb93"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "edd4483d71d2ca43315f13f5c1c9fb77a480ae86d835590bb087c6c1291fecc2"
related: []
---

## What happens

Bullsht's signed saleMint is shut: all 6,969 tokens are minted, so its supply cap fails for any quantity although both sales are on. The owner can raise the cap with setCollectionSize; then a signer with real code breaks the sale, and the signer is fixed. Buyers cannot make it vouch.

## Evidence

- [saleMint](https://etherscan.io/address/0x4246ccdc8f3dcd9c593b4057c9c85521387b8952#code) requires the supply to stay within collectionSize, then _isTrustedSigner checks the signature with ECDSA against a signer fixed at deployment.
- [setCollectionSize](https://etherscan.io/address/0x4246ccdc8f3dcd9c593b4057c9c85521387b8952#code) raises the cap; only the owner [0x53aa…b3fa](https://etherscan.io/address/0x53aab061e1e4a1560191d85d16f49c83c32eb3fa), an account without code that has sent 9 transactions, can call it.
- At the block 6,969 of 6,969 tokens are minted and both sales are on. The last recovered signer, [0xf018…da96](https://etherscan.io/address/0xf018e4f943c8579da3435a069bb81c843890da96), has no code.

## Reviewer notes

### Mechanism

_isTrustedSigner (contracts/Bullsht.sol, line 131) recovers a signer on line 132 and tests it on line 132 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 47 of contracts/Bullsht.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleMint (contracts/Bullsht.sol, line 58) checks the supply cap (line 63) before _isTrustedSigner recovers the signature, and totalSupply() equals collectionSize at the block, so the require reverts before the signature check runs, for any quantity, although both sales are on. The path is not closed for good: setCollectionSize (line 196), owner-only, can raise the cap and reopen it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the supply cap reached and the owner's way to raise it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
