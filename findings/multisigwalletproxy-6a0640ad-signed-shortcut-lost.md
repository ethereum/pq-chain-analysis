---
id: multisigwalletproxy-6a0640ad-signed-shortcut-lost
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
  address: '0x6a0640add758e526321f6b5226e5298d1e2ff40d'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0x6a0640add758e526321f6b5226e5298d1e2ff40d#code
  copies: 32
  family: ac6dda8cbb1f6e19498534e48949fcd8
value:
  usd: 25
  basis: held
activity: {}
impact: liveness
action: Have an owner whose account will take real code confirm by calling confirmTransaction, not by signing batchSignature.
evidence_level: source
checks:
- id: recover
  source: '0x6a0640add758e526321f6b5226e5298d1e2ff40d'
  file: MultiSigWalletImplementation.sol
  line: 485
  has: address currentOwner = ecrecover(digest, v, r, s);
  says: batchSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6a0640add758e526321f6b5226e5298d1e2ff40d'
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
  call: '0x6a0640add758e526321f6b5226e5298d1e2ff40d'
  fn: getOwners()(address[])
  is:
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  - '0x6b46a856522310fa24b3d06286593d042b36eb61'
  - '0x712f004a405d93fe25b54bb84275f87951d6cece'
  - '0xfd585015998120b517dabb2388900e059f44b876'
  - '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  - '0xa63f89df6154429a60f59069659ba881036fd5b5'
  - '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  - '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  says: the wallet has eight owners
  for:
  - justification
  - what
- id: required
  call: '0x6a0640add758e526321f6b5226e5298d1e2ff40d'
  fn: required()(uint256)
  is: '3'
  says: three confirmations are required
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchSignature ecrecover (line 485) and direct confirmTransaction (ownerExists(msg.sender), line 231) settled; no ERC-1271 path in source; fits PQ-19."
  claims: "fcf3afb7f3bf9af35c953e471ec78f5b831d2f825d8ce95cb012e670984710f5"
related: []
---

## What happens

This wallet runs a multisig with 8 owners and 3 required. batchSignature accepts ECDSA signatures of owners; an owner whose account takes real code loses that path, an EIP-7702 delegation keeps it. Owners can still confirm by calling confirmTransaction themselves.

## Evidence

- [batchSignature](https://etherscan.io/address/0x6a0640add758e526321f6b5226e5298d1e2ff40d#code) recovers each signer with ECDSA and never asks the account.
- [confirmTransaction](https://etherscan.io/address/0x6a0640add758e526321f6b5226e5298d1e2ff40d#code) lets any owner confirm by calling the wallet.

## Reviewer notes

### Mechanism

batchSignature (MultiSigWalletImplementation.sol, line 464) recovers each signer on line 485 and tests it against isOwner on line 488. Under EIP-8151 an owner whose account has real code recovers to nothing, so its signature is refused. confirmTransaction (line 227) accepts msg.sender if it is an owner, so the same owner can approve by a direct call and reach the same required count. The wallet is a proxy to implementation 0x2cf2...46b2 (storage slot 0), same code hash as the parent card's contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: batchSignature has none (lines 464-508).
- Ruled out: state: this address's own balance, activity and signer code were not read beyond the owner list and requirement; no claim about use is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
