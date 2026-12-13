---
id: cryptocytesale-7a818831-rotate-signer-before-migrating
format: 2
title: Token sale stops selling if its trusted signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  name: CryptoCyteSale
  code: verified
  code_url: https://etherscan.io/address/0x27644c7d0065a49de09903ac419a85312dc8da48#code
  proxy_of: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
value:
  usd: 2
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Call updateTrustedSigner to install a fresh signer key before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  file: CryptoCyteSale.sol
  line: 2281
  has: require(digest.recover(signature) == trustedSigner, "Invalid signature");
  says: a purchase completes only when the signature recovers to the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  fn: trustedSigner()(address)
  is: '0xe2e626fee622c3d88b88a3465b01deb2b96d6e32'
  says: the stored signer that the purchase signature must recover to
  for:
  - what
- id: signerkey
  code: '0xe2e626fee622c3d88b88a3465b01deb2b96d6e32'
  is: empty
  says: the trusted signer is an ordinary account with no code today
  for:
  - notes
- id: signeridle
  nonce: '0xe2e626fee622c3d88b88a3465b01deb2b96d6e32'
  is: 0
  says: the trusted signer has never sent a transaction; it signs purchases only
  for:
  - notes
- id: rotate
  source: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  file: CryptoCyteSale.sol
  lines:
  - 2314
  - 2316
  has: function updateTrustedSigner(address newSigner) external onlyOwner {
  says: the owner can replace the trusted signer key at any time
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  fn: owner()(address)
  is: '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  says: the owner that can rotate the key
  for:
  - action
  - evidence-3
  - what
- id: owneralive
  nonce: '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  is: 52
  says: the owner is an active account, so it can call the rotation
  for:
  - action
  - what
- id: paused
  call: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: bought1
  logs: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  topic: '0x4de043cc4ba0165660eed5da19d891f500d4a16afc25d54d02ad2e97d8521ade'
  from: 23444814
  to: 23444814
  min: 1
  has: '5553444300000000000000000000000000000000000000000000000000000000'
  says: a purchase paying USDC completed in this block
  for:
  - evidence-2
  - what
- id: bought2
  logs: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  topic: '0x4de043cc4ba0165660eed5da19d891f500d4a16afc25d54d02ad2e97d8521ade'
  from: 23444986
  to: 23444986
  min: 1
  has: '5553445400000000000000000000000000000000000000000000000000000000'
  says: a purchase paying USDT completed in this block
  for:
  - evidence-2
  - what
- id: paid1
  tx: '0x2f190982aaeb7206985cd372d55b6c315786ce50b09cfec06caf3dbe00ed10ac'
  to: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  ok: true
  says: the USDC purchase transaction succeeded against the proxy
  for:
  - evidence-2
- id: paid2
  tx: '0x987a9feddf9d1af0ee37c6b6f26a09c307f9a3b9f51da60f9e9347d21ecf3a08'
  to: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  ok: true
  says: the USDT purchase transaction succeeded against the proxy
  for:
  - evidence-2
- id: tokens
  source: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  file: CryptoCyteSale.sol
  lines:
  - 2291
  - 2297
  has: keccak256(bytes("WBTC"))
  says: the accepted payment tokens are WBTC, USDC and USDT
  for:
  - what
- id: cdsymbol
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: symbol()(string)
  is: CD355
  says: the symbol of the token the sale sells
  for:
  - what
- id: cddecimals
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: decimals()(uint8)
  is: 6
  says: the sale token has 6 decimals
  for:
  - notes
- id: stock
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 999998
  says: the sale's remaining token stock at the block
  for:
  - what
  - whose
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 1000000
  says: the USDC the sale holds, its received payment
  for:
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 1000000
  says: the USDT the sale holds, its received payment
  for:
  - whose
- id: ethzero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 0
  says: the sale holds no ETH
  for:
  - whose
- id: sweeps
  source: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  file: CryptoCyteSale.sol
  line: 2223
  has: function withdrawAllCryptoCyte(address to) external onlyOwner nonReentrant {
  says: the owner can move the whole token stock out
  for:
  - whose
- id: sweeppay
  source: '0x27644c7d0065a49de09903ac419a85312dc8da48'
  file: CryptoCyteSale.sol
  line: 2229
  has: function withdrawPaymentToken(string calldata tokenSymbol, address to) external onlyOwner nonReentrant {
  says: the owner can move the whole payment-token balance out
  for:
  - whose
- id: domainzero
  storage: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  slot: 152
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-712 domain separator slot is 0, so the current initialize never ran
  for:
  - notes
- id: initns
  storage: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the initialize state says initialized, so initialize cannot run again
  for:
  - notes
- id: unsetupgrade
  storage: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  slot: 153
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 23459247
  says: the signer slot was still unset when the current implementation arrived
  for:
  - notes
- id: setdate
  storage: '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  slot: 153
  is: '0x000000000000000000000000e2e626fee622c3d88b88a3465b01deb2b96d6e32'
  at: 23465452
  says: the signer slot already held the current key at block 23465452
  for:
  - notes
- id: stockthen
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 999998
  at: 23444986
  says: the stock at the second purchase's block, the same as today
  for:
  - notes
- id: usdcthen
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 1000000
  at: 23444814
  says: the USDC arrived with the first purchase
  for:
  - notes
- id: usdtthen
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a8188317b0550b49e04e79a624cb8149f8ffeb3'
  is: 1000000
  at: 23444986
  says: the USDT arrived with the second purchase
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
- who: r-0x7a818831, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoCyteSale proxy 0x7a818831 (PQ-17, INFORMATIONAL): a live token sale (verified CryptoCyteSale
    behind an ERC-1967 proxy, the removed implementation 0x27644c7d''s code) that completes a purchase of its CD355
    token for WBTC, USDC or USDT only when the payment signature recovers to its stored trusted signer; two purchases
    have completed. If that signer account takes real code, purchases revert until the owner 0xa52dd3de rotates
    the key with updateTrustedSigner. Refuter agreed, no corrections. Settled re-rated from LOW to INFORMATIONAL:
    a migration notice - the break needs the signer account itself to take code, an act the key holder chooses,
    and the owner can rotate the key before it; only the operator''s own  sits in the sale.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: purchases complete only on a signature recovering to the stored trusted signer, two real purchases cited, owner can updateTrustedSigner."
  claims: "4f7ada6cfb0feacc89aa62488faccf101c0e3f7bec4afd5c8fe5b3ceb8ddc328"
related: []
---

## What happens

This live sale sells its CD355 token for WBTC, USDC or USDT, and completes only purchases its stored trusted signer has signed. If that signer's account takes real code, purchases revert until the owner installs another key; an EIP-7702 delegation keeps working. Two purchases have completed.

## Evidence

- The [verified source](https://etherscan.io/address/0x27644c7d0065a49de09903ac419a85312dc8da48#code) lets a purchase complete only when the signature recovers to the stored trusted signer.
- A [first purchase](https://etherscan.io/tx/0x2f190982aaeb7206985cd372d55b6c315786ce50b09cfec06caf3dbe00ed10ac) paid USDC and a [second](https://etherscan.io/tx/0x987a9feddf9d1af0ee37c6b6f26a09c307f9a3b9f51da60f9e9347d21ecf3a08) paid USDT.
- The [owner](https://etherscan.io/address/0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a) can replace the signer key at any time with updateTrustedSigner.

## Reviewer notes

### Mechanism

buyCryptoCyteDirect (lines 2254-2309) hashes the buyer, token, amounts, nonce and expiry with the EIP-712 domain and requires digest.recover(signature) == trustedSigner (line 2281); the recovered address is compared with nothing else, and there is no ERC-1271 branch. trustedSigner is written by initialize (line 2180) and by updateTrustedSigner, which is onlyOwner (lines 2314-2316). At block 26,438,999 the proxy runs implementation 0x27644c7d0065a49de09903ac419a85312dc8da48, upgraded there on 2025-09-28 (block 23459247). That implementation's initialize has not run: the domain separator at slot 152 is 0 and the initialize state says the contract was initialized before, so only the owner's updateTrustedSigner can have written the signer slot, which is unset at the upgrade block and holds the current key 0xe2e626fee622c3d88b88a3465b01deb2b96d6e32 by block 23465452 (2025-09-29). The two recorded purchases (blocks 23444814 and 23444986, one paying USDC and one paying USDT, 1,000,000 six-decimal units each) ran under the earlier implementation 0xf0a07c9d61778b39d569e0d80a728b9dc8b4dd3c, before this code; the stock is the same 999,998 six-decimal units of CD355 at the second purchase's block and at this block, so no purchase has completed since (an owner withdrawal and re-funding could hide one). The owner can also replace the code: upgradeToAndCall is protected by an onlyOwner _authorizeUpgrade (line 2198).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the purchase function only recovers the signature and compares it with the stored signer (lines 2254-2309); the verified source calls no isValidSignature.
- Ruled out: the key unset or already code: the stored signer is an account with no code that has never sent a transaction, and it is the exact value the purchase check compares with.
- Ruled out: the sale closed for good: it is not paused, it still holds its stock and both payments, and the owner (52 transactions at the block) has already used the rotation function once.
- Ruled out: a purchase path without the signature: the only function that sells the token is buyCryptoCyteDirect; the rest are owner withdrawals, whitelist and pause settings.
- Ruled out: a gas finding beside this notice: the dossier lists no replay for this contract, and the code carries no fixed gas amount on the recovery path.
- Ruled out: purchases under the code now running: the two recorded purchases ran under the earlier implementation; the stock and both payment balances are the same at their blocks as at this block, so no later purchase shows in the balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
