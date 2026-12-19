---
id: walletsimple-004c2681-wallets-fixed-signers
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
  address: "0x004c26816da9219cf3408e84edd9716df4b5739a"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x004c26816da9219cf3408e84edd9716df4b5739a#code
  proxy_of: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 718561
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
  code: '0x004c26816da9219cf3408e84edd9716df4b5739a'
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
  - whose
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
  call: '0x004c26816da9219cf3408e84edd9716df4b5739a'
  fn: initialized()(bool)
  is: true
  says: "this wallet was initialized"
  for:
  - what
- id: init-closed
  call: '0x004c26816da9219cf3408e84edd9716df4b5739a'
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
  call: '0x004c26816da9219cf3408e84edd9716df4b5739a'
  fn: isSigner(address)(bool)
  args:
  - '0x1f745e2b8215a8758208399e66a7b538e8441503'
  is: true
  says: signer 1 of the three that init stored
  for:
  - action
  - what
- id: s1-code
  code: '0x1f745e2b8215a8758208399e66a7b538e8441503'
  is: empty
  says: signer 1 has no code at the block
  for:
  - what
- id: signer-2
  call: '0x004c26816da9219cf3408e84edd9716df4b5739a'
  fn: isSigner(address)(bool)
  args:
  - '0xce05ee0b29957ab4aa6348d3a84e531a383d3c6a'
  is: true
  says: signer 2 of the three that init stored
  for:
  - action
  - what
- id: s2-code
  code: '0xce05ee0b29957ab4aa6348d3a84e531a383d3c6a'
  is: empty
  says: signer 2 has no code at the block
  for:
  - what
- id: signer-3
  call: '0x004c26816da9219cf3408e84edd9716df4b5739a'
  fn: isSigner(address)(bool)
  args:
  - '0x9f47624c77a332279c97b4e1fe169293cfc1c85e'
  is: true
  says: signer 3 of the three that init stored
  for:
  - action
  - what
- id: s3-code
  code: '0x9f47624c77a332279c97b4e1fe169293cfc1c85e'
  is: empty
  says: signer 3 has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x004c26816da9219cf3408e84edd9716df4b5739a'
  is: '492135930422150651352'
  says: 'the wallet holds 492.14 ETH'
  for:
  - what
  - whose
- id: creation
  tx: '0xd72675b0384381dbd3c6e99257d1d2d333188eebefa438fc16319fc80d486543'
  to: '0x9a0d63911620f7fc15c3c020edbe4d7267ea3e4d'
  ok: true
  says: the creation transaction called the factory that made this clone
  for:
  - evidence-3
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
reviews:
- who: "skylenet:T-01a276df-d452-771e-bde1-4696fb9d7fed, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x004c26816da9219cf3408e84edd9716df4b5739a is a 45-byte clone of WalletSimple 0xe8e847cf573fc8ed75621660a36affd18c543d7e and holds 492.14 ETH; only a signer can call its transfers and a second signer must be recovered with ecrecover, init stored exactly three signers (isSigner true for each, none with code) and cannot run again, so it locks only once all three signers take real code. PQ-17 and INFORMATIONAL fit a migration notice, and the card for this address under PQ-12 is a different issue."
  claims: "c66340871d65a55991bbb5242fbabd236aeb0ae121ddbbef482feac609a78ae8"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This BitGo-style wallet clone pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [The wallet code](https://etherscan.io/address/0xe8e847cf573fc8ed75621660a36affd18c543d7e#code) requires the caller to be a signer, recovers a second, different signer with ecrecover, and has no ERC-1271 path.
- [This wallet](https://etherscan.io/address/0x004c26816da9219cf3408e84edd9716df4b5739a#code) runs that code and refuses a second init, so its three signers cannot change.
- [The creation transaction](https://etherscan.io/tx/0xd72675b0384381dbd3c6e99257d1d2d333188eebefa438fc16319fc80d486543) passed the three signers to the factory's createWallet, which calls init with them.

## Reviewer notes

### Mechanism

EIP-1167 clone of the verified WalletSimple at 0xe8e847cf573fc8ed75621660a36affd18c543d7e. sendMultiSig, sendMultiSigBatch and sendMultiSigToken (lines 353-505) carry onlySigner (line 310), a plain mapping lookup of msg.sender with no signature. verifyMultiSig recovers a second signer through recoverAddressFromSignature (lines 566-600, ecrecover at line 599), requires it to be a signer (line 545) and to differ from msg.sender (line 547). init (lines 251-259) stores exactly three signers once (line 256); onlyUninitialized refuses it afterwards, and no other function writes the signer mapping. Under EIP-8151 a signer whose account takes real code can no longer be recovered, but can still call as msg.sender with an unmigrated signer's signature; once all three have real code no pair can approve and the funds lock.

### Checks

- eth_getCode at block 26,606,609: 45 bytes
- EIP-1167 clone of 0xe8e847cf573fc8ed75621660a36affd18c543d7e (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,606,609: no answer
- Sourcify/Blockscout/Routescan for 0x004c26816da9219cf3408e84edd9716df4b5739a: verified, name WalletSimple
- Sourcify/Blockscout/Routescan for 0xe8e847cf573fc8ed75621660a36affd18c543d7e: verified, name WalletSimple
- value at block 26,606,609: 492.14 ETH + 1 priced token = $718,561
- Ruled out: a signer replacement: init is the only writer of the signer mapping and reverts 'Contract already initialized'.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the wallet code.
- Ruled out: a payout without a recovered signature: batchTransfer is internal; every transfer function runs verifyMultiSig.
- The three signers: read from the createWallet calldata of the creation transaction, which the factory passes to init; isSigner answers true for each, and none has code at the block.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26606609.
- 2026-12-14: found by a gap check of BitGo-style wallets that carry a quantum-exposure card and no EIP-8151 card; two readings of the verified source (one model family) agreed.
- 2026-12-15: reviewed and confirmed by a second reader of another model family, from the prepared evidence; every check re-run at the block.
