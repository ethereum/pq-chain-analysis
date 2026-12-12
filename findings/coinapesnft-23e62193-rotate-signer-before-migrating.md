---
id: coinapesnft-23e62193-rotate-signer-before-migrating
format: 2
title: Coin Apes sale stops if a mint-pass signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23e621935566a3663aa92155e637785db46c6d89'
  name: CoinApesNFT
  code: verified
  code_url: https://etherscan.io/address/0x23e621935566a3663aa92155e637785db46c6d89#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbf8978106afab74e41a550dff2396d91cd6e030'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Set new signer keys with setBothSignerAddresses before either signer key's account moves to real code.
evidence_level: source
checks:
- id: match
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  line: 51
  has: 'return (isPrivate ? _whitelistSignerAddress : _signerAddress) == hash.recover(signature);'
  says: the ECDSA-recovered signer must equal the stored whitelist or public signer key
  for:
  - evidence-1
  - justification
  - what
- id: buy-live
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  lines:
  - 54
  - 55
  has: require(saleLive, "SALE_CLOSED");
  says: buy requires the sale to be open
  for:
  - evidence-1
  - what
- id: buy-sig
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  line: 56
  has: require(matchAddresSigner(hash, signature, false), "DIRECT_MINT_DISALLOWED");
  says: buy requires a pass from the public signer key
  for:
  - evidence-1
- id: wl-live
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  lines:
  - 74
  - 75
  has: require(saleLive, "SALE_CLOSED");
  says: whitelistBuy requires the sale to be open
  for:
  - evidence-1
  - what
- id: wl-sig
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  line: 76
  has: require(matchAddresSigner(hash, signature, true), "DIRECT_MINT_DISALLOWED");
  says: whitelistBuy requires a pass from the whitelist signer key
  for:
  - evidence-1
- id: cap
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  line: 14
  has: uint256 public constant CA_PUBLIC_VOLUME = 4144;
  says: the sale cap is 4,144 tokens
  for:
  - what
- id: price
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  line: 62
  has: require(CA_PRICE * tokenQuantity <= msg.value, "INSUFFICIENT_ETH");
  says: buyers pay for each token they mint
  for:
  - whose
