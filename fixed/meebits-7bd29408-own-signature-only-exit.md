---
id: meebits-7bd29408-own-signature-only-exit
format: 2
title: Meebits makers whose accounts take real code can no longer sign trade offers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; it can then only accept others' offers, and its ETH and
  tokens stay free.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  name: Meebits
  project: larva-labs
  code: verified
  code_url: https://etherscan.io/address/0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 273847
  whose: users
  basis: held
activity:
  txs_90d: 3129
impact: liveness
action: If the market reopens, tell makers to settle or cancel (cancelOffer) their offers before their account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 588
  has: return signer == ecrecover(hash, v, r, s);
  says: an offer's signature is recovered with ECDSA and compared with the signer passed in
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 598
  has: require(verify(offer.maker, verifyHash, signature), "Signature not valid.");
  says: the signer must be the maker named in the offer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused-gate
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 633
  has: require(!marketPaused, "Market is paused.");
  says: acceptTrade refuses while the market is paused
  for:
  - evidence-2
- id: not-maker
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 634
  has: require(msg.sender != maker, "Can't accept ones own trade.");
  says: the maker cannot accept its own offer; another account accepts it
  for:
  - justification
  - what
- id: taker
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 640
  has: require(offer.taker == address(0) || offer.taker == msg.sender, "Not the recipient of this offer.");
  says: the accepting caller gives no signature, only must be the named taker or anyone
  for:
  - justification
  - what
- id: to-taker
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 650
  has: _transfer(msg.sender, makerIds[i]);
  says: a trade moves the maker's tokens to the accepting caller
  for:
  - what
- id: cancel
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 625
  has: require(maker == msg.sender, "Only the maker can cancel this offer.");
  says: a maker cancels its own offer by direct call
  for:
  - action
