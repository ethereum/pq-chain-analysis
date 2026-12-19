---
id: psyche-ico-3ada1fba-rotate-signer-before-migrating
format: 2
title: Token sale refuses purchases if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  name: Psyche_ICO
  code: verified
  code_url: https://etherscan.io/address/0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6#code
  copies: 1
  admin: '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer key's account to real code.
evidence_level: source
checks:
- id: buy-eth
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  line: 308
  has: verifySign(paymentType, recipient, msg.sender, msg.value, sign);
  says: an ETH purchase is checked by verifySign
  for:
  - evidence-1
  - what
- id: buy-token
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  line: 313
  has: verifySign(paymentType, recipient, msg.sender, tokenAmount, sign);
  says: a token purchase is checked by verifySign
  for:
  - evidence-1
  - what
- id: guards
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 300
  - 302
  has: require(!usedNonce[sign.nonce], "Invalid Nonce");
  says: buyToken requires not paused, an enabled payment type and an unused nonce
  for:
  - notes
- id: ecdsa
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  line: 498
  has: address recoveredSigner = ethSignedMessageHash.recover(
  says: verifySign recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 505
  - 508
  has: recoveredSigner == signer,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: lib-recover
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is reported as an invalid signature
  for:
  - what
- id: lib-throw
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: liquidity
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 322
  - 325
  has: tokenAddress.balanceOf(address(this)) >= amount,
  says: a purchase needs the sale to hold enough of the sold token
  for:
  - evidence-3
  - what
- id: rotate
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  line: 240
  has: signer = signerAddress;
  says: setSignerAddress writes a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-admin
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 232
  - 234
  has: onlyRole(ADMIN_ROLE)
  says: setSignerAddress needs the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-token
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 452
  - 457
  has: tokenAddress = IERC20(_tokenAddress);
  says: the admin role can change the token the sale sells
  for:
  - notes
- id: recover-eth
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 360
  - 369
  has: 'walletAddress.call{value: balance}("");'
  says: recoverETH, an admin-role function, sends the sale's whole ETH balance to any address
  for:
  - whose
- id: recover-token
  source: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  file: contracts/16PsycheIco.sol
  lines:
  - 378
  - 389
  has: IERC20(_tokenAddress).safeTransfer(walletAddress, amount);
  says: recoverToken, an admin-role function, sends any token the sale holds to any address
  for:
  - whose
- id: signer
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: signer()(address)
  is: '0x792b151448967dbfad52a4bcec11d2f60d621fa2'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x792b151448967dbfad52a4bcec11d2f60d621fa2'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x792b151448967dbfad52a4bcec11d2f60d621fa2'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - notes
- id: owner
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: owner()(address)
  is: '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
  says: the owner
  for:
  - action
  - evidence-2
  - what
- id: admin-has
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
  is: true
  says: the owner holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
  is: 0
  says: the owner's account has sent no transaction
  for:
  - notes
- id: paused
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: pay-eth
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: paymentDetails(uint256)(string,address,address,uint256,bool)
  args:
  - 0
  is:
  - ETH
  - '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  - '0x0000000000000000000000000000000000000000'
  - 18
  - true
  says: ETH payment is enabled with its Chainlink feed
  for:
  - what
- id: pay-usdt
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: paymentDetails(uint256)(string,address,address,uint256,bool)
  args:
  - 1
  is:
  - USDT
  - '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 6
  - true
  says: USDT payment is enabled with its Chainlink feed
  for:
  - what
- id: price-eth
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: getLatestPrice(uint256)(uint256)
  args:
  - 0
  is: 180456000258
  says: the ETH feed passes the staleness check and returns 180456000258
  for:
  - notes
- id: price-usdt
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: getLatestPrice(uint256)(uint256)
  args:
  - 1
  is: 99900870
  says: the USDT feed passes the staleness check and returns 99900870
  for:
  - notes
- id: token
  call: '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  fn: tokenAddress()(address)
  is: '0xa4e3d605480a8121bf76beb5d1c1047f2f33fe8b'
  says: the sale sells this token
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0xa4e3d605480a8121bf76beb5d1c1047f2f33fe8b'
  fn: symbol()(string)
  is: PSY
  says: the sold token is PSY
  for:
  - notes
- id: sale-psy
  call: '0xa4e3d605480a8121bf76beb5d1c1047f2f33fe8b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  is: 0
  says: the sale holds 0 PSY
  for:
  - evidence-3
  - what
- id: owner-psy
  call: '0xa4e3d605480a8121bf76beb5d1c1047f2f33fe8b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a'
  is: 16000000000000000000000000000
  says: the owner holds 16000000000000000000000000000 PSY units
  for:
  - evidence-3
  - whose
- id: psy-supply
  call: '0xa4e3d605480a8121bf76beb5d1c1047f2f33fe8b'
  fn: totalSupply()(uint256)
  is: 16000000000000000000000000000
  says: the PSY supply is 16000000000000000000000000000 units
  for:
  - evidence-3
  - whose
- id: sale-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  is: 0
  says: the sale holds 0 ETH
  for:
  - notes
- id: sale-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6'
  is: 0
  says: the sale holds 0 USDT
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
- who: r-3ada1fba, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Psyche_ICO: ETH and USDT purchases need an ECDSA signature from the one stored signer; there
    is no ERC-1271 path, and setSignerAddress (admin role, held by the owner) replaces the signer. Dormant: the
    sale holds no PSY, ETH or USDT, so every purchase fails the liquidity check, though it is not paused and both
    feeds are fresh. The owner holds the whole PSY supply and can fund it. LOW -> INFORMATIONAL PQ-17, liveness;
    whose is operator. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only purchases, owner-authorized signer rotation, and a dormant sale with zero PSY; no alternate purchase path or duplicate was found."
  claims: "ec0fa293999944dee46837166e14246f1decaaf963442fb4ee3133b7b4347ac1"
related: []
---

## What happens

This PSY sale accepts ETH or USDT purchases only when one stored signer key signs them with ECDSA. If that key's account moves to real code, purchases revert until the owner replaces it; an EIP-7702 delegation still works. It holds no PSY, so the sale is dormant until it is funded.

## Evidence

- [buyToken](https://etherscan.io/address/0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6#code) recovers the purchase signature with ECDSA and requires the stored signer, for ETH and USDT alike.
- [setSignerAddress](https://etherscan.io/address/0x3ada1fba7c830cd08d6d3a424923bc3cf7e801b6#code) lets the admin role replace the signer; the owner holds that role.
- The sale holds no PSY and the [owner](https://etherscan.io/address/0x28d431e314c2d1a7ed9a967460f5a3ee2b1f713a) holds the whole supply, so purchases fail until PSY is sent in.

## Reviewer notes

### Mechanism

buyToken (lines 295-331) runs when the sale is not paused, the payment type is enabled and the nonce is unused. For ETH (type 0) and for tokens alike it calls verifySign with the amount paid (lines 306-314). verifySign (lines 479-509) hashes type, recipient, caller, amount and nonce under the signed-message prefix, recovers the address with ECDSA.recover, which reverts when the recovery returns nothing, and requires it to equal the stored signer. buyToken then requires the sale to hold enough PSY (lines 322-325) and sends it to the recipient. setSignerAddress (lines 232-243, admin role) replaces the signer; the owner holds the admin role. recoverETH and recoverToken (admin role) send the sale's ETH and tokens to any address. At the block: not paused; ETH and USDT payments enabled, and both Chainlink feeds pass the staleness check; the signer and the owner are accounts with no code that have sent no transaction; the owner holds the whole PSY supply; the sale holds 0 PSY, 0 ETH and 0 USDT. The signed path is dormant: every purchase fails the liquidity check until PSY is sent to the sale, which the owner can do, and setTokenAddress (admin role) can point the sale at another token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: verifySign only recovers and compares (lines 479-509).
- Ruled out: a purchase without the signer's signature: both payment branches of buyToken call verifySign (lines 306-314).
- Ruled out: a closed path: not paused, both payment types enabled, the owner can fund the sale with PSY.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover in the library (ECDSA.sol line 190), which forwards the gas it needs.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
