---
id: paymentreceiver-0ee373d1-rotate-signer-before-migrating
format: 2
title: Dormant token sale needs a new signer before its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the signer's account takes real code; the owner can replace the signer by one direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  name: PaymentReceiver
  code: verified
  code_url: https://etherscan.io/address/0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6#code
  copies: 4
  family: ce5392a506d02dcf2bf733116d5dec1e
  upgradeable: 'no'
  admin: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setTrustedSigner before the owner's account, today also the signer, moves to real
  code.
evidence_level: source
checks:
- id: buy-native
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 367
  has: if (!verifySignature(msg.sender, hash, nonce, signature)) revert InvalidSignature();
  says: buyWithNative reverts unless the purchase signature verifies
  for:
  - what
- id: buy-token
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 442
  has: if (!verifySignature(msg.sender, hash, nonce, signature)) revert InvalidSignature();
  says: buyWithToken reverts unless the purchase signature verifies
  for:
  - what
- id: buy-wert
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 311
  has: if (!verifySignature(beneficiary, hash, nonce, signature)) revert InvalidSignature();
  says: buyWithNativeForWert reverts unless the purchase signature verifies
  for:
  - what
- id: recover
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 261
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: verifySignature recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 262
  has: bool isValid = recoveredSigner == trustedSigner;
  says: the recovered address is compared with the stored trustedSigner
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which fixes no gas amount
  for:
  - notes
- id: recover-throws
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 91
  - 93
  has: _throwError(error, errorArg);
  says: ECDSA.recover reverts on any error tryRecover reports
  for:
  - notes
- id: zero-recovery
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: zero-revert
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: signer
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: trustedSigner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the stored signer is 0x1ce762e6e0f1a283b2668aa32a436423021fd8d9
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: owner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: master
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: masterWallet()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the master wallet is the same account as the signer
  for:
  - what
  - whose
- id: key-code
  code: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: empty
  says: the signer and owner account has no code
  for:
  - notes
- id: key-nonce
  nonce: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: 94
  says: the signer and owner account has sent 94 transactions
  for:
  - notes
