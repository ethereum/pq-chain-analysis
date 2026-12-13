---
id: smartwallet-9d346788-rsa-passkey-owner
format: 2
title: 'Smart wallet lets an RSA passkey alone authorise its withdrawals'
status: confirmed
severity: MEDIUM
justification: 'One owner suffices and one owner is a 2,048-bit RSA passkey; the owners or the beacon''s owner can remove it'
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x9d346788a1b5b2314a70d589bf0c89411595a709"
  name: "SmartWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d346788a1b5b2314a70d589bf0c89411595a709#code
  proxy_of: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb4494f642f1a93b8cd11dc4c5288511fec713080"
value:
  usd: 5999
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Remove the RS256 passkey owner (removeRS256Owner), or have the beacon''s owner upgrade the wallet code.'
evidence_level: source
primitive: rsa
checks:
- id: rs256-added
  logs: "0x9d346788a1b5b2314a70d589bf0c89411595a709"
  topic: "0x89c8aba2858d99411971cdcdcca63a8c023bd846893b1b8975e97980728864da"
  from: 26347819
  to: 26347819
  count: 1
  says: 'The wallet registered an RS256 passkey owner (RS256OwnerAdded) at block 26,347,819.'
  for: [what, evidence-1, notes]
- id: owners
  call: "0x9d346788a1b5b2314a70d589bf0c89411595a709"
  data: "0xa0e67e2b"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fdea387654d1d1e1f6c7d2eca0042ab2ff01667f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000609bd1a56f319e380a74a1f1686a5a5c2828bd076f0888edab06bceb92f785640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100cc0b446633d3ef688e2f883d1db4fa3f7a90eca1259a867e8182ce80f317b2ce1093f7d6f09c08f4eb86c081cb1bb7f343533c2f6824e012500f9b1cd4556a327b90ae7d9ba7009840c78a2a358a368a674c6b7c4ccf6d46a31a2fb50bd5274aca88214821ba47ff147c34be63bfb69d384614d78a1fbd63422596d228a0d3bb2efdd6003b5355ebdec2948b757485dc239476be0ff08db3bcd9df8083dbc1d98b0652c43b41c545f778a18fccdf7a29b16e3711409c06ca0c99bb9b0f9190ef7324ad7b19a2a4443981e80cab2ae85879ca8fab1b7c946b0b91505bea4fda9ecee84b1ef6165040487767b52f02965cf6199da426f7d292ab4e4d624422880d00000000000000000000000000000000000000000000000000000000000000030100010000000000000000000000000000000000000000000000000000000000"
  says: 'getOwners at the block: an EOA owner and an RS256 owner with a 256-byte modulus and exponent 65537.'
  for: [what, justification, evidence-1, notes]
- id: threshold
  call: "0x9d346788a1b5b2314a70d589bf0c89411595a709"
  fn: threshold()(uint256)
  is: "1"
  says: 'One owner authorises any action.'
  for: [what, justification, notes]
- id: single
  source: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  file: src/module/MultiSignerAuth.sol
  line: 225
  has: 'if (required > 1) revert ThresholdNotMet(1, required);'
  says: 'With a threshold of 1, a single owner''s authorisation passes.'
  for: [what, evidence-2, notes]
- id: rs256-path
  source: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  file: src/module/MultiSignerAuth.sol
  lines: [289, 301]
  has: '!PasskeySignature.verifyRS256('
  says: 'An RS256 authorisation is checked as a WebAuthn RS256 signature under the stored modulus.'
  for: [what, evidence-2, notes]
- id: rsa
  source: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  file: src/libs/RSA.sol
  line: 84
  has: 'pop(staticcall(gas(), 0x05, dataPtr, mload(result), dataPtr, mLen))'
  says: 'The RSA check runs on the modexp precompile.'
  for: [what, notes]
