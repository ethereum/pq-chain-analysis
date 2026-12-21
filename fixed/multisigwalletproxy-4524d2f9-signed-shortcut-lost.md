---
id: multisigwalletproxy-4524d2f9-signed-shortcut-lost
format: 2
title: Wallet owners keep on-chain approval if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed path is lost; an owner still confirms by calling the wallet itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c#code
  copies: 32
  family: ac6dda8cbb1f6e19498534e48949fcd8
value:
  usd: 296160
  basis: held
activity: {}
impact: liveness
action: Have an owner whose account will take real code confirm with confirmTransaction, or replace that owner first.
evidence_level: source
checks:
- id: recover
  source: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  file: MultiSigWalletImplementation.sol
  line: 485
  has: address currentOwner = ecrecover(digest, v, r, s);
  says: batchSignature recovers each signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  file: MultiSigWalletImplementation.sol
  line: 488
  has: isOwner[currentOwner] && signer == currentOwner
  says: the recovered address must be a listed owner
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  file: MultiSigWalletImplementation.sol
  line: 160
  has: onlyWallet
  says: addOwner changes the owner list and only the wallet may call it
  for:
  - action
- id: replace
  source: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  file: MultiSigWalletImplementation.sol
  line: 187
  has: function replaceOwner
  says: replaceOwner swaps one owner for another
  for:
  - action
- id: no-1271
  bytecode: '0x2cf26caf5f1b457de18c19a08c6597943aa246b2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2cf26caf5f1b457de18c19a08c6597943aa246b2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: required
  call: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  fn: required()(uint256)
  is: '3'
  says: three owner signatures are required
  for:
  - evidence-3
  - justification
  - what
- id: direct
  source: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  file: MultiSigWalletImplementation.sol
  line: 231
  has: ownerExists(msg.sender)
  says: confirmTransaction accepts the calling owner without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c'
  fn: getOwners()(address[])
  is:
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  - '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  - '0x6b46a856522310fa24b3d06286593d042b36eb61'
  - '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  - '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  - '0xa63f89df6154429a60f59069659ba881036fd5b5'
  - '0xcbf74d4a780397cca5619773f415297aebcda411'
  - '0xfd585015998120b517dabb2388900e059f44b876'
  says: the wallet lists these owners
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchSignature ecrecover (line 485) must be a listed owner (488); confirmTransaction (231) is the direct path to the same required=3; no ERC-1271 or delay."
  claims: "273d348b34eb5690e01193d5ab5ddeb2abb5d86159dd1d65fe198f31e217d3ae"
related: []
---

## What happens

This multisig wallet needs 3 owner confirmations. batchSignature accepts ECDSA signatures of owners; an owner whose account takes real code loses that path, an EIP-7702 delegation keeps it. Owners can still confirm by calling confirmTransaction themselves.

## Evidence

- [batchSignature](https://etherscan.io/address/0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c#code) recovers each signer with ECDSA and never asks the account.
- [confirmTransaction](https://etherscan.io/address/0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c#code) lets any listed owner confirm by calling the wallet.
- [Its owner list](https://etherscan.io/address/0x4524d2f91f71ee172fcc1fb534b84ad4b2a63f7c#code) is read on chain; three confirmations are required.

## Reviewer notes

### Mechanism

batchSignature (MultiSigWalletImplementation.sol, line 464) recovers each signer on line 485 and requires on line 488 that it is a listed owner. Under EIP-8151 an owner whose account has real code recovers to nothing, so its signature is refused. confirmTransaction (line 227) is gated by ownerExists(msg.sender) on line 231, so the same owner approves by a direct call and reaches the same required count. addOwner and replaceOwner are onlyWallet. The wallet is a proxy (slot 0) to implementation 0x2cf2...46b2.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the implementation.
- Ruled out: whether the wallet is in use now: not established, so the card does not say how active it is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
