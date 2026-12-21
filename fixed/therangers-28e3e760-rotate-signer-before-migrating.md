---
id: therangers-28e3e760-rotate-signer-before-migrating
format: 2
title: Rangers NFT presale refuses its signer once that key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  name: TheRangers
  code: verified
  code_url: https://etherscan.io/address/0x28e3e76077da25e82c9149c13f35da0ff24cc728#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  line: 843
  has: return ECDSA.recover(message, signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  line: 858
  has: 'require(signer != address(0) && signer == _signer, ''claim: Invalid signature!'');'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  lines:
  - 1321
  - 1323
  has: _signer = newSigner;
  says: changeSignerAddress lets the owner store a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  slot: '0x4'
  is: '0x00000000000000000000000007e807d85548b153dd1fe640eb0fceea4a650efb'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x07e807d85548b153dd1fe640eb0fceea4a650efb'
  is: 24
  says: the owner account has sent 24 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: presale-off
  call: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  fn: preSaleActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: presale-revert
  call: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  fn: buyTokensOnPresale(uint256,bytes)
  args:
  - 1
  - 0x
  reverts_with: Sale is closed at this moment
  says: a presale purchase reverts at the block
  for:
  - what
- id: public-on
  call: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  fn: publicSaleActive()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - what
- id: reopen-public
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  lines:
  - 906
  - 910
  has: publicSaleActive = !publicSaleActive;
  says: the owner can toggle the public sale off
  for:
  - what
- id: reopen-presale
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  lines:
  - 900
  - 904
  has: preSaleActive = !preSaleActive;
  says: with the public sale off the owner can toggle the presale on
  for:
  - what
- id: buy
  source: '0x28e3e76077da25e82c9149c13f35da0ff24cc728'
  file: src/contracts/ranger.sol
  lines:
  - 864
  - 871
  has: function buyTokens(uint256 tokensNumber) public payable {
  says: the public sale mints without a signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-28e3e760, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Rangers: presale purchases need a plain-ecrecover signature of one stored signer (0x4f32, no
    code, 3 transactions), no ERC-1271; the presale is closed at the block but the live owner (nonce 24) can reopen
    it and replace the signer with changeSignerAddress, so the path is dormant. The public sale needs no signature.
    Migration notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW). Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokensOnPresale requires ECDSA.recover == _signer (ranger.sol:843,858), onlyOwner changeSignerAddress (1321-1323); presale closed but owner (no code, nonce 24) can reopen it"
  claims: "d811319c461e690b4c42bfd2945056336bde1aa4f17dd0c9924546cc64d7a6f8"
related: []
---

## What happens

The Rangers presale mint needs a signature from one stored signer key, which the owner can replace. At the block the presale is closed, which the owner can undo; the public sale, open, needs no signature. If the signer's account takes real code, presale signatures fail until the key is replaced.

## Evidence

- [buyTokensOnPresale](https://etherscan.io/address/0x28e3e76077da25e82c9149c13f35da0ff24cc728#code) recovers the buyer's signature with ECDSA and requires it to equal the stored signer.
- [changeSignerAddress](https://etherscan.io/address/0x28e3e76077da25e82c9149c13f35da0ff24cc728#code) lets the owner, an account without code at the block, set a new signer.

## Reviewer notes

### Mechanism

buyTokensOnPresale (ranger.sol 851-862) requires preSaleActive, a cap of 5 per buyer, the presale price and supply left, then recovers a signature over keccak256(msg.sender) as an eth-signed message with OpenZeppelin ECDSA.recover (line 843; the library calls the ecrecover builtin with all gas, ECDSA.sol line 170) and requires it to equal _signer (line 858). _signer (slot 5) is 0x4f32ddefab75b05a68ea2b752f50fbcb928f3e8c, an account without code. changeSignerAddress (1321-1323) is onlyOwner; _contractOwner (slot 4) is 0x07e807d85548b153dd1fe640eb0fceea4a650efb, an account without code with nonce 24. At the block preSaleActive is false and a presale call reverts with 'Sale is closed at this moment'; publicSaleActive is true. The owner can reopen the presale: activatePublicSale toggles the public sale off (906-910), then triggerPresale toggles the presale on (900-904). buyTokens (864-871) mints in the public sale with no signature; mintForAirdrop (873-880) mints for the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: getSignerAddress (839-844) uses ECDSA.recover alone and line 858 compares addresses.
- Ruled out: a fixed gas amount: ECDSA.sol line 170 calls the ecrecover builtin, which forwards all gas.
- Ruled out: path closed for good: the owner is a live account without code and can toggle the presale back on.
- Ruled out: unused implementation: no proxy or delegatecall; the address minted 267 tokens (totalSupply at the block).
- Ruled out: a separate concern outside signature checks: withdraw (882-886) sends the balance to the owner with send, 2,300 gas; the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
