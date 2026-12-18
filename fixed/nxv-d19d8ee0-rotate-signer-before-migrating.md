---
id: nxv-d19d8ee0-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; three other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code
  proxy_of: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 609744
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Swap out an owner with swapOwner, in a transaction three owners sign, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 122
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  for:
  - what
- id: checkn
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  lines:
  - 157
  - 174
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the only signature check, a loop of threshold-many entries
  for:
  - evidence-1
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "error-sig");
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: no-approvehash
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: no-1271
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-module
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the singleton has no module execution path
  for:
  - notes
- id: threshold
  call: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  fn: getOwners()(address[])
  is:
  - '0x34dd9aeee48b95818d88825e08fa8c073b443939'
  - '0x57bbad16ba4d1adbbc47ad3d40a88a08d40dcafb'
  - '0x69bd28a1089c98ea8f0334b4a03ad3e5591b2762'
  - '0xb2f8749a2de7b3627de2800da258bc4f4995faae'
  - '0xb8a7330d9715ae0b327ee2e5e311e62d66bbfa89'
  - '0xd323854eed9ee5a5e62bb807b051fb362fe03be7'
  - '0xe3d55396e0e48ef703c878d14b2d52c40f344f76'
  says: the wallet has seven owners
  for:
  - justification
  - what
- id: o1
  code: '0x34dd9aeee48b95818d88825e08fa8c073b443939'
  is: empty
  says: owner 0x34dd...3939 has no code
  for:
  - notes
- id: o2
  code: '0x57bbad16ba4d1adbbc47ad3d40a88a08d40dcafb'
  is: empty
  says: owner 0x57bb...cafb has no code
  for:
  - notes
- id: o3
  code: '0x69bd28a1089c98ea8f0334b4a03ad3e5591b2762'
  is: empty
  says: owner 0x69bd...2762 has no code
  for:
  - notes
- id: o4
  code: '0xb2f8749a2de7b3627de2800da258bc4f4995faae'
  is: empty
  says: owner 0xb2f8...faae has no code
  for:
  - notes
- id: o5
  code: '0xb8a7330d9715ae0b327ee2e5e311e62d66bbfa89'
  is: empty
  says: owner 0xb8a7...fa89 has no code
  for:
  - notes
- id: o6
  code: '0xd323854eed9ee5a5e62bb807b051fb362fe03be7'
  is: empty
  says: owner 0xd323...3be7 has no code
  for:
  - notes
- id: o7
  code: '0xe3d55396e0e48ef703c878d14b2d52c40f344f76'
  is: empty
  says: owner 0xe3d5...4f76 has no code
  for:
  - notes
- id: swap
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - action
  - evidence-2
- id: selfauth
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x34dd9aeee48b95818d88825e08fa8c073b443939'
  - '0x000000000000000000000000000000000000dead'
  from: '0x34dd9aeee48b95818d88825e08fa8c073b443939'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  is: '337886763406655198740'
  says: the wallet holds 337.9 ETH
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
- who: r-d19d8ee0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NXV (a Safe fork; proxy of verified singleton 0x1ddd...), 3-of-7 EOA owners, 337.9 ETH: checkNSignatures
    recovers each signature with ecrecover and requires a stored owner; no approveHash, no module, no ERC-1271 for
    owners (the fallback handler answers only for the wallet''s own messages); swapOwner only through a wallet transaction
    three owners sign. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice (an owner must be swapped out before its
    account takes real code), impact liveness (six owners would remain above the threshold). whose left not established.
    Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

This wallet, holding 337.9 ETH, runs a transaction when three of its seven owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers each of the three signatures with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) replaces an owner only through a transaction the wallet itself runs, which three owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in its slot 0 (NXVProxy.sol line 42), NXV 0x1ddd5c58...9297 (VERSION 1.0.0). execTransaction (NXV.sol 105-133) calls checkSignatures (line 122), which reads the threshold (3) and runs checkNSignatures (157-174): each of three 65-byte entries goes to ecrecover(txHash, v, r, s) (line 169) and must recover a stored owner, in ascending order (line 171). There is no contract-signature branch, no approved-hash branch and no msg.sender check; approveHash, both isValidSignature selectors and execTransactionFromModule are absent from the singleton. Under EIP-8151 an owner whose account has real code recovers to nothing and fails line 171. swapOwner and the other owner functions are authorized (SelfAuthorized.sol line 10): only an execTransaction to the wallet, signed by three owners, can run them; a direct call from an owner reverts. With seven owners and a threshold of three, the others can swap out an owner who moved to real code; if five move, fewer than three can sign and the ETH is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (the Safe approveHash or sender-is-owner branch, which would make this a lost signed shortcut): checkNSignatures (157-174) has only the ecrecover branch, and approveHash's selector is absent from the singleton.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature(bytes,bytes) nor isValidSignature(bytes32,bytes) is in the singleton's code.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent from the singleton.
- Ruled out: the fallback handler 0xa2442992...d11a (slot 0x6c9a...18d5): the fallback forwards with CALL (FallbackManager.sol line 74), so the handler cannot write the wallet's storage or approve for it.
- Ruled out: owners already affected: all seven owners have empty code at the block.
- Ruled out: the family replays 0x9064be3b...34c9 and 0x287d982e...4435: both call another NXV wallet, 0x993957af...a8dd (slot 0 holds singleton 0x3f99439d...14da), not this address; they fail under EIP-8151 alone on their senders' gas limits, which is the separate sender-gas-limits row on this address, not this notice.
- Ruled out: the owners' quantum exposure (forgeable ECDSA owner keys) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: nothing read shows whether the 337.9 ETH is a team's or its users'; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
