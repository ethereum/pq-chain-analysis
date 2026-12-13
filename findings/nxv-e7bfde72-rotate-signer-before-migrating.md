---
id: nxv-e7bfde72-rotate-signer-before-migrating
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
  address: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 4081827
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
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
  says: every entry is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  says: each recovered address must be a stored owner
  for:
  - evidence-1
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
  says: no legacy ERC-1271 function
  for:
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-module
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: no module execution path
  for:
  - evidence-1
- id: threshold
  call: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  fn: getOwners()(address[])
  is:
  - '0x73dbd600b769af664e93104397a2c120bc388ee1'
  - '0x9cbd30e57d5d5d7080bebf3f8a49875fb10bd87e'
  - '0xb03a89cc772e9a3fa9814e54176691b9e8ef6853'
  - '0xcdabdf428301e5e3d22cb317d31fcc0d19461f88'
  - '0xed899adef309e585df447f51e576eb65cf3c96ec'
  says: the wallet has five owners
  for:
  - justification
  - what
- id: o1
  code: '0x73dbd600b769af664e93104397a2c120bc388ee1'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0x9cbd30e57d5d5d7080bebf3f8a49875fb10bd87e'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xb03a89cc772e9a3fa9814e54176691b9e8ef6853'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: o4
  code: '0xcdabdf428301e5e3d22cb317d31fcc0d19461f88'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: o5
  code: '0xed899adef309e585df447f51e576eb65cf3c96ec'
  is: empty
  says: owner 5 has no code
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
  line: 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place
  for:
  - action
  - evidence-2
- id: selfauth
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0xe7bfde727524f913118cb7756cde33af1ff29071'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x73dbd600b769af664e93104397a2c120bc388ee1'
  - '0x000000000000000000000000000000000000dead'
  from: '0x73dbd600b769af664e93104397a2c120bc388ee1'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7bfde727524f913118cb7756cde33af1ff29071'
  is: '115716535124346719210'
  says: the wallet holds 115.7 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (contracts/NXV.sol:169-171) takes only ecrecover'd stored owners; ERC-1271/approveHash selectors absent; swapOwner is self-authorized, so rotation needs 2 owners."
  claims: "c1d5131e104da09165bef31223dd5db9bde460615d5a9b384333594d723ad09b"
related: []
---

## What happens

This wallet, holding 115.7 ETH, runs a transaction when two of its five owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0, NXV 0x3f99...14da (NXV.sol). execTransaction calls checkSignatures (line 122), which runs checkNSignatures: each entry goes to ecrecover (line 169) and must recover a stored owner (line 171). No contract-signature, approved-hash or module path: those selectors are absent from the singleton. Under EIP-8151 an owner whose account has real code recovers to nothing. swapOwner is authorized (msg.sender is the wallet), so it runs only inside a wallet transaction that the threshold of owners signs. This address uses a different singleton from the parent card's (0x1ddd...9297) with the same signature code.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or sender-is-owner): absent from the singleton.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: owners already affected: all five owners have empty code at the block.
- Ruled out: this wallet differs from the parent card: 2 of 5 owners, 115.7 ETH, another singleton.
- Ruled out: whose money: nothing read shows it, left empty; the owners' ECDSA key exposure is a separate issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