- id: rotate
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 912
  - 916
  has: function setTrustedSigner(address _newSigner) external onlyOwner {
  says: setTrustedSigner lets the owner replace the signer by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: forward
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 406
  - 408
  has: '(bool success, ) = payable(masterWallet).call{ value: purchaseAmount }("");'
  says: an ETH purchase is forwarded to masterWallet in the same call
  for:
  - what
  - whose
- id: forward-token
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 482
  - 484
  has: IERC20(token).safeTransfer(masterWallet, receivedAmount);
  says: a token purchase is forwarded to masterWallet in the same call
  for:
  - whose
- id: feed
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: getNativeUsdPrice()(uint256)
  is: '1804560002580000000000'
  says: getNativeUsdPrice returns 1,804.56 USD per ETH at the block, so the feed passes the price and staleness
    checks
  for:
  - notes
- id: staleness
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 517
  has: if (block.timestamp - updatedAt > PRICE_STALENESS_PERIOD) revert StalePriceFeed();
  says: the native price feed is refused when older than PRICE_STALENESS_PERIOD (10,800 seconds)
  for:
  - notes
- id: usdt
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: false
  says: USDT is not a supported payment token
  for:
  - what
- id: usdc
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: false
  says: USDC is not a supported payment token
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  is: '0'
  says: the contract holds 0 ETH
  for:
  - whose
- id: no-1271
  bytecode: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so it never asks a signer's account
  for:
  - notes
- id: feed-setter
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 665
  - 668
  has: nativePriceFeed = AggregatorV3Interface(priceFeed);
  says: setNativePriceFeed sets the price feed, not the signer
  for:
  - notes
- id: relayer-setter
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 138
  - 141
  has: wertRelayer[relayer] = allowed;
  says: setWertRelayer sets a relayer flag, not the signer
  for:
  - notes
- id: tokenfeed-setter
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 689
  - 695
  has: tokenPriceFeeds[token] = AggregatorV3Interface(priceFeed);
  says: setTokenPriceFeed sets a token's price feed, not the signer
  for:
  - notes
- id: referral
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  lines:
  - 397
  - 400
  has: uint256 referralCut = purchaseAmount / REFERRAL_DIVISOR;
  says: with a referrer, a tenth of an ETH payment goes to the referrer
  for:
  - what
- id: divisor
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 30
  has: uint256 private constant REFERRAL_DIVISOR = 10;
  says: the referral divisor is 10, so the referrer gets 10%
  for:
  - what
- id: token-guard
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 433
  has: if (!supportedTokens[token]) revert TokenNotSupported();
  says: buyWithToken reverts with TokenNotSupported for a token that is not accepted
  for:
  - what
- id: wert-guard
  source: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  file: contracts/PaymentReceiver.sol
  line: 129
  has: require(wertRelayer[msg.sender], "Not authorized Wert relayer");
  says: buyWithNativeForWert runs only for a set Wert relayer
  for:
  - notes
- id: born-before
  code: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  at: 23998205
  is: empty
  says: no code at this address at block 23,998,205
  for:
  - notes
- id: born
  code: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  at: 23998206
  is: contract
  bytes: 12952
  says: the code is at this address from block 23,998,206
  for:
  - notes
- id: here-owner-nonce
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: nonces(address)(uint256)
  args:
  - '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: '0'
  says: 'the owner''s purchase nonce here is 0: no signed purchase of the owner went through here'
  for:
  - what
- id: here-r1
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: wertRelayer(address)(bool)
  args:
  - '0xca8fa8f0b631ecdb18cda619c4fc9d197c8affca'
  is: false
  says: the copy's relayer 0xca8f… is not a Wert relayer here
  for:
  - notes
- id: here-r2
  call: '0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6'
  fn: wertRelayer(address)(bool)
  args:
  - '0xc16157e00b1bff1522c6f01246b4fb621da048d0'
  is: false
  says: the copy's relayer 0xc161… is not a Wert relayer here
  for:
  - notes
- id: copy-born-before
  code: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  at: 23947247
  is: empty
  says: no code at the copy at block 23,947,247
  for:
  - notes
- id: copy-born
  code: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  at: 23947248
  is: contract
  bytes: 12952
  says: the copy holds 12,952 bytes of code, this address's size, from block 23,947,248
  for:
  - notes
- id: copy-code
  code: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  is: contract
  bytes: 12952
  says: the copy holds 12,952 bytes of code at the block, the size of this address's
  for:
  - notes
- id: copy-owner
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: owner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the copy has the same owner
  for:
  - notes
- id: copy-signer
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: trustedSigner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the copy has the same signer
  for:
  - notes
- id: copy-usdt
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: the copy accepts USDT
  for:
  - what
- id: copy-usdc
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: the copy accepts USDC
  for:
  - notes
- id: copy-r1
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: wertRelayer(address)(bool)
  args:
  - '0xca8fa8f0b631ecdb18cda619c4fc9d197c8affca'
  is: true
  says: 0xca8f… is a Wert relayer on the copy
  for:
  - notes
- id: copy-r2
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: wertRelayer(address)(bool)
  args:
  - '0xc16157e00b1bff1522c6f01246b4fb621da048d0'
  is: true
  says: 0xc161… is a Wert relayer on the copy
  for:
  - notes
- id: copy-owner-nonce
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: nonces(address)(uint256)
  args:
  - '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: '3'
  says: the owner's purchase nonce on the copy is 3
  for:
  - what
- id: copy-owner-count
  call: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  fn: getUserPurchaseCount(address)(uint256)
  args:
  - '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: '3'
  says: the owner made 3 purchases on the copy
  for:
  - notes
- id: copy-owner-buy
  logs: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  topic: '0x78f3b9c99c152c87ec70ccee135af7295c821f7aa899fd3d2b9b454413354941'
  from: 24017888
  to: 24017888
  count: 1
  has: 1ce762e6e0f1a283b2668aa32a436423021fd8d9
  says: the owner bought on the copy at block 24,017,888, after this address was made
  for:
  - what
- id: copy-buy
  logs: '0xf96b2b77d9315143cd5790e4f10778b7f35a1d03'
  topic: '0x78f3b9c99c152c87ec70ccee135af7295c821f7aa899fd3d2b9b454413354941'
  from: 24075697
  to: 24075697
  count: 1
  has: 5dc3a56126e2d303e815ed09c1c72d3e79205a38
  says: a buyer bought on the copy at block 24,075,697
  for:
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
- who: r-0ee373d1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: in use: this address is the owner''s never-used redeployment. The sale runs on its earlier deployment
    0xf96b2b77, which has the same code and signer and is where USDT, the Wert relayer and the bonus cap are set
    and where the owner made 3 purchases. 0xf96b2b77 took a purchase at block 24,075,697, after this address was
    deployed at block 23,998,206. Here the owner''s nonce is 0 and no token or relayer is set. The card should state
    that this address is dormant (never used, a restart the owner could m (the card was edited after this answer)'
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentReceiver (the owner''s later redeployment): purchases go through only when the signature
    recovers trustedSigner, which is the owner''s own EOA 0x1ce7 (94 txs); a zero recovery reverts ECDSAInvalidSignature;
    the owner can setTrustedSigner. Dormant: owner purchase nonce 0, USDT and USDC not accepted, relayers unset;
    the owner runs the earlier copy 0xf96b2b77 (now an added row). LOW -> INFORMATIONAL PQ-17, liveness. The refuter
    objected that the card described an unused address as in use and that what-1 was inexact; the author revised
    it to dormant, naming the copy in use, with checks, and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads support the dormant purchase path, mandatory trusted-signer recovery and owner-controlled signer rotation; no duplicate covers this address."
  claims: "2844e61eed5e5105eca333d75b9f697c49f91ab1a78e9f6b88d484874abce97a"
related: []
---

## What happens

This dormant PaymentReceiver sells a token for ETH signed by the owner's key, paying the owner (10% to a named referrer). USDT and USDC are not accepted here; the owner runs an earlier copy instead. If that key's account takes real code, every purchase reverts; an EIP-7702 delegation still works.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6#code) recovers each purchase signature with ECDSA and accepts it only from the stored trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0x0ee373d19cf7429a66ede750cb0a9a03f824dbc6#code) lets the owner, the signer's own account, set a new signer without a signature.

## Reviewer notes

### Mechanism

buyWithNative, buyWithToken and buyWithNativeForWert each call verifySignature, which hashes the purchase data with the buyer's nonce, recovers the signer with OpenZeppelin ECDSA.recover and compares it with trustedSigner; a mismatch reverts with InvalidSignature. When the signer's account has real code, EIP-8151 makes the recovery return zero, which ECDSA.recover turns into a revert with ECDSAInvalidSignature. trustedSigner, owner and masterWallet are all 0x1ce762e6e0f1a283b2668aa32a436423021fd8d9, an account without code that has sent 94 transactions; setTrustedSigner is onlyOwner and replaces the signer by a direct call. The path is dormant: the address was made at block 23,998,206, the owner's purchase nonce here is 0, USDT and USDC are not accepted, and neither of the copy's two Wert relayers is set. The owner could still start it: ETH purchases need only its signature, and getNativeUsdPrice returns a price, so the ETH/USD feed passes the 3-hour staleness check. The owner runs the earlier copy 0xf96b2b77d9315143cd5790e4f10778b7f35a1d03 (made at block 23,947,248, same code size, owner and signer), which accepts USDT and USDC, has both relayers set and holds the owner's 3 purchases, one at block 24,017,888; a buyer bought there at block 24,075,697. Payments are forwarded to masterWallet in the same call; this contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: ECDSA uses Solidity's ecrecover, which fixes none.
- Ruled out: the old claim that setNativePriceFeed, setTokenPriceFeed and setWertRelayer replace the signer: they set price feeds and relayer flags; only setTrustedSigner replaces it.
- Ruled out: the copy in use, 0xf96b2b77d9315143cd5790e4f10778b7f35a1d03, is a row of its own, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
