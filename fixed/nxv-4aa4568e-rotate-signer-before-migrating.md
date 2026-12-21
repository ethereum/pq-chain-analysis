---
id: nxv-4aa4568e-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; the other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 141859
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 122
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  for:
  - what
- id: ecdsa
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: no-approvehash
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: no-module
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the singleton has no module execution path
  for:
  - notes
- id: threshold
  call: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  fn: getOwners()(address[])
  is:
  - '0x0cc25e4c3fe7a93bf37ccbc1e2fa16747b955b0f'
  - '0x191b729102fff63de28993dae60e7a3a0e7be53d'
  - '0x1ee915422bd6db72cc768e30e74ec9282d2243c4'
  - '0x9336fc4886c6f4ef8ddff31f4acd623a478d046a'
  - '0xc58a2668da3c99db917b793f9cc08a3241f6f49d'
  - '0xdb70dcf7ad9b823e789fd6625da4b85e7375db69'
  says: the wallet has six owners
  for:
  - justification
  - what
- id: swap
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  lines:
  - 106
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place
  for:
  - action
- id: selfauth
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0cc25e4c3fe7a93bf37ccbc1e2fa16747b955b0f'
  - '0x000000000000000000000000000000000000dead'
  from: '0x0cc25e4c3fe7a93bf37ccbc1e2fa16747b955b0f'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4'
  is: '8822155000000000000'
  says: the wallet holds 8.8 ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: o1
  code: '0x0cc25e4c3fe7a93bf37ccbc1e2fa16747b955b0f'
  is: empty
  says: owner 0x0cc2...5b0f has no code
  for:
  - notes
- id: o2
  code: '0x191b729102fff63de28993dae60e7a3a0e7be53d'
  is: empty
  says: owner 0x191b...e53d has no code
  for:
  - notes
- id: o3
  code: '0x1ee915422bd6db72cc768e30e74ec9282d2243c4'
  is: empty
  says: owner 0x1ee9...43c4 has no code
  for:
  - notes
- id: o4
  code: '0x9336fc4886c6f4ef8ddff31f4acd623a478d046a'
  is: empty
  says: owner 0x9336...046a has no code
  for:
  - notes
- id: o5
  code: '0xc58a2668da3c99db917b793f9cc08a3241f6f49d'
  is: empty
  says: owner 0xc58a...f49d has no code
  for:
  - notes
- id: o6
  code: '0xdb70dcf7ad9b823e789fd6625da4b85e7375db69'
  is: empty
  says: owner 0xdb70...db69 has no code
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures recovers only ECDSA owners (NXV.sol:169,171); no 1271/approveHash/module/timed exit; swapOwner is self-call only, so owners rotate by a 2-of-6 signed tx."
  claims: "e53ec48c4b99033bfca4bebe7f70b07f0f0f55a49e8b206f8938fb5f10c23d81"
related: []
---

## What happens

This wallet, holding 8.8 ETH, runs a transaction when two of its six owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99...14da (VERSION 1.0.0). execTransaction calls checkSignatures (NXV.sol 122), which runs checkNSignatures (157-174) with the threshold (2): each 65-byte entry goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). There is no contract-signature branch, approved-hash branch or module path. Under EIP-8151 an owner whose account has real code recovers to nothing and fails line 171. swapOwner is authorized (self-call only), so it needs a wallet transaction two owners sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or a sender-is-owner branch) that would make this a lost shortcut: checkNSignatures has only the ecrecover branch; approveHash is absent.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all six owners have no code at the block.
- Ruled out: whose the 8.8 ETH is: nothing read shows it; left empty.
- Ruled out: the owners' quantum exposure is a separate wallet-owner-keys issue, not judged here.
- Ruled out: this singleton (0x3f99...) is not the parent card's (0x1ddd...); the source lines match, threshold and owners are this wallet's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
