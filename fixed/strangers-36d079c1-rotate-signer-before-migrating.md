---
id: strangers-36d079c1-rotate-signer-before-migrating
format: 2
title: Strangers whitelist mint fails if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key moves to real code; the owner can set a new key first, and the mint
  is off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d079c175026a046da91e1b3912a4345812340d'
  name: Strangers
  code: verified
  code_url: https://etherscan.io/address/0x36d079c175026a046da91e1b3912a4345812340d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9721ecf4f571b109d215a91c10ef2a5f469fd9b1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Set a new key with setWalletSignature before the signature wallet's account moves to real code or the whitelist
  mint reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  line: 1534
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers the signer with ecrecover and compares it with the stored signature wallet
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  lines:
  - 1454
  - 1455
  has: require(verify(signature, msg.sender), "wallet is not whitelisted");
  says: mintWhitelist needs the whitelist active and a valid signature for the caller
  for:
  - what
- id: rotate
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  lines:
  - 1394
  - 1395
  has: function setWalletSignature(address _wallet) external onlyOwner {
  says: the owner can replace the signature wallet
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x36d079c175026a046da91e1b3912a4345812340d'
  fn: owner()(address)
  is: '0x9721ecf4f571b109d215a91c10ef2a5f469fd9b1'
  says: the owner that can call setWalletSignature
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x9721ecf4f571b109d215a91c10ef2a5f469fd9b1'
  is: 84
  says: the owner account has sent 84 transactions
  for:
  - notes
- id: signer
  storage: '0x36d079c175026a046da91e1b3912a4345812340d'
  slot: '0xc'
  is: '0x000000000000000000000000dab20f3d4393c72839c9949e873efeb17d6e551d'
  says: the stored signature wallet is 0xdab2...551d
  for:
  - what
- id: signer-code
  code: '0xdab20f3d4393c72839c9949e873efeb17d6e551d'
  is: empty
  says: the signature wallet has no code at the block
  for:
  - notes
- id: inactive
  call: '0x36d079c175026a046da91e1b3912a4345812340d'
  fn: whitelistIsActive()(bool)
  is: false
  says: the whitelist mint is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x36d079c175026a046da91e1b3912a4345812340d'
  fn: totalSupply()(uint256)
  is: 1555
  says: 1,555 tokens have been minted
  for:
  - evidence-2
  - what
- id: cap
  call: '0x36d079c175026a046da91e1b3912a4345812340d'
  fn: maxItems()(uint256)
  is: 1000
  says: the supply cap is 1,000, below what is minted
  for:
  - evidence-2
  - what
- id: reopen-active
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  lines:
  - 1358
  - 1360
  has: whitelistIsActive = _isActive;
  says: the owner can turn the whitelist mint back on
  for:
  - what
- id: reopen-cap
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  lines:
  - 1378
  - 1379
  has: maxItems = _max;
  says: the owner can raise the supply cap
  for:
  - what
- id: withdraw
  source: '0x36d079c175026a046da91e1b3912a4345812340d'
  file: Strangers.sol
  lines:
  - 1517
  - 1518
  has: '(success,) = payable(__walletTreasury).call{value: address(this).balance}("");'
  says: only the owner can withdraw the contract's ETH, to the treasury
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36d079c175026a046da91e1b3912a4345812340d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36d079c1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Strangers whitelist mint needs one stored key; dormant (whitelist off,
    supply above cap), live owner can reopen and setWalletSignature; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Strangers whitelist mint fails if its signing key moves to real code: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers th"
  claims: "b8229814cb68ac8e7602078df746f5af8b53d8e9130f33117acc3c9b5aabac24"
related: []
---

## What happens

Strangers' whitelist mint admits a buyer only with an ECDSA signature from one stored key, which the owner can replace. The mint is off and supply is above its cap; if the owner reopens it after that key moves to real code, whitelist mints fail.

## Evidence

- [verify](https://etherscan.io/address/0x36d079c175026a046da91e1b3912a4345812340d#code) compares the ECDSA-recovered address with the stored key; setWalletSignature lets the owner replace it.
- The [contract](https://etherscan.io/address/0x36d079c175026a046da91e1b3912a4345812340d#readContract) has the whitelist mint inactive, and 1,555 tokens minted against a cap of 1,000.

## Reviewer notes

### Mechanism

mintWhitelist (lines 1452-1468) requires the start time to have passed, whitelistIsActive, and verify(signature, msg.sender). verify (lines 1526-1535) recovers the signer of keccak256(target) with ecrecover and compares it with __walletSignature (slot 12, 0xdab2...551d at the block, an account with no code and nonce 0). It also requires numToMint + totalSupply <= maxItems. setWalletSignature (lines 1394-1395, onlyOwner) replaces the key; the owner is 0x9721...9b1, an account with no code and nonce 84. At the block whitelistIsActive is false and totalSupply 1,555 exceeds maxItems 1,000, so the path is dormant; the owner can reopen it with setIsActive and setMaxItems. Minted ETH stays in the contract until the owner calls withdraw, which sends it to the treasury; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signing key with real code: verify has none (lines 1526-1535).
- Ruled out: a closed path: the owner is a live account (nonce 84) that can call setIsActive and setMaxItems, so the whitelist mint can reopen.
- Ruled out: a second mint path: mintPublic (lines 1473-1474) needs no signature but is gated by publicIsActive, false at the block; it is not the whitelist allowance.
- Ruled out: a break with nobody migrating: the call to the precompile forwards all gas, and the dossier lists no replay of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
