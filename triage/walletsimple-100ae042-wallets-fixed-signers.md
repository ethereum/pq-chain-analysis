---
id: walletsimple-100ae042-wallets-fixed-signers
format: 2
title: "BitGo-style wallet clone locks its funds if all three signers move to real code"
status: candidate
severity: INFORMATIONAL
justification: "A migrated signer still approves by calling directly; funds lock only once all three signers have real code."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-11
block: 26606609
contract:
  address: "0x100ae042ef0ea159ecc3513e9a378ff21f3829ba"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x100ae042ef0ea159ecc3513e9a378ff21f3829ba#code
  proxy_of: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 35334722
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
  code: '0x100ae042ef0ea159ecc3513e9a378ff21f3829ba'
  is: contract
  bytes: 45
  says: "the address is a 45-byte clone that runs the wallet code at 0xe8e847cf"
  for:
  - evidence-2
  - what
- id: onlysigner
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 310
  has: "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"
  says: "the transfer functions require the caller to be a signer, with no signature of its own"
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 599
  has: "return ecrecover(operationHash, v, r, s);"
  says: "the second signer is recovered with ecrecover"
  for:
  - evidence-1
  - justification
  - what
- id: other-signer
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 545
  has: "require(isSigner(otherSigner), 'Invalid signer');"
  says: "the recovered address must be a signer"
  for:
  - evidence-1
  - what
- id: notself
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 547
  has: "require(otherSigner != msg.sender, 'Signers cannot be equal');"
  says: "the recovered signer must differ from the caller"
  for:
  - evidence-1
  - justification
- id: three
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  lines: [251, 259]
  has: "require(allowedSigners.length == 3, 'Invalid number of signers');"
  says: "init takes exactly three signers"
  for:
  - action
  - justification
  - what
- id: initialized
  call: '0x100ae042ef0ea159ecc3513e9a378ff21f3829ba'
  fn: initialized()(bool)
  is: true
  says: "this wallet was initialized"
  for:
  - what
- id: init-closed
  call: '0x100ae042ef0ea159ecc3513e9a378ff21f3829ba'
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
- id: no-1271
  bytecode: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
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
reviews: []
related: []
---

## What happens

This BitGo-style wallet clone pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [The wallet code](https://etherscan.io/address/0xe8e847cf573fc8ed75621660a36affd18c543d7e#code) requires the caller to be a signer, recovers a second, different signer with ecrecover, and has no ERC-1271 path.
- [This wallet](https://etherscan.io/address/0x100ae042ef0ea159ecc3513e9a378ff21f3829ba#code) runs that code and refuses a second init, so its three signers cannot change.

## Reviewer notes

### Mechanism

EIP-1167 clone of the verified WalletSimple at 0xe8e847cf573fc8ed75621660a36affd18c543d7e. sendMultiSig, sendMultiSigBatch and sendMultiSigToken (lines 353-505) carry onlySigner (line 310), a plain mapping lookup of msg.sender with no signature. verifyMultiSig recovers a second signer through recoverAddressFromSignature (lines 566-600, ecrecover at line 599), requires it to be a signer (line 545) and to differ from msg.sender (line 547). init (lines 251-259) stores exactly three signers once (line 256); onlyUninitialized refuses it afterwards, and no other function writes the signer mapping. Under EIP-8151 a signer whose account takes real code can no longer be recovered, but can still call as msg.sender with an unmigrated signer's signature; once all three have real code no pair can approve and the funds lock.

### Checks

- eth_getCode at block 26,606,609: 45 bytes
- EIP-1167 clone of 0xe8e847cf573fc8ed75621660a36affd18c543d7e (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,606,609: no answer
- Sourcify/Blockscout/Routescan for 0x100ae042ef0ea159ecc3513e9a378ff21f3829ba: verified, name WalletSimple
- Sourcify/Blockscout/Routescan for 0xe8e847cf573fc8ed75621660a36affd18c543d7e: verified, name WalletSimple
- value at block 26,606,609: 12,063.20 ETH + 13 priced tokens = $35,334,722
- Ruled out: a signer replacement: init is the only writer of the signer mapping and reverts 'Contract already initialized'.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the wallet code.
- Ruled out: a payout without a recovered signature: batchTransfer is internal; every transfer function runs verifyMultiSig.
- Not established: which three signers init stored; the mapping cannot be enumerated, so whether any signer already has code is not read.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26606609.
- 2026-12-14: found by a gap check of BitGo-style wallets that carry a quantum-exposure card and no EIP-8151 card; two readings of the verified source (one model family) agreed.
