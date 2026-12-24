---
id: cerealclub-d0aaa6c0-fixed-signer
format: 2
title: CerealClub's presale verifier key must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  name: CerealClub
  code: verified
  code_url: https://etherscan.io/address/0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6ca3985c5bb108cf79ce661a361f74cd90a1a4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the presale verifier's account free of real code; the key is set at deployment and has no setter.
evidence_level: source
checks:
- id: recover
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  line: 113
  has: ECDSA.recover(keccak256(abi.encodePacked(account)).toEthSignedMessageHash(), sig) == _verifier;
  says: the whitelist check recovers the signer with ECDSA and compares it with the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  line: 99
  has: if (!isWhitelisted(msg.sender, sig)) revert AccountNotWhitelisted();
  says: presaleMint reverts unless the caller's whitelist signature passes
  for:
  - evidence-2
  - what
- id: ctor
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  lines:
  - 47
  - 49
  has: _verifier = verifier;
  says: the constructor sets the verifier key
  for:
  - action
  - evidence-1
  - what
- id: slot
  storage: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  slot: '0xf'
  is: '0x0000000000000000000000008d502e4e80425f3902aba462529a058776296260'
  says: the stored verifier key at the block
  for:
  - action
  - evidence-1
  - what
- id: public
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  line: 122
  has: function publicSaleMint(uint256 quantity) external payable nonReentrant onlyEOA {
  says: the public sale mint takes no signature
  for:
  - evidence-2
  - justification
- id: auction
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  line: 71
  has: function auctionMint(uint256 quantity) external payable nonReentrant onlyEOA {
  says: the auction mint takes no signature
  for:
  - evidence-2
  - justification
- id: presaleoff
  call: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is not open at the block
  for:
  - what
- id: auctionoff
  call: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  fn: isAuctionActive()(bool)
  is: false
  says: the auction is not open at the block
  for:
  - what
- id: publicoff
  call: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  fn: isPublicSaleActive()(bool)
  is: false
  says: the public sale is not open at the block
  for:
  - what
- id: supply
  call: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: startpresale
  source: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  file: contracts/CerealClub.sol
  lines:
  - 197
  - 200
  has: function startPresale(uint256 price) external onlyOwner {
  says: the owner can open the presale
  for:
  - what
- id: owner
  call: '0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37'
  fn: owner()(address)
  is: '0xc6ca3985c5bb108cf79ce661a361f74cd90a1a4d'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0xc6ca3985c5bb108cf79ce661a361f74cd90a1a4d'
  is: 32
  says: the owner is an account that has sent transactions
  for:
  - what
- id: verifiercode
  code: '0x8d502e4e80425f3902aba462529a058776296260'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: verifiernonce
  nonce: '0x8d502e4e80425f3902aba462529a058776296260'
  is: 0
  says: the verifier account has sent no transaction; it is presumed live
  for:
  - notes
- id: "who-sends"
  source: "0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37"
  file: "contracts/CerealClub.sol"
  line: 99
  has: "if (!isWhitelisted(msg.sender, sig)) revert AccountNotWhitelisted();"
  says: "presaleMint acts for its sender: the user sends it with the signature"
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
- who: r-d0aaa6c0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17 INFORMATIONAL): CerealClub presale verifier key is set only in the
    constructor; sales unstarted, live owner can start the presale. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "a38a4e1d905c03816585867e4e3539dc692c9f93ae0853066f891fd308d06af1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "06b0243d9e50fd7500e76ab35b1052134bc00bc469078a55336e3810ae5b6c22"
related: []
---

## What happens

CerealClub's presale mints only to accounts whitelisted by an ECDSA signature of a verifier key set at deployment. If that key's account takes real code, presale signatures stop counting. Presale buyers cannot make it vouch. No sale has started and no token exists; the owner can start one.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37#code) compares the recovered address with the verifier the constructor stores.
- [presaleMint](https://etherscan.io/address/0xd0aaa6c0e65c5d0eb0027b723c8cade832f7ce37#code) reverts unless the signature recovers to the verifier; the auction and public sale take no signature.

## Reviewer notes

### Mechanism

presaleMint (CerealClub.sol, lines 97-106) requires the presale to be open, then isWhitelisted (line 113): ECDSA.recover of the EIP-191 hash of the caller's address must equal _verifier, else AccountNotWhitelisted. _verifier (slot 15, 0x8d502e4e80425f3902aba462529a058776296260, an account with no code and nonce 0) is written only in the constructor (line 48); no function of CerealClub, Ownable or ERC721A writes it. Under EIP-8151 a verifier with real code recovers nothing, OpenZeppelin's recover reverts, and every presale mint fails until a new deployment. The auction (lines 71-85) and public sale (lines 122-129) need no signature. At the block all three start times are 0xFFFFFFFFF (not started or paused), totalSupply is 0, and the owner 0xc6ca3985c5bb108cf79ce661a361f74cd90a1a4d (no code, nonce 32) can call startPresale (lines 197-204). Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the verifier: the contract's functions (auction, presale and public mints, setBaseURI, setAuctionMaxSupply, startAuction, startPresale, startPublicSale, pauseSale, setSalePrice, marketingMint, withdraw, Ownable and ERC721A functions) never write _verifier, so the row's old issue (a key a function can replace) does not apply; the issue is a fixed signer.
- Ruled out: an ERC-1271 path for a verifier with code: isWhitelisted calls ECDSA.recover only (line 113).
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover with all remaining gas, no fixed amount.
- Ruled out: a signature another party relied on: a whitelist signature is checked in the same call that mints, and nothing was ever minted (totalSupply 0).
- Ruled out: funds at stake: the contract holds 0 ETH at the block; withdraw sends to the owner, not through a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
