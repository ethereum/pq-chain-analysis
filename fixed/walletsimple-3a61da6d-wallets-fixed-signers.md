---
id: walletsimple-3a61da6d-wallets-fixed-signers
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
  address: "0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 322666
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
  source: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  file: WalletSimple.sol
  lines: [59, 65]
  has: "signers = allowedSigners;"
  says: "the signers are set once, in the constructor"
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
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
  source: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  file: WalletSimple.sol
  line: 265
  has: "return ecrecover(operationHash, v, r, s);"
  says: "the second signer is recovered with ecrecover"
  for:
  - evidence-1
  - justification
  - what
- id: other-signer
  source: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  file: WalletSimple.sol
  line: 220
  has: "if (!isSigner(otherSigner)) {"
  says: "the recovered address must be a signer"
  for:
  - evidence-1
  - what
- id: notself
  source: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  file: WalletSimple.sol
  line: 224
  has: "if (otherSigner == msg.sender) {"
  says: "the recovered signer must differ from the caller"
  for:
  - evidence-1
  - justification
- id: signer-1
  call: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  fn: signers(uint256)(address)
  args: [0]
  is: '0xe531ecc8819e162086e6dd719a7a1595d0e26787'
  says: "signer 1 of three"
  for:
  - action
  - what
- id: signer-2
  call: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  fn: signers(uint256)(address)
  args: [1]
  is: '0x9b5236e1eea1791596bdcb0d3e396cec5c6aff38'
  says: "signer 2 of three"
  for:
  - action
  - what
- id: signer-3
  call: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  fn: signers(uint256)(address)
  args: [2]
  is: '0x4bc6186ac7c0e1029a9e5aeb3ab10d03e11b7f4a'
  says: "signer 3 of three"
  for:
  - action
  - what
- id: no-signer-4
  call: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  fn: signers(uint256)(address)
  args: [3]
  reverts: true
  says: "there is no fourth signer"
  for:
  - what
- id: s1-code
  code: '0xe531ecc8819e162086e6dd719a7a1595d0e26787'
  is: empty
  says: "signer 1 has no code"
  for:
  - what
- id: s2-code
  code: '0x9b5236e1eea1791596bdcb0d3e396cec5c6aff38'
  is: empty
  says: "signer 2 has no code"
  for:
  - what
- id: s3-code
  code: '0x4bc6186ac7c0e1029a9e5aeb3ab10d03e11b7f4a'
  is: empty
  says: "signer 3 has no code"
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
  is: '37800090290000000000'
  says: 'the wallet holds 37.80 ETH'
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb'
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
  note: "tools/verify_card.py, another model, from --prepare: 0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb runs WalletSimple with its three signers fixed in the constructor (signers(0..2) return them, there is no fourth, none has code and no function changes them) and holds 37.80 ETH; a payout needs a signer as caller and a second signer's ecrecover signature, so it locks only once all three signers take real code. PQ-17 and INFORMATIONAL fit a migration notice, and the card for this address under PQ-12 is a different issue."
  claims: "b42479497d92d1265de2d1f20b37d6e3ee64febb97f8587b20b192d9afdc3338"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This 2-of-3 wallet pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb#code) requires msg.sender to be a signer, recovers a second, different signer with ecrecover, and has no ERC-1271 path.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 121-176) carry onlySigner (lines 85-88), a plain check that msg.sender is in the signer array, with no signature. verifyMultiSig (lines 196-229) recovers a second signer through recoverAddressFromSignature (ecrecover at line 265), requires it to be a signer (line 220) and to differ from msg.sender (line 224). The three signers are set once, in the constructor (lines 59-65); no function changes them. Under EIP-8151 a signer whose account takes real code can no longer be recovered, but can still call as msg.sender with an unmigrated signer's signature; once all three have real code no pair can approve and the funds lock.

### Checks

- eth_getCode at block 26,606,609: 3,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,606,609: no answer
- Sourcify/Blockscout/Routescan for 0x3a61da6d37493e2f248a6832f49b52af0a6f4fbb: verified, name WalletSimple
- value at block 26,606,609: 37.80 ETH + 17 priced tokens = $322,666
- Ruled out: a signer replacement: signers are assigned only in the constructor.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code.
- Ruled out: a payout without a recovered signature: sendMultiSig and sendMultiSigToken both run verifyMultiSig.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26606609.
- 2026-12-14: found by a gap check of BitGo-style wallets that carry a quantum-exposure card and no EIP-8151 card; two readings of the verified source (one model family) agreed.
- 2026-12-15: reviewed and confirmed by a second reader of another model family, from the prepared evidence; every check re-run at the block.
