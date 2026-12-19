---
id: hotwallet-89716295-wallets-fixed-signers
format: 2
title: Hot wallet multisig stops if its fixed signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; any main signer can still flush funds to the trusted wallet
  unsigned.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8971629514599a0186f318b79426f9ec00977cd1'
  name: Hotwallet
  code: verified
  code_url: https://etherscan.io/address/0x8971629514599a0186f318b79426f9ec00977cd1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 300
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep at least one main signer on a plain or EIP-7702 account; the three main signers cannot be replaced.
evidence_level: source
checks:
- id: recover
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 334
  has: address recoveredAddress = operationHash.toEthSignedMessageHash().recover(signature);
  says: the co-signer's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: mapping
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 335
  has: require(isSignerMapping[recoveredAddress]
  says: the recovered address must be a main signer
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 336
  has: require(recoveredAddress != msg.sender
  says: the co-signer must differ from the sender
  for:
  - action
  - evidence-1
  - what
- id: onlymain
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 83
  has: require(isSigner(msg.sender)
  says: the sender must be a main signer, a storage lookup with no recovery
  for:
  - what
- id: setonce
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 122
  has: isSignerMapping[signer] = true;
  says: the constructor stores the main signers
  for:
  - action
  - evidence-2
- id: three
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  line: 52
  has: uint256 public constant ALLOWED_SIGNERS_COUNT = 3;
  says: there are exactly three main signers
  for:
  - action
  - evidence-2
  - what
- id: flusheth
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  lines:
  - 193
  - 195
  has: Address.sendValue(payable(trustedWallet), amount);
  says: one main signer sends ETH to the trusted wallet without a signature
  for:
  - evidence-3
  - justification
- id: flushtok
  source: '0x8971629514599a0186f318b79426f9ec00977cd1'
  file: contracts/Hotwallet.sol
  lines:
  - 204
  - 207
  has: token.safeTransfer(trustedWallet, amount);
  says: one main signer sends tokens to the trusted wallet without a signature
  for:
  - evidence-3
  - justification
- id: trusted
  call: '0x8971629514599a0186f318b79426f9ec00977cd1'
  fn: trustedWallet()(address)
  is: '0x5a16Cd015bb928cEE6dC2304cA3a78b195fe22f2'
  says: the trusted wallet is set
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8971629514599a0186f318b79426f9ec00977cd1'
  is: '300110957'
  says: the wallet holds 300.11 USDC
  for:
  - what
- id: safemode
  call: '0x8971629514599a0186f318b79426f9ec00977cd1'
  fn: safeMode()(bool)
  is: 'false'
  says: safe mode is off
  for:
  - notes
- id: s1
  call: '0x8971629514599a0186f318b79426f9ec00977cd1'
  fn: isSigner(address)(bool)
  args:
  - '0x672BbA4d84442e4C013753c774EB3ecd0063B0CB'
  is: 'true'
  says: 0x672bba4d is a main signer
  for:
  - notes
- id: s2
  call: '0x8971629514599a0186f318b79426f9ec00977cd1'
  fn: isSigner(address)(bool)
  args:
  - '0xa6267cb75221830780b65b26a8dd1aa3a80a341d'
  is: 'true'
  says: 0xa6267cb7 is a main signer
  for:
  - notes
- id: c1
  code: '0x672bba4d84442e4c013753c774eb3ecd0063b0cb'
  is: empty
  says: main signer 0x672bba4d is a plain account
  for:
  - notes
- id: c2
  code: '0xa6267cb75221830780b65b26a8dd1aa3a80a341d'
  is: empty
  says: main signer 0xa6267cb7 is a plain account
  for:
  - notes
- id: tx
  tx: '0x42070865164515e4a7eaecb469676f939205e287a7fb330b5c6027be8024c7a0'
  to: '0x8971629514599a0186f318b79426f9ec00977cd1'
  ok: true
  says: a co-signed token transfer succeeded in 2025
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89716295, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Hotwallet, a 2-of-3 multisig whose three main signers only the constructor writes; a co-signature
    is ECDSA only, and any main signer can still flush funds to the fixed trusted wallet unsigned: moved to wallets-fixed-signers,
    INFORMATIONAL under PQ-17 (was LOW), impact liveness. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMultiSig (Hotwallet.sol:334-336) recovers one ECDSA co-signer from the three constructor-fixed main signers (52,122), no ERC-1271; flushes (193-207) pay only the trusted wallet"
  claims: "64ed9419201c302d9202c8421780494ec0775fdd37bc8c9461306fec633fb751"
related: []
---

## What happens

This hot wallet pays out when one of its three fixed main signers sends the transfer with an ECDSA signature of another; it holds about 300 USDC. A main signer whose account takes real code can still send but no longer sign; an EIP-7702 delegation still signs.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0x8971629514599a0186f318b79426f9ec00977cd1#code) recovers one ECDSA signature that must be a main signer other than the sender, with no ERC-1271 path.
- [The constructor](https://etherscan.io/address/0x8971629514599a0186f318b79426f9ec00977cd1#code) sets exactly three main signers; no other function writes them.
- [flushNativeToTrusted and flushTokenToTrusted](https://etherscan.io/address/0x8971629514599a0186f318b79426f9ec00977cd1#code) let one main signer send funds to the fixed trusted wallet with no signature.

## Reviewer notes

### Mechanism

sendMultiSig, sendMultiSigToken, sendTokensFromUserWallet, addSubWalletSigner and removeSubWalletSigner are onlyMainSigner (line 83: isSigner(msg.sender), a storage lookup) and call verifyMultiSig (lines 322-338), which recovers one signature with OpenZeppelin ECDSA (line 334), requires the recovered address to be a main signer (335) and to differ from the sender (336). The main signer mapping is written only in the constructor (lines 109-123, exactly three); no function changes it, and the contract is not upgradeable. Under EIP-8151 a main signer with real code can still be the sender but cannot be the co-signer. The multisig paths keep working while at least one main signer stays recoverable (it signs, a signer with code sends); if all three take real code they stop, and so does changing the sub-wallet signers. flushNativeToTrusted and flushTokenToTrusted (lines 193-209) need only a main signer as sender and pay the immutable trusted wallet, so funds do not lock. At the block safeMode is false; two main signers, 0x672bba4d (sender of the 2025 transfer 0x42070865, 35 transactions) and 0xa6267cb7 (the address recovered in it), are plain accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer replacement: only the constructor writes isSignerMapping (line 122); the row's old root issue (a rotatable signer) does not fit, so this card uses the fixed-signer wallet issue.
- Ruled out: an ERC-1271 path for a signer with code: verifyMultiSig has none (lines 322-338).
- Ruled out: locked funds: the trusted-wallet flushes need no signature (lines 193-209).
- Ruled out: a failure with nobody migrating: Address.sendValue and the ECDSA library forward all gas; the dossier lists no replay.
- Ruled out: the third main signer: the mapping cannot be listed and the constructor emits no signer event; it does not change the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
