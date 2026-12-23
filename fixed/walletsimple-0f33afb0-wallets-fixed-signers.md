---
id: walletsimple-0f33afb0-wallets-fixed-signers
format: 2
title: "BitGo-style wallet clone locks its funds if all three signers move to real code"
status: confirmed
severity: INFORMATIONAL
justification: "A migrated signer still approves by calling directly; funds lock only once all three signers have real code."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-11
block: 26606609
contract:
  address: "0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c#code
  proxy_of: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code."
evidence_level: source
checks:
- id: clone
  code: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  is: contract
  bytes: 45
  says: "the address is a 45-byte clone that runs the wallet code at 0xe5dcdc13"
  for:
  - evidence-2
  - what
- id: onlysigner
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 137
  has: "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"
  says: "the transfer functions require the caller to be a signer, with no signature of its own"
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: "return ecrecover(operationHash, v, r, s);"
  says: "the second signer is recovered with ecrecover"
  for:
  - evidence-1
  - justification
  - what
- id: other-signer
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 449
  has: "require(isSigner(otherSigner), 'Invalid signer');"
  says: "the recovered address must be a signer"
  for:
  - evidence-1
  - what
- id: notself
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 451
  has: "require(otherSigner != msg.sender, 'Signers cannot be equal');"
  says: "the recovered signer must differ from the caller"
  for:
  - evidence-1
  - justification
- id: three
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  lines: [77, 85]
  has: "require(allowedSigners.length == 3, 'Invalid number of signers');"
  says: "init takes exactly three signers"
  for:
  - action
  - justification
  - what
- id: initialized
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  fn: initialized()(bool)
  is: true
  says: "this wallet was initialized"
  for:
  - what
- id: init-closed
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  fn: init(address[])
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Contract already initialized
  says: "init cannot run again, so the three signers cannot change"
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-1
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  fn: isSigner(address)(bool)
  args:
  - '0xd8fab08c76ae8ea45b37ddb8cedc7c5f91d0cf56'
  is: true
  says: signer 1 of the three that init stored
  for:
  - action
  - what
- id: s1-code
  code: '0xd8fab08c76ae8ea45b37ddb8cedc7c5f91d0cf56'
  is: empty
  says: signer 1 has no code at the block
  for:
  - what
- id: signer-2
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  fn: isSigner(address)(bool)
  args:
  - '0xb7ef75ecf8348cf9c7b52bd434f96e9bee5497e9'
  is: true
  says: signer 2 of the three that init stored
  for:
  - action
  - what
- id: s2-code
  code: '0xb7ef75ecf8348cf9c7b52bd434f96e9bee5497e9'
  is: empty
  says: signer 2 has no code at the block
  for:
  - what
- id: signer-3
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  fn: isSigner(address)(bool)
  args:
  - '0x833b62b180a2e74c325d5fc02ef917ddc807d67b'
  is: true
  says: signer 3 of the three that init stored
  for:
  - action
  - what
- id: s3-code
  code: '0x833b62b180a2e74c325d5fc02ef917ddc807d67b'
  is: empty
  says: signer 3 has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  is: '10533754738329746'
  says: 'the wallet holds 0.01 ETH'
  for:
  - what
  - whose
- id: creation
  tx: '0xf7438529e3a7574e1780c3de7d25314af8da2b1f83630cafeeca979f4f4a96ca'
  to: '0xa7198f48c58e91f01317e70cd24c5cce475c1555'
  ok: true
  says: the creation transaction called the factory that made this clone
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  has: 1626ba7e
  absent: true
  says: "the wallet code holds no ERC-1271 isValidSignature selector"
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
  note: "tools/verify_card.py, another model, from --prepare: 0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c is a 45-byte clone of WalletSimple 0xe5dcdc13b628c2df813db1080367e929c1507ca0 and holds 0.01 ETH; only a signer can call its transfers and a second signer must be recovered with ecrecover, init stored exactly three signers (isSigner true for each, none with code) and cannot run again, so it locks only once all three signers take real code. PQ-17 and INFORMATIONAL fit a migration notice, and the card for this address under PQ-12 is a different issue."
  claims: "0008b930b1aa4dd9019666d769e87505154a9522008f837ce48629618b4f91db"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This BitGo-style wallet clone pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [The wallet code](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) requires the caller to be a signer, recovers a second, different signer with ecrecover, and has no ERC-1271 path.
- [This wallet](https://etherscan.io/address/0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c#code) runs that code and refuses a second init, so its three signers cannot change.
- [The creation transaction](https://etherscan.io/tx/0xf7438529e3a7574e1780c3de7d25314af8da2b1f83630cafeeca979f4f4a96ca) passed the three signers to the factory's createWallet, which calls init with them.

## Reviewer notes

### Mechanism

EIP-1167 clone of the verified WalletSimple at 0xe5dcdc13b628c2df813db1080367e929c1507ca0. sendMultiSig, sendMultiSigBatch and sendMultiSigToken (lines 181-330) carry onlySigner (line 137), a plain mapping lookup of msg.sender with no signature. verifyMultiSig recovers a second signer through recoverAddressFromSignature (lines 513-547, ecrecover at line 546), requires it to be a signer (line 449) and to differ from msg.sender (line 451). init (lines 77-85) stores exactly three signers once (line 82); onlyUninitialized refuses it afterwards, and no other function writes the signer mapping. Under EIP-8151 a signer whose account takes real code can no longer be recovered, but can still call as msg.sender with an unmigrated signer's signature; once all three have real code no pair can approve and the funds lock.

### Checks

- eth_getCode at block 26,606,609: 45 bytes
- EIP-1167 clone of 0xe5dcdc13b628c2df813db1080367e929c1507ca0 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,606,609: no answer
- Sourcify/Blockscout/Routescan for 0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c: verified, name WalletSimple
- Sourcify/Blockscout/Routescan for 0xe5dcdc13b628c2df813db1080367e929c1507ca0: verified, name WalletSimple
- value at block 26,606,609: 0.01 ETH + 0 priced tokens = $15
- Ruled out: a signer replacement: init is the only writer of the signer mapping and reverts 'Contract already initialized'.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the wallet code.
- Ruled out: a payout without a recovered signature: batchTransfer is internal; every transfer function runs verifyMultiSig.
- The three signers: read from the createWallet calldata of the creation transaction, which the factory passes to init; isSigner answers true for each, and none has code at the block.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26606609.
- 2026-12-14: found by a gap check of BitGo-style wallets that carry a quantum-exposure card and no EIP-8151 card; two readings of the verified source (one model family) agreed.
- 2026-12-15: reviewed and confirmed by a second reader of another model family, from the prepared evidence; every check re-run at the block.