- id: setters
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  lines:
  - 116
  - 127
  has: function setBothSignerAddresses(address addr, address addr2) external onlyOwner {
  says: the owner can replace the public, the whitelist or both signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-live
  call: '0x23e621935566a3663aa92155e637785db46c6d89'
  fn: saleLive()(bool)
  is: 'true'
  says: the sale is open at the block
  for:
  - what
- id: minted
  call: '0x23e621935566a3663aa92155e637785db46c6d89'
  fn: publicAmountMinted()(uint256)
  is: '728'
  says: 728 sale tokens are minted, below the cap
  for:
  - what
- id: owner
  call: '0x23e621935566a3663aa92155e637785db46c6d89'
  fn: owner()(address)
  is: '0xfbf8978106afab74e41a550dff2396d91cd6e030'
  says: the owner that can set the signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xfbf8978106afab74e41a550dff2396d91cd6e030'
  is: 9
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: pub-key
  storage: '0x23e621935566a3663aa92155e637785db46c6d89'
  slot: 16
  is: '0x000000000000000000000000755701d985fa2f073f349cff87d31f1fad95002e'
  says: the stored public signer key
  for:
  - notes
- id: wl-key
  storage: '0x23e621935566a3663aa92155e637785db46c6d89'
  slot: 17
  is: '0x000000000000000000000000b0949c5dcfc882b0bf796c86ae150670e446dc65'
  says: the stored whitelist signer key
  for:
  - notes
- id: pub-key-code
  code: '0x755701d985fa2f073f349cff87d31f1fad95002e'
  is: empty
  says: the public signer key has no code yet
  for:
  - notes
- id: wl-key-code
  code: '0xb0949c5dcfc882b0bf796c86ae150670e446dc65'
  is: empty
  says: the whitelist signer key has no code yet
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23e621935566a3663aa92155e637785db46c6d89'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: mint-tx
  tx: '0x9ff6af344003030eda9d1096b208a7aa9ee036c501aa4340d8c2a4db0a28c019'
  to: '0x23e621935566a3663aa92155e637785db46c6d89'
  ok: true
  says: a whitelistBuy paying 0.06 ETH succeeded
  for:
  - evidence-3
- id: withdraw-src
  source: '0x23e621935566a3663aa92155e637785db46c6d89'
  file: contracts/CoinApesNFT.sol
  lines:
  - 104
  - 105
  has: payable(msg.sender).transfer(address(this).balance);
  says: only the owner withdraws the sale proceeds
  for:
  - whose
- id: supply-2021
  call: '0x23e621935566a3663aa92155e637785db46c6d89'
  fn: totalSupply()(uint256)
  is: '728'
  at: 13838399
  says: 728 tokens existed right after the last recovery in the dossier (Dec 2021)
  for:
  - what
- id: supply-now
  call: '0x23e621935566a3663aa92155e637785db46c6d89'
  fn: totalSupply()(uint256)
  is: '728'
  says: the supply is still 728 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23e62193, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Coin Apes sale mints need a pass from one of two stored keys; open, none
    minted since Dec 2021; live owner can replace either key; whose corrected to operator after the refuter''s objection,
    refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Coin Apes sale stops if a mint-pass signer moves its account to real code: all 21 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "74a853c5352d6e2a8ea19515794cfc264813d0793321f97a80afcd318ae6654c"
related: []
---

## What happens

Sale mints of Coin Apes need a pass signed by one of two stored ECDSA keys; the sale is open, with 728 of 4,144 sale tokens minted, none since December 2021. If a key's account moves to real code, its passes fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [buy and whitelistBuy](https://etherscan.io/address/0x23e621935566a3663aa92155e637785db46c6d89#code) need an open sale and a pass whose ECDSA signer equals the stored public or whitelist key.
- The [owner](https://etherscan.io/address/0xfbf8978106afab74e41a550dff2396d91cd6e030) can replace either key with setSignerAddress, setPrivateSignerAddress or setBothSignerAddresses.
- A [whitelist mint](https://etherscan.io/tx/0x9ff6af344003030eda9d1096b208a7aa9ee036c501aa4340d8c2a4db0a28c019) for 0.06 ETH shows the signed path in use.

## Reviewer notes

### Mechanism

buy and whitelistBuy (lines 54-92) require saleLive, then matchAddresSigner (line 51) compares hash.recover(signature) with _whitelistSignerAddress or _signerAddress, then check the nonce, that the hash is keccak(sender, qty, nonce), the supply cap of 4,444, the sale cap of 4,144 (publicAmountMinted), per-mint and per-address limits and the 0.06 ETH price. At block 26,438,999: saleLive is true, locked false, publicAmountMinted 728, totalSupply 728, giftedAmount 0. The stored keys (slots 16 and 17) are 0x7557...002e (public) and 0xb094...dc65 (whitelist), both without code and with nonce 0, so presumed live. The owner 0xfbf8...e030 is an EOA (no code, nonce 9) and can replace either key (lines 116-127) and toggle the sale (line 112). The path is live: no cap is reached and the owner can reopen or close the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: matchAddresSigner (line 51) only compares the ECDSA-recovered address.
- Ruled out: a closed path: saleLive is true and 728 of the 4,144 sale tokens are minted, so the signed mint is open at the block.
- Ruled out: a mint without a pass: gift (lines 94-102) is owner-only and limited to 300 airdrop tokens; buyers have no direct path.
- Ruled out: a rated issue that breaks by itself: the recovery uses the library with all gas forwarded, and no replay is listed for this code.
- Ruled out: a separate owner notice: withdraw (line 105) pays the owner with a 2,300-gas transfer, but the contract holds no ETH at the block; not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
