---
id: contract-88508306-signer-upgrade-only
format: 2
title: "A vault's withdrawals stop once three price signers take real code"
status: candidate
severity: HIGH
justification: "Once three signers take real code, holders can't withdraw or make them vouch; only the live owner's upgrade ends it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c#code
  proxy_of: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Upgrade the vault and its strategy to a price check whose signers the owner can replace, before the signers' keys migrate."
evidence_level: executed
checks:
- id: actor
  code: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: empty
  says: "the owner of the proxy admin, who can upgrade the vault, is a plain key"
  for: [justification, action, notes]
- id: owner-of-admin
  call: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
  fn: owner()(address)
  is: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  says: "the proxy admin's owner is that account"
  for: [justification, evidence-3, action]
- id: "withdrawal"
  tx: "0x5fe19218669bd732f7d88b62334f2f9c8fe6503c02052414370f3216b2c13f46"
  to: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  ok: true
  says: "a holder's withdrawal, sent with signed prices, succeeded"
  for: [what, evidence-2, notes]
- id: "withdraw-then"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  data: "0xb460af94ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000d6cfdea600e260ab9a3d1ca72ed35f13c87ecc59000000000000000000000000d6cfdea600e260ab9a3d1ca72ed35f13c87ecc5944414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5cb810196f5c3c4d000000020000001b705bee487ca1e915be8da2919ab8f0aee077e379786ecfabb041937ed8ed0c76b9dc34072da9aa9eb237f92c6d92143843c9f63dc4fcb5c196deb7dcfbf013e1b44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5c1ba0196f5c3c4d0000000200000019e04d8858b7df3739e1eb9535038de7bdb8c2487d13778928bd6661608b399b2668d8a767bc0d500cc9eb6d9d1afd03739cd963f6569e82f3cff00699d4687c71c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5cb810196f5c3c4d0000000200000010ce8b6b94855456146ef83d1c9c7f480387ece931421b358b80823e3512ef2e770d843c1806b12f75acf28df5ffa7cd47fe7178490e6444467d42e94a0a2121d1c77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004834a430780196f5c3c4d000000020000001ac56477e65b8f5ecfe8a91f28a98ebd50f6dcf4a6ab48f8954cf6f4fe516549152c3cb64231838c1b10724187fa24e4ec59a6950f506914eb751f45801e60d201b77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004834a430780196f5c3c4d000000020000001d886fb3df37db8202f7c4126018e5da6a7aaf20c89a4e0db286cb468dd04a37a6bb7accb307085b932b34edaf3ca3a64b8beaf5ad660ca9c520f0b2695138f7b1b77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004834a430780196f5c3c4d000000020000001f7ac660755d6fd5666f9b32bd95c8cfe70136c96f50623fda81c8e5adaab9d5540c1d3b25aa02768391c4baf4c62128c957b3a3e19511ffdc892ef96a704fdd31b45544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c1250307c0196f5c3c4d000000020000001f68ca56f14c9cb35f087fb0f14da43b31c238dd89168edbeb23a1e4b1db90f46032d4cd99e3b34f368f27303f1d5b0242e1bd3ffb3a59f582d1b1d4bbe9f13c41c45544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c11f0fb950196f5c3c4d000000020000001115652972a40b108bf6cb9099539588b7ea1c43e9b9c9e6e9a9ee6d4be151db862cd6ef0f30c92f3514a12ab92872988da7ad56c3e262cf007b895d12cbcf5c91b45544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c13b31d820196f5c3c4d00000002000000192af351ba6810dab21fc3aa3aec1344ed1d12a8ae3635674cdfefbaf9ab21372285e044e28fc7af0e17c14f88c43df1b61366ad5eb69d2b80a93f129cc7cc3e61c00093137343738373939383038333023302e332e3623756e646566696e656400001d000002ed57011e0000"
  from: "0xd6cfdea600e260ab9a3d1ca72ed35f13c87ecc59"
  at: 22535359
  is: "0x00000000000000000000000000000000000000000000000f7dce037d1c56a3a0"
  says: "one block earlier the same call goes through"
  for: [evidence-2, notes]
- id: "no-price"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  data: "0xb460af94ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000031ccd63c654c61446288546da9ead31b17b99db000000000000000000000000031ccd63c654c61446288546da9ead31b17b99db0"
  from: "0x31ccd63c654c61446288546da9ead31b17b99db0"
  reverts_with: "0xe7764c9e"
  says: "a withdrawal without signed prices is refused"
  for: [what, evidence-2, justification]
