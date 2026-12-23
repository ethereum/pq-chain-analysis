---
id: seamore-c27c78b2-fixed-signer
format: 2
title: Seamore NFT mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints fail once the fixed signer's account takes real code; buyers cannot make it vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  name: Seamore
  code: verified
  code_url: https://etherscan.io/address/0xc27c78b208f896c1f12035c3e9c1347428de6568#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer key's account moves to real code, run any further sale on a contract whose signer can
  be replaced.
evidence_level: source
checks:
- id: recover
  source: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  file: Seamore.sol
  lines:
  - 1603
  - 1606
  has: return signerRole == ecrecover(
  says: the recovered address must equal signerRole
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  file: Seamore.sol
  lines:
  - 1520
  - 1528
  has: signerRole = _signerRole;
  says: the constructor sets signerRole; no other function writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  file: Seamore.sol
  lines:
  - 1556
  - 1561
  has: function mint(uint256 quantity, uint8 _v, bytes32 _r, bytes32 _s) external payable mintConditions(quantity)
    onlyValidAccess(_v, _r, _s)
  says: the buyer sends and pays for the mint that checks the signer's voucher
  for:
  - justification
  - what
- id: signer
  storage: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  slot: '0xa'
  is: '0x000000000000000000000000a65aae78edef916d4102ba7b5672068c0d35fbff'
  says: signerRole at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: supply
  call: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  fn: totalSupply()(uint256)
  is: '444'
  says: 444 tokens are minted
  for:
  - evidence-2
  - what
- id: max
  call: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  fn: maxSupply()(uint256)
  is: '444'
  says: the cap is 444, so no further mint passes
  for:
  - evidence-2
  - what
- id: setmax
  source: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  file: Seamore.sol
  lines:
  - 1584
  - 1586
  has: function setMaxSupply( uint256 _maxSupply) external onlyOwner
  says: the owner can raise the cap
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  fn: owner()(address)
  is: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: ownerlive
  nonce: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
  is: 355
  says: the owner is an account that has sent transactions
  for:
  - action
  - what
- id: withdraw
  source: '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  file: Seamore.sol
  lines:
  - 1608
  - 1616
  has: function withdrawMoney() external onlyOwner nonReentrant
  says: only the owner withdraws the sale proceeds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc27c78b208f896c1f12035c3e9c1347428de6568'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c27c78b2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the loser is the operator whose key signs (buyers'' reverted mints cost them no money)
    while buyers send the checking call; by the lead''s interim rule the card should say unfixed: no-vouch, not
    third-party'
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Seamore: mints only with a voucher from signerRole, set only in the constructor; buyers send the
    mint; sold out at the block (444 of 444) but the live owner can raise the cap with setMaxSupply; withdrawMoney
    is owner-only and 0 ETH is held (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party. The refuter
    asked for no-vouch under the lead''s interim rule (a refused buyer keeps its ETH; the operator loses sales);
    the reader kept third-party because the owner''s PQ-17 ruling of 2026-12-19 is the specific rule for a trusted
    key whose signatures users submit, as on the reader-193 cards (seatstream-5796681c, accepted by the lead). Both
    labels say unfixed.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Seamore: mints only with a voucher from signerRole, set only in the constructor; buyers send the mint; sold out at the block (444 of 444) but the live"
  claims: "3d6bd51c147e098ecd67a0b396d2e3bf9fd9cd21bc8dafeee843e061e6e0ece7"
related: []
---

## What happens

Buyers mint Seamore NFTs with a voucher signed by one key, which only the constructor sets. All 444 are minted; the owner can raise the supply. If the key's account takes real code, buyers' mints fail, and the buyers who send them cannot make the key vouch.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xc27c78b208f896c1f12035c3e9c1347428de6568#code) compares the recovered address with signerRole, which only the constructor sets.
- [totalSupply and maxSupply](https://etherscan.io/address/0xc27c78b208f896c1f12035c3e9c1347428de6568#readContract) both read 444; the owner's setMaxSupply can raise the cap.

## Reviewer notes

### Mechanism

mintPreLaunch, mintLaunch and mint (lines 1540-1561) carry the onlyValidAccess modifier (lines 1530-1533), which requires isValidAccessMessage (lines 1603-1606): ecrecover over the personal-sign hash of (this contract, msg.sender, msg.value) must equal signerRole. signerRole (slot 10) is written only in the constructor (line 1526); no function writes it and the contract is not a proxy. The buyer sends the mint and pays msg.value, so the buyer, not the signer, loses when the check fails; the signer's account would have to vouch in the buyer's transaction. At the block _totalMinted is 444 (slot 1, no burns in slot 2) and maxSupply is 444, so mintConditions refuses any mint until the owner, a live EOA, raises maxSupply with setMaxSupply (line 1584); mint's window (windowOpens 1660078800) is already open. Proceeds leave only by withdrawMoney (onlyOwner, lines 1608-1616) to two addresses set in the constructor; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidAccessMessage has none (lines 1603-1606).
- Ruled out: a closed path: the sale is sold out, but the owner (a live EOA, nonce 355) can raise maxSupply, and mint's window is open, so the signed path can reopen.
- Ruled out: an unset key: signerRole is 0xa65aae78edef916d4102ba7b5672068c0d35fbff, an account with no code and nonce 430.
- Ruled out: a mint without a voucher for buyers: giveaway mints without one but is onlyOwner (line 1563).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