- id: withdraw
  source: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  file: src/smartWallet/SmartWallet.sol
  lines: [366, 389]
  has: 'else IERC20(assets).safeTransfer(to, amount);'
  says: 'withdrawAssets sends tokens to a whitelisted address once an owner authorises it.'
  for: [what, evidence-2, notes]
- id: remove
  source: "0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa"
  file: src/module/MultiSignerAuth.sol
  line: 658
  has: 'function removeRS256Owner('
  says: 'The owners can remove the RS256 owner.'
  for: [action, justification, evidence-3, notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x9d346788a1b5b2314a70d589bf0c89411595a709"]
  is: "5999000000"
  says: 'The wallet holds 5,999 USDC of its user.'
  for: [what, whose]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a260ee-9989-72f0-8608-486b3fa339b8, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: getOwners lists the 256-byte RS256 owner beside the EOA, threshold is 1, one RS256 signature authorises withdrawAssets, and removeRS256Owner can drop it; no other card covers it."
  claims: "d8bee854f675818ff3f44cf1c04b9dfe7c7efb59b0f3fdd9734e233e2092cdca"
related: []
---

## What happens

This smart wallet holds its user's USDC and accepts any one owner's authorisation. One owner is a WebAuthn passkey with a 2,048-bit RSA key. A quantum attacker who factors that key can whitelist its own address and withdraw, even if the other owner moves to a post-quantum key.

## Evidence

- [The wallet](https://etherscan.io/address/0x9d346788a1b5b2314a70d589bf0c89411595a709) still lists an RS256 passkey owner at the block; its threshold is one owner.
- [MultiSignerAuth](https://etherscan.io/address/0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa#code) accepts one RS256 signature, and withdrawAssets then pays a whitelisted address.
- [removeRS256Owner](https://etherscan.io/address/0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa#code) lets the owners drop the passkey.

## Reviewer notes

### Mechanism

The address is a BeaconProxy of beacon 0x4dccabc3 (owner 0xb4494f64, the wallet factory), implementation SmartWallet 0xb5fd5c5f. getOwners at the block lists an EOA owner (0xfdea3876) and an RS256 passkey (credential 0x609bd1a5..., 2,048-bit modulus, exponent 65537), added at block 26,347,819. _verifyAuth (MultiSignerAuth.sol 198-237) needs threshold() owners, here 1; an RS256 authorisation is checked by PasskeySignature.verifyRS256, a PKCS#1 v1.5 SHA-256 check on modexp (RSA.sol line 84). With one owner, addToWhitelist and then withdrawAssets (after the coordinator's delay) or transferAssets move the wallet's tokens. The passkey key is the user's own device key, not an issuer's, so it is a wallet owner key under this pattern.

### Checks

- eth_getCode at block 26,598,000: 242 bytes
- EIP-1967 beacon slot at block 26,598,000: beacon 0x4dccabc37871d9915f7dee70e4c2da4d0f9788ff, implementation() 0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa
- owner() of the beacon at block 26,598,000: 0xb4494f642f1a93b8cd11dc4c5288511fec713080
- Sourcify/Blockscout for 0x9d346788a1b5b2314a70d589bf0c89411595a709: not verified
- Sourcify/Blockscout for 0xb5fd5c5f303204ec8735ebbf7c3bd825df7fbfaa: verified, name SmartWallet
- value at block 26,598,000: 0.00 ETH + 1 priced token = $5,999
- getOwners at block 26,598,000: owner types 0 (EOA 0xfdea3876...) and 3 (RS256, 256-byte modulus).
- 17 wallets of this beacon registered an RS256 owner (logs from block 26,000,000); this is the only one above $1,000 at the block. The others are listed on task #1139.
- Found by a structlog scan of callers of the modexp precompile with 2,048-bit moduli (task #1139).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: confirmed for #1341 after re-reading at the block; getOwners decodes to the EOA and the 256-byte RS256 key with exponent 65537, and threshold() is 1.