- id: "other-signers"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  data: "0xb460af94ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000031ccd63c654c61446288546da9ead31b17b99db000000000000000000000000031ccd63c654c61446288546da9ead31b17b99db04554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a2bae109c00000002000000180157c98cad2a36d87da1d593eeceb826ac74b53f02984851d46323206faa03312640b622144b794d77899ccef076cd492a13f73c99eeb128340be62e75045701b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a2bae109c0000000200000011c73977d093e514a20e6875e1c72cfee098d0c00af4c85eec2d3214ad84b511b1f479b3a6592bf64509be576e9722581845ebe3e16dfe1652c9699ac64c212e81b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a2bae109c000000020000001815c9ea0cb20215017e1bd5522252c443f01ab314ac19a39d9f078bd67472c2c3373f8ba8f68951b9e3a49cfeede2a352984c0d0d63d28ef46f42519ecabb5941c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a2bae109c000000020000001bf439ef66eddc831489cd2b9d05c1901ad7f5e9ccfadd704d820fb2c7fa2694c5526a1d5bb55ab1e8216b1c186171a1447341e43706ac4fe8a01867fc51716661c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a2bae109c0000000200000010b29b4153b2a8adde22bb3b3e2b395584a60e99464b3dac2e9874b99434792ca25c0fd712a7d5335d03ebd38db35b6a757cecd0a9758ee35344744ae917c5b921c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a2bae109c000000020000001d7870e0e1718a0940dd1cf96433e01dab6f3b1a752e1cfedfab115b18943987b2b09895cbdff8710e1285d810d6afcabb0a9db35dd5ae5927cf9663300ad77c81b44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a2bae109c000000020000001c548dd61f1a9819930d44823be47ea3944f29248b42e839912e6ee1178b651a73f746e0fd82bd9ba4d9ba17f112d347afe9b75de267a57bd3c164b6fcc0ca9ee1b44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a2bae109c000000020000001a1c0fb0d66de590b4fdf5301f7028d5ac33f67d7a7098a76b472265d81084c4c75e144c929f02f8a4a8c3662cc413e0a4b9cd1d3c997d60bf20dde73e95995931b44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a2bae109c0000000200000011be14430c16c2b73f60d2c21a29410243809dbad644941a7d1dbba75aac19d2300c569a45798e43b8b38e4fdbf22cafebdfd3a9c2f748d6531ae0a2db37b80d71c0009000000000002ed57011e0000"
  from: "0x31ccd63c654c61446288546da9ead31b17b99db0"
  reverts_with: "0xec459bc0"
  says: "with prices signed by three other keys it is refused: the signer is not authorised"
  for: [what, evidence-2, justification]
- id: "threshold"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  fn: "getUniqueSignersThreshold()(uint256)"
  is: 3
  says: "three of the signers must sign each price"
  for: [what, evidence-1, justification]
- id: "signer-1"
  bytecode: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  has: "738bb8f32df04c8b654987daaed53d6b6091e3b774"
  says: "signer 1 of five stands in the implementation's code"
  for: [what, evidence-1, justification]
- id: "signer-1-plain"
  code: "0x8bb8f32df04c8b654987daaed53d6b6091e3b774"
  is: empty
  says: "it is an account with no code today"
  for: [notes]
- id: "signer-2"
  bytecode: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  has: "73deb22f54738d54976c4c0fe5ce6d408e40d88499"
  says: "signer 2 of five stands in the implementation's code"
  for: [what, evidence-1, justification]
- id: "signer-2-plain"
  code: "0xdeb22f54738d54976c4c0fe5ce6d408e40d88499"
  is: empty
  says: "it is an account with no code today"
  for: [notes]
- id: "signer-3"
  bytecode: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  has: "7351ce04be4b3e32572c4ec9135221d0691ba7d202"
  says: "signer 3 of five stands in the implementation's code"
  for: [what, evidence-1, justification]
- id: "signer-3-plain"
  code: "0x51ce04be4b3e32572c4ec9135221d0691ba7d202"
  is: empty
  says: "it is an account with no code today"
  for: [notes]
- id: "signer-4"
  bytecode: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  has: "73dd682daec5a90dd295d14da4b0bec9281017b5be"
  says: "signer 4 of five stands in the implementation's code"
  for: [what, evidence-1, justification]
- id: "signer-4-plain"
  code: "0xdd682daec5a90dd295d14da4b0bec9281017b5be"
  is: empty
  says: "it is an account with no code today"
  for: [notes]
- id: "signer-5"
  bytecode: "0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  has: "739c5ae89c4af6aa32ce58588dbaf90d18a855b6de"
  says: "signer 5 of five stands in the implementation's code"
  for: [what, evidence-1, justification]
- id: "signer-5-plain"
  code: "0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de"
  is: empty
  says: "it is an account with no code today"
  for: [notes]
