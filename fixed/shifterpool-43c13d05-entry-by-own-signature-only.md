---
id: shifterpool-43c13d05-entry-by-own-signature-only
format: 2
title: ShifterPool borrowers lose keeper loans if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a borrower with real code; the keeper sends and earns a fee on the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  name: ShifterPool
  code: verified
  code_url: https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code
  copies: 1
  admin: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers to open their loans via a keeper before taking real code; the owner has not configured the
  shifter registry (slot 4 is zero).
evidence_level: source
checks:
- id: keeper
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 140
  has: require(isolate.isKeeper[msg.sender], "only can be called by keeper");
  says: only a keeper can call executeBorrow
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrow
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 133
  has: function executeBorrow(ShifterBorrowProxyLib.LiquidityRequestParcel memory liquidityRequestParcel, uint256
    bond, uint256 timeoutExpiry) public payable {
  says: executeBorrow is the loan entry point
  for:
  - evidence-1
  - what
- id: sig
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 112
  has: liquidityRequestParcel.validateSignature(
  says: _executeBorrow validates the borrower's signature
  for:
  - evidence-1
  - what
- id: lib
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterBorrowProxyLib.sol
  line: 93
  has: return parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature);
  says: validateSignature requires the recovered signer to equal request.borrower
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 64
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-3
  - justification
  - what
- id: proxy
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 144
  has: proxyAddress.setupBorrowProxy(liquidityRequestParcel.request.borrower, liquidityRequestParcel.request.token,
    false);
  says: the loan proxy is set up for the borrower
  for:
  - evidence-3
- id: loan
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 130
  has: isolate.issueLoan(liquidityRequest.token, proxyAddress, proxyRecord.computePostFee(), state.refundAmount);
  says: the loan is issued to the borrower's new proxy
  for:
  - evidence-3
- id: loan-transfer
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/LiquidityToken.sol
  line: 40
  has: require(asset.sendToken(proxy, amount - amounts[0]), "loan transfer failed");
  says: the loan asset goes to the borrower's proxy
  for:
  - evidence-3
- id: shift-sender
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 193
  has: '} else if (parcel.liquidityRequestParcel.request.borrower == msg.sender) {'
  says: executeShiftSansBorrow can be sent by the borrower itself
  for:
  - notes
- id: shift-mint
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 194
  has: ShifterPoolLib.sendMint(proxyAddress, address(isolate.getShifter(parcel.liquidityRequestParcel.request.token)),
    parcel, triggerParcel.computeNHash(), 0);
  says: the borrower's shift path mints a shift instead of issuing a loan
  for:
  - notes
- id: registry
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPoolLib.sol
  line: 122
  has: return IShifterRegistry(isolate.shifterRegistry).getGatewayByToken(token);
  says: getShifter calls the configured shifter registry
  for:
  - what
- id: getshifter-call
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 126
  has: isolate.getShifter(liquidityRequest.token)
  says: the loan path looks up the shifter through the registry
  for:
  - what
- id: registry-not-configured
  storage: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  slot: '0x4'
  is: 0
  says: 'the owner has not configured the shifter registry: slot 4 is zero at the block'
  for:
  - action
  - what
- id: getshifter-reverts
  call: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  fn: getShifterHandler(address)(address)
  args:
  - '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  reverts: true
  says: the shifter lookup reverts while the owner has not configured the shifter registry
  for:
  - what
- id: setup-owner
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 43
  has: public onlyOwner {
  says: setup can only be called by the owner
  for:
  - what
- id: setup-registry
  source: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  file: contracts/ShifterPool.sol
  line: 45
  has: isolate.shifterRegistry = params.shifterRegistry;
  says: setup sets the shifter registry
  for:
  - what
- id: owner
  call: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  fn: owner()(address)
  is: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  is: 410
  says: the owner has sent transactions
  for:
  - what
- id: no-1271
  selector: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 check
  for:
  - notes
- id: liq-token
  call: '0x43c13d05c29d02193c73d76b482be64620c43bf0'
  fn: getLiquidityTokenForTokenHandler(address)(address)
  args:
  - '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  is: '0xa29f7612152796a39b69887999554c7b326fbcf2'
  says: a renBTC liquidity token is configured for the pool
  for:
  - notes
- id: "pays"
  source: "0x43c13d05c29d02193c73d76b482be64620c43bf0"
  file: "contracts/ShifterPoolLib.sol"
  line: 84
  has: "uint256 baseKeeperFee = uint256(1 ether).div(100); // 1%"
  says: "the keeper earns 1% of each loan it funds"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43c13d05, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShifterPool: executeBorrow (keeper gate at ShifterPool.sol line 140) recovers the borrower''s ECDSA
    signature and requires it to equal request.borrower (validateSignature); only a keeper sends, so a borrower
    whose account takes real code cannot vouch; no ERC-1271 or direct unsigned loan path (executeShiftSansBorrow
    mints a shift, not a loan); the pool holds 0 ETH. The path is dormant: the owner has not configured the shifter
    registry (slot 4 is zero), so the lookup reverts, and the owner 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 (a
    code-less EOA with nonce 410) can call setup() to set it. PQ-21, INFORMATIONAL, liveness. Kept in findings/
    with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party
    (a keeper) sends the checking call, which the card''s check names; until the owner rules, such rows do not move
    to fixed/. The refuter agreed with no objection. Reworded after the refuter at the lead''s request on #4430
    (the owner has not configured the shifter registry (slot 4 is zero); check id registry-not-configured); verify_card
    re-accepted the card.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShifterPool.sol 133-149: executeBorrow requires isKeeper[msg.sender] (line 140) and _executeBorrow validates the borrower's ECDSA signature against request.borrower; no ERC-1271 or unsigned loan path; slot 4 shifterRegistry is zero (owner 0xeb4c1fe5, code-less, nonce 410, can call setup); holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (keeper sends, borrower cannot vouch)."
  claims: "d8b3070b24d833492e082d909efda6aa6d84307e6c01ab0048db53e0bbabf1a3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the keeper sends the call and earns a fee on the loan, so it calls the borrower's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The keeper sends the call and earns a fee on the loan, so by the sender ruling it can call the borrower's wallet first: covered."
  claims: "7aa0a0c5970643badf3719f8468e4370d01ffc6dfc28f1cc8f886d8c4a31c764"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keeper and pays show only a keeper sends executeBorrow and earns 1% of each loan it funds: covered"
  claims: "7aa0a0c5970643badf3719f8468e4370d01ffc6dfc28f1cc8f886d8c4a31c764"
related: []
---

## What happens

A keeper opens a borrower's signed loan request with ECDSA. The shifter registry is not set, so the path reverts until the owner sets it. The keeper sends the call and earns a fee on the loan, so it loses if the signature fails and can call the borrower's wallet first, which vouches.

## Evidence

- [executeBorrow](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) requires isKeeper[msg.sender] and validates the borrower's signature through validateSignature.
- [validateSignature](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) returns borrower == ECDSA.recover of the signed hash.
- [ECDSA.recover](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) calls ecrecover; the loan issues to a new proxy for the borrower.

## Reviewer notes

### Mechanism

executeBorrow (ShifterPool.sol lines 133-149) requires isolate.isKeeper[msg.sender] (line 140), then calls _executeBorrow (lines 104-132). _executeBorrow requires forbidLoan == false and gasRequested == msg.value, then requires validateSignature(computeLiquidityRequestHash()) (lines 111-116). ShifterBorrowProxyLib.validateSignature (ShifterBorrowProxyLib.sol line 93) returns parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature); ECDSA.recover (ECDSA.sol line 64) calls ecrecover and reverts when it returns zero. A passing request deploys a BorrowProxy clone for the borrower, maps the record, issues the loan to that proxy (line 130) and takes a bond from the keeper (line 131). At block 26,438,999 the owner has not configured the shifter registry (slot 4 is zero), so getShifter (ShifterPoolLib.sol line 122) calls address(0) and reverts; the owner, an account without code with nonce 410, can call setup (ShifterPool.sol lines 43-45) to set the registry again. executeShiftSansBorrow (lines 153-199) checks the same signature but can be sent by the borrower itself (line 193) and mints a shift rather than issuing a loan. The keeper sends the call and earns a fee on the loan, so it loses by a failure and can call the borrower's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly (ECDSA.sol line 64), and neither isValidSignature selector is in the runtime code.
- Ruled out: A direct call by the borrower for a loan: executeBorrow requires isKeeper[msg.sender] (ShifterPool.sol line 140); executeShiftSansBorrow is the borrower's own shift path (line 193) and mints a shift (line 194), not a loan.
- Ruled out: Borrower funds locked: the loan is issued to a new proxy for the borrower (ShifterPool.sol line 130; LiquidityToken.sol line 40 sends the asset to the proxy), so nothing is taken from the borrower's wallet.
- Ruled out: A closed path: the owner is an account without code (code empty at the block, nonce 410) and setup is onlyOwner (line 43) and sets the shifter registry (line 45); the path is dormant, not closed for good.
- Ruled out: State at the block: the owner has not configured the shifter registry (slot 4 is zero) and getShifterHandler(renBTC) reverts; a renBTC liquidity token is configured (0xa29F7612152796a39b69887999554C7B326fBcF2), so the pool is set up but dormant until the owner configures the registry.
- Ruled out: A fixed gas amount: validateSignature calls ECDSA.recover, which calls ecrecover with the gas left; no fixed gas is passed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
