---
id: thegreeks-535181d7-fixed-signer
format: 2
title: TheGreeks whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer key moves to real code; whitelisted minters cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  name: TheGreeks
  code: verified
  code_url: https://etherscan.io/address/0x535181d7a6e103b927afac13de159b07f9dcea6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc1f99fc98da5e6af19375e177b8a6b2d793e542'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while the whitelist sale can reopen; no function replaces
  it.
evidence_level: source
checks:
- id: recover
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  lines:
  - 59
  - 62
  has: )).recover(signature) == signer);
  says: whitelistMint requires the ECDSA-recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signerline
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  line: 27
  has: address public signer = 0x18F2a76f0B9846B3045151102309cAA96436EA71;
  says: the signer is set to a constant at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  line: 64
  has: _mint(msg.sender, 2);
  says: a passing claim mints two tokens to the caller
  for:
  - what
  - whose
- id: signer
  call: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: signer()(address)
  is: '0x18F2a76f0B9846B3045151102309cAA96436EA71'
  says: the stored signer at the block
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x18f2a76f0b9846b3045151102309caa96436ea71'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: nosetter1
  selector: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: setSigner(address)
  absent: true
  says: no setSigner function
  for:
  - action
- id: nosetter2
  selector: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: editSigner(address)
  absent: true
  says: no editSigner function
  for:
  - action
- id: nosetter3
  selector: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: updateSigner(address)
  absent: true
  says: no updateSigner function
  for:
  - action
- id: state
  call: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: saleState()(uint8)
  is: '2'
  says: the sale state is PUBLIC_SALE, not WHITELIST_SALE
  for:
  - what
- id: supply
  call: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: totalSupply()(uint256)
  is: '6666'
  says: 6,666 tokens are minted
  for:
  - what
- id: info
  call: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: tokenInfo()(uint8,uint16,uint112)
  is:
  - 2
  - 6666
  - 0
  says: the maximum supply is 6,666, so the cap is reached
  for:
  - what
- id: editstate
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  lines:
  - 81
  - 83
  has: function editState(SaleState newState) external onlyOwner {
  says: the owner can set the sale state
  for:
  - what
- id: editsupply
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  lines:
  - 77
  - 79
  has: function editSupply(uint16 newSupply) external onlyOwner {
  says: the owner can raise the maximum supply
  for:
  - what
- id: owner
  call: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  fn: owner()(address)
  is: '0xfc1f99fc98da5e6af19375e177b8a6b2d793e542'
  says: the owner at the block
  for:
  - what
- id: ownercode
  nonce: '0xfc1f99fc98da5e6af19375e177b8a6b2d793e542'
  min: 23
  says: the owner account has sent transactions, so it is live
  for:
  - what
- id: publicmint
  source: '0x535181d7a6e103b927afac13de159b07f9dcea6e'
  file: TheGreeks.sol
  line: 45
  has: require(saleState == SaleState.PUBLIC_SALE, "NOT_LIVE");
  says: the unsigned mint opens only in the public sale state
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-535181d7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TheGreeks: whitelistMint compares the recovered address with a signer set at deployment that no function
    replaces (OpenZeppelin ECDSA, no ERC-1271); dormant at the block (public sale, all 6,666 minted) but the owner,
    a live account without code, can reopen the whitelist sale. PQ-17 INFORMATIONAL migration notice with unfixed:
    third-party under the owner''s PQ-17 ruling of 2026-12-19: minters submit the key''s signatures and cannot make
    it vouch. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. TheGreeks: whitelistMint compares the recovered address with a signer set at deployment that no function replaces (OpenZeppelin ECDSA, no ERC-1271); dormant at the block (public sale, all 6,666 minted) but the owner, a live account without code, can reopen the whitelist sale. PQ-17 INFORMATIONAL migration notice with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19: minters submit the key's signatures and cannot make it vouch. Refuter agrees; no corrections."
  claims: "8fdb6898cbe5d1db03e6f253024b9eb50d23dd1b3175146e848c8a22a12ca97f"
related: []
---

## What happens

TheGreeks mints two free NFTs to a whitelisted caller with a signature of one key fixed at deployment. If that key's account takes real code, the check fails; minters cannot make the key vouch. The sale is now public and all 6,666 NFTs are minted; the owner can reopen the whitelist sale.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x535181d7a6e103b927afac13de159b07f9dcea6e#code) requires the recovered address to equal the stored signer, set to a constant at deployment.

## Reviewer notes

### Mechanism

whitelistMint (TheGreeks.sol, lines 54-65) requires saleState WHITELIST_SALE, room for two more tokens, an unused signature, and that ECDSA recovery of the prefixed hash of msg.sender equals the storage variable signer, then mints two tokens to msg.sender. signer is initialised inline at line 27 to 0x18F2a76f0B9846B3045151102309cAA96436EA71; the contract is not a proxy and no function writes signer. The minter sends the transaction and submits the key's signature, so under the amended text only the signer's own code could vouch, which the minter cannot cause: unfixed third-party per the owner's ruling of 2026-12-19. At block 26,438,999 saleState is 2 (PUBLIC_SALE) and totalSupply equals maxSupply (6,666), so the path is dormant; the owner (an account without code, nonce 23) can call editSupply and editState to reopen it. The signer key has no code and nonce 14.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: whitelistMint has none (lines 54-65), and OpenZeppelin recover reverts on a failed recovery.
- Ruled out: a setter for signer: the source has no assignment to signer outside line 27, and setSigner, editSigner and updateSigner selectors are absent from the bytecode.
- Ruled out: path closed for good: the sale is public and supply is exhausted, but the owner is a live account and editState and editSupply can reopen the whitelist sale.
- Ruled out: direct path: the public mint (lines 44-52) needs no signature, and its price is 0 at the block, but it opens only in the public sale state the owner sets; during a whitelist sale the signed claim is the only way to mint.
- Ruled out: a gas or activation break: recovery goes through OpenZeppelin ECDSA with all gas forwarded; the dossier lists no replays.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
