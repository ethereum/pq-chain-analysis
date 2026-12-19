---
id: miladystrategy-a9f202a9-rotate-signer-before-migrating
format: 2
title: MiladyStrategy actions stop if its backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  name: MiladyStrategy
  code: verified
  code_url: https://etherscan.io/address/0xa9f202a9a9d8223b2651212f6dc939bfcb807d66#code
  copies: 3
  family: ef0d2748303ba04a77c3efa5aed7c25e
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new trusted signer with setTrustedSigner before moving the signer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  lines:
  - 1074
  - 1075
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: the permit is recovered with ecrecover and must come from the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  line: 520
  has: _verifyPermit(ACTION_BUY, deadline, backendSignature);
  says: creating a buy offer needs a backend permit
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  lines:
  - 459
  - 460
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: the owner can replace the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  fn: owner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the owner that can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  fn: trustedSigner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the trusted signer is the owner's own address
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: ownernonce
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  min: 356
  says: the owner account has sent transactions and is live
  for:
  - action
- id: fees
  call: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  fn: currentFees()(uint256)
  is: '640081650358684'
  says: the fee pool holds about 0.00064 ETH
  for:
  - what
- id: reward
  call: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  fn: reward()(uint256)
  is: '10000000000000000'
  says: the caller reward is 0.01 ETH
  for:
  - what
- id: feecheck
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  line: 529
  has: if (offerAmount + reward * 2 > currentFees) revert NotEnoughEth();
  says: a buy needs the offer plus two rewards in the fee pool
  for:
  - what
- id: twap
  call: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  fn: ethToTwap()(uint256)
  is: '0'
  says: no sale proceeds wait to be paid out to stakers
  for:
  - what
- id: twapcheck
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  line: 719
  has: if (ethToTwap == 0) revert NoETHToTwap();
  says: the payout reverts when nothing waits to be paid out
  for:
  - what
- id: withdrawall
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  lines:
  - 367
  - 368
  has: SafeTransferLib.forceSafeTransferETH(_to, address(this).balance);
  says: the owner can withdraw the contract's whole ETH balance
  for:
  - whose
- id: addfees
  source: '0xa9f202a9a9d8223b2651212f6dc939bfcb807d66'
  file: src/MiladyStrategy.sol
  line: 490
  has: if (msg.sender != hookAddress && msg.sender != owner()) revert OnlyHook();
  says: only the hook or the owner can add ETH to the fee pool
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a9f202a9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MiladyStrategy: buy, sale and payout permits need ECDSA from trustedSigner, the live owner''s
    own key, which setTrustedSigner replaces. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed on verified source;
    whose = operator (addFees from hook/owner only, withdrawAllETH owner-only), per the first refuter''s objection;
    second refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyPermit (src/MiladyStrategy.sol:1050-1075) requires ecrecover == trustedSigner for buy/sale/twap calls; owner-only setTrustedSigner (459) can rotate it; node reads match"
  claims: "c02a78f83c40fefb5be7333443d3c5132a949460ed52afc37aa1e8677392bde5"
related: []
---

## What happens

Buy, sale and payout actions need a permit signed by one stored backend key, which the owner can replace. If that key's account takes real code, every permit fails; an EIP-7702 delegation keeps working. Today the fee pool is too small to fund a buy and nothing waits to be paid out.

## Evidence

- [_verifyPermit](https://etherscan.io/address/0xa9f202a9a9d8223b2651212f6dc939bfcb807d66#code) recovers the permit with ecrecover and requires the stored trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0xa9f202a9a9d8223b2651212f6dc939bfcb807d66#code) lets the owner, which is also the signer, replace the key.

## Reviewer notes

### Mechanism

createBuyOffer, processBuyFulfillment, processSale, processStorageSale and processTokenTwap each call _verifyPermit first (line 520 for buys). _verifyPermit reverts if trustedSigner is unset (line 1051), builds an EIP-712 digest over the caller, action, the caller's nonce and a deadline, recovers it with ecrecover and reverts unless the result equals trustedSigner (lines 1074-1075). setTrustedSigner (lines 459-460) is onlyOwner and writes the stored key. At the block trustedSigner and owner are the same EOA 0x36aa...b690 (no code, nonce 356). Because onlyOwner checks msg.sender, the owner can still call setTrustedSigner after its account takes real code; only the permits it signs stop counting. State at the block: currentFees is 640,081,650,358,684 wei while a buy needs the offer plus twice the reward of 0.01 ETH (line 529), and ethToTwap is 0, so processTokenTwap reverts (line 719). The owner or the hook can add fees with addFees.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: _verifyPermit compares the ecrecover result only (lines 1074-1075); the contract's own isValidSignature answers Seaport for its orders, not for the signer.
- Ruled out: an owner bypass of the permit: the signed functions have no owner branch; the owner can only cancel buy orders and withdraw funds directly.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; no replay is listed for the family.
- Ruled out: the token's Solady ERC20 permit, which recovers each holder's own signature, is a different issue (a signed shortcut) and is not part of this card.
- Ruled out: two other addresses run the same code; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
