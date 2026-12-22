---
id: limitedcollection-bcf2fb91-fixed-signer
format: 2
title: Elympics Alpha Pass mints stop if its fixed ticket key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers need tickets from one key set at deployment; if its account takes real code, minting stops
  for good.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  name: LimitedCollection
  project: elympics
  code: verified
  code_url: https://etherscan.io/address/0xbcf2fb914965e65ec0c065757f24ae6c89117b46#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee2c16f4c36867679cf8ca128a72e50e0abbe8c3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the ticket signer's account free of real code while minting may reopen; a new signer needs a new deployment.
evidence_level: source
checks:
- id: mintcheck
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/LimitedCollection.sol
  line: 65
  has: if(!verify(_ticket, _signature, ticketSigner)) revert InvalidTicket();
  says: mint requires a ticket signed by ticketSigner
  for:
  - evidence-1
  - justification
  - what
- id: minter
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/LimitedCollection.sol
  line: 64
  has: if(sender != _ticket.minter) revert InvalidTicket();
  says: the buyer named in the ticket sends the mint
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/signature/MintTicketSignatureVerification.sol
  line: 22
  has: bool signerMatches = recoverSignerOfMintTicket(ticket, signature) == signer;
  says: verify compares the ECDSA-recovered address with the signer
  for:
  - justification
  - what
- id: ctor
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/LimitedCollection.sol
  line: 56
  has: ticketSigner = _ticketSigner;
  says: ticketSigner is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setters
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/LimitedCollection.sol
  lines:
  - 78
  - 89
  has: function setMaxSupply(uint256 _newMaxSupply) public onlyOwner {
  says: the owner can enable minting and raise the supply cap; no setter touches ticketSigner
  for:
  - action
  - what
- id: signer
  call: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  fn: ticketSigner()(address)
  args: []
  is: '0xc755778a6b9bdb14f1d78b1b5041a3465d0264c6'
  says: the trusted ticket key at the block
  for:
  - action
  - what
- id: signercode
  code: '0xc755778a6b9bdb14f1d78b1b5041a3465d0264c6'
  is: empty
  says: the ticket key's account has no code today
  for:
  - action
- id: enabled
  call: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  fn: isMintEnabled()(bool)
  args: []
  is: 'false'
  says: minting is disabled at the block
  for:
  - what
- id: supply
  call: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  fn: totalSupply()(uint256)
  args: []
  is: '759'
  says: 759 passes are minted
  for:
  - what
- id: maxsupply
  call: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  fn: maxSupply()(uint256)
  args: []
  is: '759'
  says: the cap is 759, so the sale is sold out
  for:
  - what
- id: owner
  call: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  fn: owner()(address)
  args: []
  is: '0xee2c16f4c36867679cf8ca128a72e50e0abbe8c3'
  says: the owner at the block
  for:
  - what
- id: ownerlive
  nonce: '0xee2c16f4c36867679cf8ca128a72e50e0abbe8c3'
  min: 42
  says: the owner account has sent transactions and is live
  for:
  - what
- id: withdraw
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/LimitedCollection.sol
  lines:
  - 114
  - 118
  has: function withdraw() public onlyOwner {
  says: mint proceeds leave only by the owner's withdraw to withdrawWallet
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: team
  source: '0xbcf2fb914965e65ec0c065757f24ae6c89117b46'
  file: contracts/signature/MintTicketSignatureVerification.sol
  line: 15
  has: constructor() EIP712("ElympicsMintTicket", "1") {}
  says: the verified source names Elympics in its signing domain
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcf2fb91, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Elympics Alpha Pass (LimitedCollection) mints only for buyers holding a ticket signed by ticketSigner,
    set once in the constructor with no setter. PQ-17 migration notice, INFORMATIONAL, unfixed third-party (buyers
    submit the fixed key''s tickets; owner''s 2026-12-19 ruling). Minting is off and sold out (759/759) but the
    live owner can reopen it; holds 0 ETH, proceeds are the operator''s. Refuter agreed on every part; no correction.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Elympics Alpha Pass (LimitedCollection) mints only for buyers holding a ticket signed by ticketSigner, set once in the constructor with no setter. PQ-1"
  claims: "692e67b883dc0d121d36f4c94b4e86628f51c0404c81fd410a54f8dbad4f6e5b"
related: []
---

## What happens

This NFT sale mints only to a buyer holding a ticket signed by one key set at deployment; no function replaces it. If that key's account takes real code, buyers, who send the mint, cannot make it vouch and cannot mint. Minting is off and all 759 passes are sold; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0xbcf2fb914965e65ec0c065757f24ae6c89117b46#code) requires the caller to be the ticket's minter and the ticket to recover to ticketSigner, set only in the constructor.

## Reviewer notes

### Mechanism

mint (LimitedCollection.sol, lines 60-76) requires isMintEnabled, that the caller is the ticket's minter (line 64), and verify(ticket, signature, ticketSigner) (line 65). verify recovers the EIP-712 ticket hash with OpenZeppelin ECDSA.recover and compares it with the signer (MintTicketSignatureVerification.sol, lines 22 and 31). ticketSigner is written only in the constructor (line 56); the owner setters (lines 78-112) change the switch, price, supply, per-wallet cap, royalty and URIs, never the signer. The contract is not a proxy. At the block the signer 0xc755778a6b9bdb14f1d78b1b5041a3465d0264c6 has no code and nonce 0, minting is disabled and totalSupply equals maxSupply (759), so the sale is dormant; the owner, an EOA with 42 transactions, can raise maxSupply and enable minting again. Under the amended text only the signer's own code can vouch; the buyer sends the mint and cannot run that code, so a migrated signer ends minting until a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: verify only compares the ECDSA-recovered address (MintTicketSignatureVerification.sol line 22).
- Ruled out: a closed path: the sale is disabled and sold out, but the owner can call setMaxSupply and setIsMintEnabled (lines 78-89), and the owner account is live (nonce 42).
- Ruled out: a direct mint without a ticket: mint is the only function that mints, and it always calls verify (line 65).
- Ruled out: funds at stake: the contract holds 0 ETH; mint payments leave only by withdraw, owner-only, to withdrawWallet (lines 114-118). Token holdings other than ETH were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
