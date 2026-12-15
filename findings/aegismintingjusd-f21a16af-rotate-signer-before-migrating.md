---
id: aegismintingjusd-f21a16af-rotate-signer-before-migrating
format: 2
title: Signed JUSD mint and redeem orders stop if the trusted signer takes real code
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
  address: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  name: AegisMintingJUSD
  code: verified
  code_url: https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4fe78ef65bd8edded480efab030ba680646503c8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new trusted signer with setTrustedSigner on the config before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/lib/OrderLib.sol
  line: 66
  has: address signer = ECDSA.recover(orderHash, signature);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/lib/OrderLib.sol
  line: 69
  has: if (signer != expectedSigner) revert InvalidSignature();
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/AegisMintingJUSD.sol
  line: 280
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: mint checks the order against the config's trusted signer
  for:
  - evidence-1
  - what
- id: redeemsig
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/AegisMintingJUSD.sol
  line: 319
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: requestRedeem checks the order against the config's trusted signer
  for:
  - what
- id: incomesig
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/AegisMintingJUSD.sol
  line: 473
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: depositIncome checks the order against the config's trusted signer
  for:
  - what
- id: usercoll
  source: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  file: contracts/AegisMintingJUSD.sol
  line: 284
  has: IERC20(order.collateralAsset).safeTransferFrom(order.userWallet, address(this), order.collateralAmount);
  says: mint takes collateral from the user's wallet
  for:
  - whose
- id: config
  call: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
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
- id: minter
  call: '0x2332e3fdecb44695bad61428cacbd717c8646cf9'
  fn: minter()(address)
  is: '0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d'
  says: this contract is the JUSD token's minter
  for:
  - what
- id: supply
  call: '0x2332e3fdecb44695bad61428cacbd717c8646cf9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the JUSD token it mints has no supply at the block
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
- who: r-f21a16af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''JUSD mints and redeems stop'' is wrong for mints: the preCollateralizedMinter Safe still
    mints JUSD without a signature; say ''signed JUSD mint and redeem orders stop'' (the card was edited after this
    answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AegisMinting JUSD: signed mint, redeem and income orders pass only when ECDSA recovers the config''s
    trusted signer, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that
    signer''s account takes real code, and the config owner (a 3-of-5 Safe) can set a new signer with setTrustedSigner
    first. Correction from the refuter''s objection: the pre-collateralized minter Safe can still mint without a
    signature, so the title and first sentence now say signed orders stop, not all mints. The rest held.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OrderLib.verify (OrderLib.sol:66,69) accepts only ECDSA of config trustedSigner, an EOA; setTrustedSigner works from the 3-of-5 Safe owner only; mint/redeem unpaused"
  claims: "5d0b18ab6e6e515c210397239ff7664d681ea7701fc7160792306303f268337b"
related: []
---

## What happens

This JUSD minter accepts signed mint, redeem and income orders only when ECDSA recovers its config's trusted signer. If that signer's account takes real code, new orders stop; an EIP-7702 delegation keeps working, and the config owner can replace the key. Its JUSD has no supply at the block.

## Evidence

- [OrderLib.verify](https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code) recovers the order signature with ECDSA and reverts unless it equals aegisConfig.trustedSigner().
- The [config contract](https://etherscan.io/address/0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00#code) has setTrustedSigner, which its owner, a 3-of-5 Safe, can call and anyone else cannot.

## Reviewer notes

### Mechanism

mint (AegisMintingJUSD.sol 268-303), requestRedeem (310-340) and depositIncome (463-504) call OrderLib.verify with aegisConfig.trustedSigner(). verify (OrderLib.sol 59-73) recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 66), requires userWallet == msg.sender (68) and signer == expectedSigner (69). aegisConfig is 0x90cc...db00; its trustedSigner is 0xb28c...008e, an account with no code. The config's setTrustedSigner (selector 0x56a1c701, unverified code) succeeds in an eth_call from its owner, the Safe 0x4fe7...03c8 (1.4.1, threshold 3), and reverts OwnableUnauthorizedAccount from another address. The minting contract's default admin (the same Safe) can also point it at another config (setAegisConfigAddress, line 557). Mint and redeem are not paused at the block. This contract is the minter of JUSD 0x2332...6cf9, whose total supply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verify has none (OrderLib.sol 59-73), only ECDSA recovery.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: the user's own account: users act as msg.sender (OrderLib.sol 68) and are not recovered, so users whose accounts take real code keep minting and redeeming.
- Ruled out: path closed: mintPaused and redeemPaused are false at the block, and the contract is the JUSD token's minter.
- Ruled out: pending redeems: approve, reject and withdraw need no signature, and totalRedeemLockedJUSD is 0 at the block.
- Ruled out: an unused implementation: the address is not a proxy target; it holds its own state and is the minter of its JUSD token. The other AegisMintingJUSD 0xbb0f...b520 mints a different JUSD (0xc861...4900) and has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
