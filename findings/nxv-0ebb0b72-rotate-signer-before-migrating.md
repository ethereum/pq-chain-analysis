---
id: nxv-0ebb0b72-rotate-signer-before-migrating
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
  address: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 61353
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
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
- id: checkn
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  lines:
  - 157
  - 174
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the signature check, a loop of threshold-many entries
  for:
  - evidence-1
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
- id: no-1271-legacy
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-module
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the singleton has no module execution path
  for:
  - notes
- id: threshold
  call: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  fn: getOwners()(address[])
  is:
  - '0x21df67f7cddaed884beab11ba17535d92add583f'
  - '0x474caf7061a0f3a7f317e51b3e9f3478c839e2d8'
  - '0xba66201eaf1f380a6b01af777260b61e4bb4123c'
  - '0xfc73a720b50a2e68d22a77cddbe73539d45c781f'
  says: the wallet has four owners
  for:
  - justification
  - what
- id: o1
  code: '0x21df67f7cddaed884beab11ba17535d92add583f'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0x474caf7061a0f3a7f317e51b3e9f3478c839e2d8'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xba66201eaf1f380a6b01af777260b61e4bb4123c'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: o4
  code: '0xfc73a720b50a2e68d22a77cddbe73539d45c781f'
  is: empty
  says: owner 4 has no code
  for:
  - notes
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
  - 107
  - 109
  has: owners[newOwner] = owners[oldOwner];
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - action
  - evidence-2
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
  call: '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x21df67f7cddaed884beab11ba17535d92add583f'
  - '0x000000000000000000000000000000000000dead'
  from: '0x21df67f7cddaed884beab11ba17535d92add583f'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ebb0b72d554f897e950d42e444b2c433134b307'
  is: '33160000000000000'
  says: the wallet holds 0.033 ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169-171) uses only ecrecover against stored owners; no ERC-1271/approveHash selectors exist, and swapOwner is wallet-authorized (SelfAuthorized.sol:10)."
  claims: "9b36675b7efb579ce2639e770349dd4255a28cc3a2e0b2117264f92f18ac1ec6"
related: []
---

## What happens

This wallet runs a transaction when two of its four owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 0.033 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each of the two signatures with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99...14da (VERSION 1.0.0). execTransaction (NXV.sol 105-133) calls checkSignatures (line 122), which runs checkNSignatures (157-174): each of threshold (2) 65-byte entries goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). No contract-signature branch; approveHash, both isValidSignature selectors and execTransactionFromModule are absent from the singleton. Under EIP-8151 an owner with real code recovers to nothing and fails line 171. swapOwner is authorized: only a wallet transaction signed by two owners can call it. Four owners, threshold 2: if one migrates unprepared, three remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or sender-is-owner): checkNSignatures has only the ecrecover branch and approveHash is absent from the singleton.
- Ruled out: an ERC-1271 path for owners: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all four owners have empty code at the block.
- Ruled out: owners' quantum exposure is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: nothing read shows it; whose is empty. This copy's singleton (0x3f99...14da) differs from the parent's (0x1ddd...9297) but has the same signature path; owners, threshold and balance are this address's own.
- Ruled out: use: no check reads recent calls here (proxy nonce 1); the card does not claim activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
