---
id: dlooppayment-2c2963cb-rotate-signer-before-migrating
format: 2
title: Edition checkout stops if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing account moves to real code; its owner can set a new signing key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  name: DloopPayment
  code: verified
  code_url: https://etherscan.io/address/0x2c2963cb38bb3462857f419bda262e90abf5b8c9#code
  copies: 2
  family: 63f739c2f1befece4a8d51ff6dd01dc1
  upgradeable: 'no'
  admin: '0x11b0f1f43fe14b3b24d699ae940a8b21efc862d8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signing key with setSigningAddress before moving the signing account to real code.
evidence_level: source
checks:
- id: buy
  source: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  file: Users/svenschumacher/git/dloop/platform-registry/truffle/payment/contracts/DloopPayment.sol
  lines:
  - 138
  - 153
  has: paymentToken.transfer(artistAddress, artistAmount)
  says: after the signature check, the buyer's ETH is swapped for the payment token, which is paid to the artist
    and the platform address
  for:
  - what
- id: recover
  source: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  file: Users/svenschumacher/git/dloop/platform-registry/truffle/payment/contracts/DloopPaymentUtil.sol
  line: 13
  has: address actualSigner = ECDSA.recover(ethSignedHash, sig);
  says: the checkout signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  file: Users/svenschumacher/git/dloop/platform-registry/truffle/payment/contracts/DloopPayment.sol
  lines:
  - 128
  - 131
  has: validateSignature(hash, sig, getSigningAddress())
  says: buyEdition requires the recovered address to equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  file: Users/svenschumacher/git/dloop/platform-registry/truffle/payment/contracts/DloopPaymentGovernance.sol
  lines:
  - 28
  - 31
  has: function setSigningAddress(address signer) external onlyOwner {
  says: the owner replaces the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  fn: owner()(address)
  is: '0x11b0f1f43fe14b3b24d699ae940a8b21efc862d8'
  says: the owner that can call setSigningAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  fn: getSigningAddress()(address)
  is: '0x11b0f1f43fe14b3b24d699ae940a8b21efc862d8'
  says: the signing address is the owner's own account
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x11b0f1f43fe14b3b24d699ae940a8b21efc862d8'
  is: empty
  says: the owner and signing account has no code
  for:
  - evidence-2
- id: paused
  call: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so buyEdition is open
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  is: 0
  says: the contract holds no DAI, its payment token
  for:
  - what
- id: token
  call: '0x2c2963cb38bb3462857f419bda262e90abf5b8c9'
  fn: getSwapParams()(address,address,address)
  is:
  - '0xf164fc0ec4e93095b804a4795bbe1e041497b92a'
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the payment token is DAI at 0x6b17…1d0f
  for:
  - what
- id: dainame
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: the payment token's symbol is DAI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2c2963cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: DloopPayment buyEdition needs the stored signing key''s ECDSA signature; the owner
    (same live EOA) can setSigningAddress; not paused, holds 0. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "739c19f8f940a45c9cc8a7ebfda7df959ed41b6dd071c4414bbdd4a1ad13c78b"
related: []
---

## What happens

Checkout swaps a buyer's ETH for DAI and pays an artist and the platform only with an ECDSA signature from one stored key. If that key's account takes real code, checkouts fail until the owner sets a new key; an EIP-7702 delegation keeps working. It is not paused and holds no ETH or DAI.

## Evidence

- The [verified source](https://etherscan.io/address/0x2c2963cb38bb3462857f419bda262e90abf5b8c9#code) recovers the checkout signature with ECDSA and requires it to match the stored signing address.
- The [owner](https://etherscan.io/address/0x11b0f1f43fe14b3b24d699ae940a8b21efc862d8), an account without code that is also the signing key, can replace the key with setSigningAddress.

## Reviewer notes

### Mechanism

buyEdition (DloopPayment.sol lines 79-178, nonReentrant and whenNotPaused) checks the arguments, the expiry and that the checkout id is unused, hashes the checkout terms and requires validateSignature(hash, sig, getSigningAddress()) (line 129). validateSignature (DloopPaymentUtil.sol lines 299-307) applies the eth_sign prefix, recovers with OpenZeppelin ECDSA (plain ecrecover, all gas forwarded) and compares with the stored _signingAddress. It then swaps the buyer's ETH on the stored Uniswap router for DAI and pays the artist and the platform address. setSigningAddress (DloopPaymentGovernance.sol lines 249-252) is onlyOwner, a msg.sender check, so the owner can still rotate the key after its own account takes real code. At block 26,438,999 owner and signing address are the same account 0x11b0…62d8, which has no code and nonce 1,529; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: validateSignature has none (DloopPaymentUtil.sol lines 299-307).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls ecrecover directly (ECDSA.sol line 67), so nothing breaks under the change with nobody migrating.
- Ruled out: a direct path without a signature: buyEdition is the only payment function and always requires the signature.
- Ruled out: a signature another party holds and relies on later: the signature is checked once, in the buyer's own call, before any money moves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