- id: transfer
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 273
  has: function transferFrom(address _from, address _to, uint256 _tokenId) external override canTransfer(_tokenId)
    validNFToken(_tokenId) {
  says: a holder transfers its token by direct call
  for:
  - evidence-3
  - justification
- id: approval-all
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 288
  has: ownerToOperators[msg.sender][_operator] = _approved;
  says: a holder approves an operator by direct call
  for:
  - notes
- id: deposit
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 671
  has: ethBalance[msg.sender] = ethBalance[msg.sender].add(msg.value);
  says: ETH deposited is credited to the sender's market balance
  for:
  - whose
- id: accept-credit
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 637
  has: ethBalance[msg.sender] = ethBalance[msg.sender].add(msg.value);
  says: ETH sent with acceptTrade is credited to the sender's market balance
  for:
  - whose
- id: mint-out
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 402
  has: beneficiary.transfer(salePrice);
  says: mint forwards the sale price out instead of keeping it
  for:
  - whose
- id: withdraw-limit
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 663
  has: require(amount <= ethBalance[msg.sender]);
  says: withdraw pays only the caller's own balance
  for:
  - evidence-3
  - whose
- id: withdraw-call
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 665
  has: (bool success, ) = msg.sender.call{value:amount}("");
  says: withdraw pays the caller with a call that forwards all remaining gas
  for:
  - evidence-3
  - justification
- id: pause-setter
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 244
  has: marketPaused = _paused;
  says: pauseMarket sets the pause flag
  for:
  - what
- id: pause-sealed
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 243
  has: require(!contractSealed, "Contract sealed.");
  says: pauseMarket works only while the contract is not sealed
  for:
  - notes
- id: only-deployer
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 179
  has: require(msg.sender == deployer, "Only deployer.");
  says: pauseMarket is for the deployer only
  for:
  - evidence-2
  - what
- id: larva
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 11
  has: ' * An NFT project from Larva Labs.'
  says: the verified source names Larva Labs as the project
  for:
  - notes
- id: name
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  fn: name()(string)
  is: Meebits
  says: the token's name on chain is Meebits
  for:
  - what
- id: supply
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  fn: totalSupply()(uint256)
  is: '20000'
  says: '20,000 Meebits exist: the token is in use and its mint is complete'
  for:
  - what
- id: paused
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  fn: marketPaused()(bool)
  is: 'true'
  says: the market is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: not-sealed
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  fn: contractSealed()(bool)
  is: 'false'
  says: the contract is not sealed, so the pause can be lifted
  for:
  - action
  - evidence-2
  - what
- id: accept-reverts
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  data: '0x0faadcf60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Market is paused.
  says: acceptTrade reverts at the pause check today
  for:
  - evidence-2
  - what
- id: deployer-slot
  storage: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  slot: '0xe'
  is: '0x000000000000000000000000c352b534e8b987e036a93539fd6897f53488e56a'
  says: the deployer is 0xc352b534e8b987e036a93539fd6897f53488e56a
  for:
  - what
- id: deployer-eoa
  code: '0xc352b534e8b987e036a93539fd6897f53488e56a'
  is: empty
  says: the deployer is a plain account
  for:
  - evidence-2
- id: deployer-nonce
  nonce: '0xc352b534e8b987e036a93539fd6897f53488e56a'
  is: 3614
  says: 'the deployer has nonce 3614: it is live'
  for:
  - evidence-2
  - what
- id: unpause-ok
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  data: '0x5ec390d80000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc352b534e8b987e036a93539fd6897f53488e56a'
  is: 0x
  says: pauseMarket(false) from the deployer succeeds
  for:
  - action
  - evidence-2
  - what
- id: unpause-other
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  data: '0x5ec390d80000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only deployer.
  says: no other address can lift the pause
  for:
  - evidence-2
- id: withdraw-open
  call: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: withdraw works while the market is paused
  for:
  - evidence-3
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  is: '151752931000000000000'
  says: the contract holds 151.75 ETH
  for:
  - whose
- id: no-1271
  bytecode: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sig-after-caller
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 641
  has: require(tradeValid(maker, taker, makerWei, makerIds, takerWei, takerIds, expiry, salt, signature), "Trade
    not valid.");
  says: the maker's signature is checked only after the caller checks
  for:
  - justification
  - what
- id: to-maker
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 654
  has: _transfer(maker, takerIds[i]);
  says: a trade moves the taker's tokens to the maker
  for:
  - what
- id: maker-eth
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 644
  has: ethBalance[offer.maker] = ethBalance[offer.maker].sub(offer.makerWei);
  says: a trade pays the maker's market balance to the taker
  for:
  - what
- id: expiry
  source: '0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7'
  file: Meebits.sol
  line: 600
  has: require(block.timestamp < offer.expiry, "Trade offer expired.");
  says: an offer stops counting at its expiry
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7bd29408-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Meebits (Larva Labs). Moved signed-shortcut-lost (PQ-19, LOW) -> own-signature-only-exit, INFORMATIONAL
    PQ-16, impact liveness. acceptTrade checks the caller (not the maker; the named taker) before recovering the
    maker''s signature, compared with the maker named in the offer, not a stored key; the signed offer hands over
    the maker''s own Meebits and market ETH balance, and no direct call does the maker''s side. A maker with real
    code can only accept offers signed by accounts without code. Its ETH (151.75 ETH users'' balances; withdraw
    forwards all gas) and tokens stay free. Dormant: market paused, deployer 0xc352...e56a (nonce 3614) can reopen.
    First refuter objected to PQ-19; reader redid by patterns.md step 3; the same refuter agreed with the redone
    card.'
related: []
---

## What happens

Meebits lets a holder sign a trade offer that another account accepts; the market is paused, and its deployer can reopen it. A maker whose account takes real code (an EIP-7702 delegation still works) can only accept offers signed by accounts without it; two such accounts cannot trade here.

## Evidence

- [tradeValid](https://etherscan.io/address/0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7#code) recovers the offer's signer with ECDSA and requires it to be the maker; the code never asks the maker's account.
- [acceptTrade](https://etherscan.io/address/0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7#code) refuses while the market is paused, as it is today; only the deployer, a live plain account, can unpause it.
- [withdraw](https://etherscan.io/address/0x7bd29408f11d2bfc23c34f18275bbf23bb716bc7#code) pays a caller its own ETH balance with all remaining gas and is not paused; transfers need no signature.

## Reviewer notes

### Mechanism

acceptTrade (lines 632-660) requires the market unpaused (633), a caller other than the maker (634) who is the named taker or anyone (640), and tradeValid (591-622), which recovers the offer's signer with plain ecrecover in verify (568-589) and requires it to equal the maker named in the offer (598). It then swaps market ETH balances and moves the maker's tokens to the caller (650) and the taker's to the maker (654). Under EIP-8151 the recovery returns nothing for a maker whose account has real code, so its offers fail; a delegated account still recovers. The caller checks (634, 640) come before the signature (641), so no direct call does the maker's side of a swap. The maker keeps other direct calls: cancelOffer (624-630), transferFrom and setApprovalForAll, acceptTrade on others' offers (the taker signs nothing) and withdraw (662-668), which pays its own ethBalance with a call forwarding all gas. ETH enters only through deposit (671) and acceptTrade (637), both credited to the sender; mint forwards the price to the beneficiary (402). The market is paused and not sealed; pauseMarket (242-245) is onlyDeployer, and the deployer slot 14 holds 0xc352b534e8b987e036a93539fd6897f53488e56a, a plain account with nonce 3614 that can call pauseMarket(false).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut (the row's old root issue, signed-shortcut-lost): no direct call carries out the maker's swap, since acceptTrade checks the caller (634, 640) before the maker's signature (641); the signature releases the maker's own Meebits and market balance, so the root issue is now own-signature-only-exit.
- Ruled out: locked funds: a maker's ETH leaves by withdraw (all gas, not paused) and its tokens by direct transfer; no 2,300-gas exit holds user ETH (mint's transfers pay out the sale, complete at 20,000 tokens). Impact stays liveness.
- Ruled out: a stored signer (rotate-signer): the recovered address is compared with the maker named in the offer, not a stored key.
- Ruled out: a signature another party relied on earlier: acceptTrade checks the maker's signature and settles in the same call, and the maker can cancel an offer directly.
- Ruled out: an ERC-1271 or code-test path: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code; verify only compares the ecrecover result.
- Ruled out: other signed paths: the source calls ecrecover only in verify (line 588); mint and mintWithPunkOrGlyph take no signature.
- Ruled out: path closed for good: the market is paused but not sealed, and the live deployer can unpause it, so the card states the dormancy.
- Ruled out: a fixed gas amount, a break with nobody migrating, or a LOW rating: plain ecrecover forwards all gas, no replays are listed, and the loss needs the maker to migrate (INFORMATIONAL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
