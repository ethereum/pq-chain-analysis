---
id: namelesssalesrandom-fe2be2d6-fixed-signer
format: 2
title: Nameless sale stops if its fixed ticket signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  name: NamelessSalesRandom
  code: verified
  code_url: https://etherscan.io/address/0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd#code
  copies: 4
  family: b6f3ffbf57c5121859b19507cb790fa5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the ticket signer's account free of real code, or move the sale to a new deployment with a new signer
  first.
evidence_level: source
checks:
- id: recover
  source: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  file: contracts/custom/NamelessSalesRandom.sol
  lines:
  - 76
  - 77
  has: if (signer != ticketSigner) { revert InvalidTicket(
  says: purchase recovers the ticket's signer with ECDSA and reverts unless it equals the stored ticketSigner
  for:
  - evidence-1
  - justification
  - what
- id: write
  source: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  file: contracts/custom/NamelessSalesRandom.sol
  lines:
  - 37
  - 43
  has: ticketSigner = _ticketSigner;
  says: ticketSigner is written in initialize, which has the initializer modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initonce
  call: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  fn: initialize(string,uint256,uint256,uint256,address,address,address)()
  args:
  - x
  - 1
  - 1
  - 1
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, so ticketSigner cannot be replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  fn: saleActive()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: minted
  call: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  fn: totalMinted()(uint256)
  is: 1
  says: one token has been sold
  for:
  - what
- id: size
  call: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  fn: collectionSize()(uint256)
  is: 250
  says: the collection has 250 tokens
  for:
  - what
- id: signer
  call: '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  fn: ticketSigner()(address)
  is: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  says: the stored ticket signer
  for:
  - notes
- id: signer-code
  code: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  is: empty
  says: the ticket signer has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  is: 0
  says: the ticket signer has never sent a transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd'
  is: 0
  says: the sale holds no ETH at the block
  for:
  - notes
- id: "who-sends"
  source: "0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd"
  file: "contracts/custom/NamelessSalesRandom.sol"
  line: 82
  has: "token.mint(msg.sender, tokenId);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fe2be2d6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NamelessSalesRandom sells only on a ticket signed with ECDSA by ticketSigner, which only initialize
    writes; initialize reverts now (already initialized) and grantRole/revokeRole change roles, not the signer,
    so the row moves from a replaceable key to a fixed signer: a migration notice, INFORMATIONAL. No ERC-1271 path.
    The sale holds MINTER_ROLE on its token and one purchase went through; 1 of 250 sold, it holds 0 ETH. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires ECDSA.recover == ticketSigner (NamelessSalesRandom.sol:76-77), set only in initialize (line 43), which reverts as already initialized; sale active, 1/250 minted"
  claims: "82637193efdbe63cbc4f237fa47dee1e7ad40571b7f2f00c4ee844144eeaa95a"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed ticket purchase only; sale holds no ETH (proceeds go to the benefactor); ticketSigner written once in initialize, which cannot run again; 11 checks ok."
  claims: "aa30affb2d334ad94ced0044d87879c549f8b101dee5a05b8d63dcf7e188ec89"
related: []
---

## What happens

This NFT sale mints only for buyers who send a ticket signed by one key, the ticket signer. That key is set once at deployment and no function can replace it. The sale is open, with 1 of 250 sold. If the signer's account takes real code, every purchase fails. Buyers cannot make it vouch.

## Evidence

- [purchase](https://etherscan.io/address/0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd#code) recovers the ticket's signer with ECDSA and reverts unless it equals the stored ticketSigner.
- [initialize](https://etherscan.io/address/0xfe2be2d680bfe5bab0f3f9e77fe54eb06f735fbd#code) is the only writer of ticketSigner, and it already ran at deployment.

## Reviewer notes

### Mechanism

purchase (NamelessSalesRandom.sol, lines 63-86) checks the sale is active, the supply, price and quantity, builds an EIP-712 digest of the buyer, ticket, price and quantity, recovers it with ECDSA.recover (line 76) and reverts with InvalidTicket unless the result equals ticketSigner (line 77); then it mints through the token contract the caller names. ticketSigner is written only at line 43, inside initialize, which carries the initializer modifier and runs from the constructor (line 54). A second call reverts with 'Initializable: contract is already initialized'. The other admin functions (setPubsaleActive, withdraw, setBenefactor, grantRole, revokeRole) do not touch ticketSigner. At the block the sale is active, 1 of 250 tokens is minted, and the signer address has no code and nonce 0: it signs off-chain only. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a setter for the key: the only write of ticketSigner is line 43 in initialize, and initialize reverts as already initialized at the block; grantRole and revokeRole change roles only, not the ticket signer (the earlier row said they replace it).
- Ruled out: an ERC-1271 or second path for a signer with code: purchase has none (lines 63-86); there is no other mint function in this contract.
- Ruled out: the key already a contract: the ticket signer has no code and nonce 0 at the block.
- Ruled out: a closed path: saleActive is true and 249 tokens remain at the block.
- Ruled out: funds held: the address holds 0 ETH at the block; sale proceeds stay until withdraw sends them to the benefactor (lines 92-98), so nothing is escrowed for buyers. Tokens it may hold were not listed (no token-transfer index used).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
