---
id: aegismintingjusd-bb0f32d1-rotate-signer-before-migrating
format: 2
title: JUSD mints and redeems stop if the trusted signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the trusted signer's account takes real code; the config owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  name: AegisMintingJUSD
  code: verified
  code_url: https://etherscan.io/address/0xbb0f32d176590faedc7bc552b7ead7a86809b520#code
  copies: 2
  family: c658b2e6af2f2397d71d17392109b253
  upgradeable: 'no'
  admin: '0x4fe78ef65bd8edded480efab030ba680646503c8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new trusted signer with setTrustedSigner on the config before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/lib/OrderLib.sol
  line: 66
  has: address signer = ECDSA.recover(orderHash, signature);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/lib/OrderLib.sol
  line: 69
  has: if (signer != expectedSigner) revert InvalidSignature();
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/AegisMintingJUSD.sol
  line: 280
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: mint checks the order against the config's trusted signer
  for:
  - evidence-1
  - what
- id: redeemsig
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/AegisMintingJUSD.sol
  line: 319
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: requestRedeem checks the order against the config's trusted signer
  for:
  - what
- id: incomesig
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/AegisMintingJUSD.sol
  line: 474
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: depositIncome checks the order against the config's trusted signer
  for:
  - what
- id: usercoll
  source: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  file: contracts/AegisMintingJUSD.sol
  line: 284
  has: IERC20(order.collateralAsset).safeTransferFrom(order.userWallet, address(this), order.collateralAmount);
  says: mint takes collateral from the user's wallet
  for:
  - whose
- id: config
  call: '0xbb0f32d176590faedc7bc552b7ead7a86809b520'
  fn: aegisConfig()(address)
  is: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  says: the config contract the minting contract reads
  for:
  - what
- id: signer
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: trustedSigner()(address)
  is: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  says: the trusted signer at the block
  for:
  - what
- id: signereoa
  code: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  is: empty
  says: the trusted signer has no code at the block
  for:
  - what
- id: setsel
  selector: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: setTrustedSigner(address)
  says: the config code has setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setowner
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  is: 0x
  says: setTrustedSigner succeeds when the config owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: setTrustedSigner reverts OwnableUnauthorizedAccount for anyone else
  for:
  - action
  - evidence-2
  - justification
- id: cfgowner
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: owner()(address)
  is: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  says: the config owner
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with threshold 3
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  fn: getOwners()(address[])
  is:
  - '0xa09a1319ace58b466d71377b958248265420cf6c'
  - '0x9bd53dda93630ba2856cbbd376e3ed04d3d23d21'
  - '0x0b241d2f1a060feae6968f7ced3221d4ab29d865'
  - '0x89caffdd8f3ca008aaeaa69ba85332ca85d18d3e'
  - '0x7eff43566b8c7491a39f81e3bf9e4d9b2d212787'
  says: the Safe has five owners
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb0f32d1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AegisMintingJUSD accepts mint, requestRedeem and depositIncome orders only with an ECDSA signature
    equal to aegisConfig.trustedSigner() (OrderLib.verify), no ERC-1271 path; the config''s owner, a live 3-of-5
    Safe, can replace the signer with setTrustedSigner (test calls: owner passes, others revert). Users are not
    recovered: they send their own orders. A signer moving to real code is a migration notice: PQ-17, INFORMATIONAL
    (the old row said LOW), rotate first. Refuter agreed; it read 0 ETH, USDC and USDT held and no JUSD locked in
    redeem requests. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint, requestRedeem and depositIncome call order.verify against aegisConfig.trustedSigner (lines 280, 319, 474; OrderLib 66-69), no ERC-1271; config owner Safe (3 of 5) can call setTrustedSigner, others revert"
  claims: "3f040324850fb95a59b9093e14b44b9c4ed0e6c649172c12601f8eada0500a69"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OrderLib.verify recovers with ECDSA and reverts unless the signer equals aegisConfig.trustedSigner() (OrderLib.sol:66,69) at all three call sites (mint:280, requestRedeem:319, depositIncome:474); the trusted signer is codeless at the block; setTrustedSigner succeeds from the config owner, a 3-of-5 Safe, and reverts OwnableUnauthorizedAccount (0x118cdaa7) from anyone else, so the key can be rotated before the signer account takes code"
  claims: "3f040324850fb95a59b9093e14b44b9c4ed0e6c649172c12601f8eada0500a69"
related: []
---

## What happens

Aegis's JUSD minting contract accepts mint, redeem and income orders only with a signature ECDSA recovers to the trusted signer stored in its config contract. If that signer's account takes real code, new orders stop; an EIP-7702 delegation keeps working, and the config owner can replace the key.

## Evidence

- [OrderLib.verify](https://etherscan.io/address/0xbb0f32d176590faedc7bc552b7ead7a86809b520#code) recovers the order signature with ECDSA and reverts unless it equals aegisConfig.trustedSigner().
- The [config contract](https://etherscan.io/address/0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00#code) has setTrustedSigner, which its owner, a 3-of-5 Safe, can call and anyone else cannot.

## Reviewer notes

### Mechanism

mint (AegisMintingJUSD.sol 268-303), requestRedeem (310-340) and depositIncome (464-505) call OrderLib.verify with aegisConfig.trustedSigner(). verify (OrderLib.sol 59-73) recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 66), requires userWallet == msg.sender (68) and signer == expectedSigner (69). aegisConfig is 0x90cc...db00; its trustedSigner is 0xb28c...008e, an account with no code. The config's setTrustedSigner (selector 0x56a1c701, unverified code) succeeds in an eth_call from its owner, the Safe 0x4fe7...03c8 (1.4.1, threshold 3), and reverts OwnableUnauthorizedAccount from another address. The minting contract's default admin (the same Safe) can also point it at another config (setAegisConfigAddress, line 558). Mint and redeem are not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: verify has none (OrderLib.sol 59-73), only ECDSA recovery.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: the user's own account: users act as msg.sender (OrderLib.sol 68) and are not recovered, so users whose accounts take real code keep minting and redeeming.
- Ruled out: path closed: mintPaused and redeemPaused are false at the block.
- Ruled out: pending redeems: approve, reject and withdraw need no signature, and totalRedeemLockedJUSD is 0 at the block.
- Ruled out: the copy of this code (the family counts 2 addresses) is not named in the dossier; it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