- id: "upgrade"
  call: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
  data: "0x99a88ec400000000000000000000000088508306e43fce43f7f2c1e7d73c88cf6a523f6c0000000000000000000000001b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  is: "0x"
  says: "the owner of the proxy admin can change the implementation"
  for: [justification, evidence-3, action, notes]
- id: "upgrade-other"
  call: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
  data: "0x99a88ec400000000000000000000000088508306e43fce43f7f2c1e7d73c88cf6a523f6c0000000000000000000000001b6be564b8d34285ad61914b2783f44f4bb0cb4c"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [evidence-3, notes]
- id: "owner-live"
  nonce: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  min: 1817
  says: "that owner is a live account"
  for: [justification, notes]
- id: "assets"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  fn: "totalAssets()(uint256)"
  is: "218865850838239998647"
  says: "the vault counts about 218.9 units of assets for its holders"
  for: [notes]
- id: "own-sdai"
  call: "0x83f20f44975d03b1b09e64809b757c47f942beea"
  fn: "balanceOf(address)(uint256)"
  args: ["0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"]
  is: 0
  says: "the vault holds no sDAI itself"
  for: [justification, notes]
- id: "own-dai"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"]
  is: 0
  says: "nor any DAI"
  for: [justification, notes]
- id: "strategy-position"
  call: "0x78f897f0fe2d3b5690ebae7f19862deacedf10a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf9dba61260527724d567abbab573e751bf26cc7c"]
  is: "382532040615830359377"
  says: "the holders' money is a Spark position of about 382.5 sDAI that the strategy holds"
  for: [justification, notes]
- id: "sweep-owner"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  data: "0x01681a6200000000000000000000000083f20f44975d03b1b09e64809b757c47f942beea"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  is: "0x"
  says: "the owner may sweep a token out of the vault, which holds none of the money"
  for: [justification, notes]
- id: "strategy-refuses"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000"
  from: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  reverts_with: "insufficient-balance"
  says: "the vault can't draw 100 sDAI from the strategy without the signed step that takes it out of Spark"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-f9dba612-signer-upgrade-only
---

## What happens

This vault takes a withdrawal only with prices that three of five keys signed with ECDSA. The five are fixed in its code. If three of those accounts take real code, no price passes and holders can't withdraw until the owner upgrades the vault. Holders can't make a signer vouch.

## Evidence

- [The implementation](https://etherscan.io/address/0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c#code) names the five signers as constants and needs three of them for each price.
- [A holder's withdrawal](https://etherscan.io/tx/0x5fe19218669bd732f7d88b62334f2f9c8fe6503c02052414370f3216b2c13f46) went through with signed prices; without them, or signed by other keys, the vault refuses.
- [The proxy admin](https://etherscan.io/address/0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62#code) lets one live account upgrade the vault; nothing else replaces a signer.

## Reviewer notes

### Mechanism

The vault is CIAN's sDAI pool by its own name(); its code is unverified, read as bytecode and run. The prices are ETH, wstETH and DAI. deposit, depositDAI, mint, withdraw, redeem, updateOracle and the redeem manager's confirmation (0x5aea516b) all read RedStone price packages from the end of the calldata: each is recovered with ecrecover, mapped to one of five constants (0xec459bc0 if none) and counted to three. Leaving takes requestRedeem, the manager's confirmation, then withdraw; the last two need prices, so nobody gets out without the signers. The holder or the manager sends, the signers don't, and no direct call replaces them: unfixed third-party (patterns.md, PQ-17).

Rated HIGH: people who did nothing would have funds locked for good, and a live owner's upgrade prevents it.

### Checks

- eth_getCode at block 26,726,400: 2,188 bytes
- EIP-1967 implementation slot at block 26,726,400: 0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c
- EIP-1967 admin slot at block 26,726,400: 0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62
- Routescan for 0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0x1b6be564b8d34285ad61914b2783f44f4bb0cb4c: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- The strategy 0xf9dba61260527724d567abbab573e751bf26cc7c has the same five signers and its own entry (contract-f9dba612-signer-upgrade-only).
- The vault holds no sDAI and no DAI, the only two tokens Etherscan shows it ever received. The money is the strategy's Spark position.
- The owner's functions can't free it. sweep(address) pays out only what the vault holds itself. updateStrategy names another strategy and leaves the position where it is. The others set fees, limits, the pause, the price source and the redeem manager (selectors read from the implementation).

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973.
- 2026-12-29: the strategy's entry is no longer in fixed/; a forged-price run and a count of shares no check showed are dropped (#6034).
- 2026-12-29: the check of who can upgrade read a withdrawing holder's account; it reads the proxy admin's owner now (batch 34, #6034).
- 2026-12-29: checks added for the vault's own balances and the owner's functions (batch 35, #6034).
