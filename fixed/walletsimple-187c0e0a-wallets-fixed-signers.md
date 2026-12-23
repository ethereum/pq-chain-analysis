---
id: walletsimple-187c0e0a-wallets-fixed-signers
format: 2
title: "BitGo-style wallet locks its funds if all three signers move to real code"
status: confirmed
severity: INFORMATIONAL
justification: "A migrated signer still approves by calling directly; funds lock only once all three signers have real code."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-11
block: 26606609
contract:
  address: "0x187c0e0aa33282096b39a33457939f1dc3ea8e0f"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x187c0e0aa33282096b39a33457939f1dc3ea8e0f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18620615
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code."
evidence_level: source
checks:
- id: fixed-signers
  source: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  file: WalletSimple.sol
  lines: [59, 65]
  has: "signers = allowedSigners;"
  says: "the signers are set once, in the constructor"
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  file: WalletSimple.sol
  lines: [85, 88]
  has: "if (!isSigner(msg.sender)) {"
  says: "the transfer functions require the caller to be a signer, with no signature of its own"
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  file: WalletSimple.sol
  line: 265
  has: "return ecrecover(operationHash, v, r, s);"
  says: "the second signer is recovered with ecrecover"
  for:
  - evidence-1
  - justification
  - what
- id: other-signer
  source: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  file: WalletSimple.sol
  line: 220
  has: "if (!isSigner(otherSigner)) {"
  says: "the recovered address must be a signer"
  for:
  - evidence-1
  - what
- id: notself
  source: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  file: WalletSimple.sol
  line: 224
  has: "if (otherSigner == msg.sender) {"
  says: "the recovered signer must differ from the caller"
  for:
  - evidence-1
  - justification
- id: signer-1
  call: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  fn: signers(uint256)(address)
  args: [0]
  is: '0xe5c425d43fc17f5f63b7e73f2f92857053ee6590'
  says: "signer 1 of three"
  for:
  - action
  - what
- id: signer-2
  call: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  fn: signers(uint256)(address)
  args: [1]
  is: '0xb8b86e0c542bd1231cd054082b73918a9b4437b9'
  says: "signer 2 of three"
  for:
  - action
  - what
- id: signer-3
  call: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  fn: signers(uint256)(address)
  args: [2]
  is: '0xd2c82f2e5fa236e114a81173e375a73664610998'
  says: "signer 3 of three"
  for:
  - action
  - what
- id: no-signer-4
  call: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  fn: signers(uint256)(address)
  args: [3]
  reverts: true
  says: "there is no fourth signer"
  for:
  - what
- id: s1-code
  code: '0xe5c425d43fc17f5f63b7e73f2f92857053ee6590'
  is: empty
  says: "signer 1 has no code"
  for:
  - what
- id: s2-code
  code: '0xb8b86e0c542bd1231cd054082b73918a9b4437b9'
  is: empty
  says: "signer 2 has no code"
  for:
  - what
- id: s3-code
  code: '0xd2c82f2e5fa236e114a81173e375a73664610998'
  is: empty
  says: "signer 3 has no code"
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  is: '1335942529170973431875'
  says: 'the wallet holds 1,335.94 ETH'
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  has: 1626ba7e
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - evidence-1
  - notes
sources:
- who: "CPerezz"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a276df-d452-771e-bde1-4696fb9d7fed, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x187c0e0aa33282096b39a33457939f1dc3ea8e0f runs WalletSimple with its three signers fixed in the constructor (signers(0..2) return them, there is no fourth, none has code and no function changes them) and holds 1,335.94 ETH; a payout needs a signer as caller and a second signer's ecrecover signature, so it locks only once all three signers take real code. PQ-17 and INFORMATIONAL fit a migration notice, and the card for this address under PQ-12 is a different issue."
  claims: "172b9a577a9d93181447b95ad2a13f6fb51bd8a32d64536cfc7e2d821969c667"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: One listed signer calls sendMultiSig or sendMultiSigToken. The other signer's wallet can vouch for its signature before that call in the same transaction."
related: []
---

## What happens

This 2-of-3 wallet pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x187c0e0aa33282096b39a33457939f1dc3ea8e0f#code) requires msg.sender to be a signer, recovers a second, different signer with ecrecover, and has no ERC-1271 path.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 121-176) carry onlySigner (lines 85-88), a plain check that msg.sender is in the signer array, with no signature. verifyMultiSig (lines 196-229) recovers a second signer through recoverAddressFromSignature (ecrecover at line 265), requires it to be a signer (line 220) and to differ from msg.sender (line 224). The three signers are set once, in the constructor (lines 59-65); no function changes them. Under EIP-8151 a signer whose account takes real code can no longer be recovered, but can still call as msg.sender with an unmigrated signer's signature; once all three have real code no pair can approve and the funds lock.

### Checks

- eth_getCode at block 26,606,609: 3,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,606,609: no answer
- Sourcify/Blockscout/Routescan for 0x187c0e0aa33282096b39a33457939f1dc3ea8e0f: verified, name WalletSimple
- value at block 26,606,609: 1,335.94 ETH + 7 priced tokens = $18,620,615
- Ruled out: a signer replacement: signers are assigned only in the constructor.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code.
- Ruled out: a payout without a recovered signature: sendMultiSig and sendMultiSigToken both run verifyMultiSig.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26606609.
- 2026-12-14: found by a gap check of BitGo-style wallets that carry a quantum-exposure card and no EIP-8151 card; two readings of the verified source (one model family) agreed.
- 2026-12-15: reviewed and confirmed by a second reader of another model family, from the prepared evidence; every check re-run at the block.
