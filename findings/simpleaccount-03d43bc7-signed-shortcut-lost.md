---
id: simpleaccount-03d43bc7-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  name: "SimpleAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03d43bc7427f3ecdf17f91ca38276cfce6370408#code
  proxy_of: "0x28426d752372d68d34340bd94390950dce3c9ec3"
  copies: 77
  family: "0x689a90eff03926a12aedad2fc6d4fdbcbdd9ffac86e7d0d70ce6355961305c74"
  upgradeable: "yes"
  admin: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3"
  says: the proxy runs the verified implementation
  for: [what]
- id: ep
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  fn: entryPoint()(address)
  is: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  says: the EntryPoint the account trusts
  for: [notes]
- id: recover
  source: "0x28426d752372d68d34340bd94390950dce3c9ec3"
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: "if (owner != ECDSA.recover(userOpHash, userOp.signature))"
  says: a user operation passes only if ECDSA recovers the stored owner
  for: [what, evidence-1]
- id: no1271
  selector: "0x28426d752372d68d34340bd94390950dce3c9ec3"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for: [what, evidence-1]
- id: exec-src
  source: "0x28426d752372d68d34340bd94390950dce3c9ec3"
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute accepts the EntryPoint or a direct call from the owner
  for: [what, evidence-2, justification]
- id: upg-src
  source: "0x28426d752372d68d34340bd94390950dce3c9ec3"
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: 'require(msg.sender == owner || msg.sender == address(this), "only owner");'
  says: an upgrade needs the owner or the account itself as caller
  for: [evidence-2, action]
- id: owner
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  fn: owner()(address)
  is: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
  says: the account's owner
  for: [what, evidence-2]
- id: owner-code
  code: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
  is: 0
  says: the owner has nonce 0
  for: [notes]
- id: exec-owner
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
  is: "0x"
  says: the owner can call execute directly
  for: [evidence-2, justification]
- id: exec-other
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "account: not Owner or EntryPoint"
  says: another address cannot call execute
  for: [notes]
- id: own-owner
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  data: "0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x446ff8b356c5fbba62a0e73cf6567b018392c886"
  is: "0x"
  says: the owner can call upgradeToAndCall directly
  for: [evidence-2, action]
- id: own-other
  call: "0x03d43bc7427f3ecdf17f91ca38276cfce6370408"
  data: "0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "only owner"
  says: another address cannot
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: _validateSignature recovers with ECDSA only, execute takes the owner directly, and the owner has no code."
  claims: "53579e127c39f66bf88a3b08ed378f4c8dddbfa6a133e3b4cc002c927573be44"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp against a stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "3240414f766caf59c3de9dcea6d5e346269f18231a160a3d975b7119e2315f30"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, they stop: the recovery runs before any code of the owner. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the
  owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the
  owner can upgrade the account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount `0x28426d75` (EntryPoint v0.8). validateUserOp calls
_validateSignature, which compares the stored owner with ECDSA.recover of the user operation hash (line 77);
OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. execute accepts the EntryPoint or the
owner (line 69), and upgrades need the owner or the account (line 49). The owner keeps every act by direct call, so
this is a lost signed shortcut, as on the registry's SimpleAccount cards.

### Checks

- Header facts at block 26,590,000; 77 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the post-snapshot proxy rows of
  #524). None holds anything; this is the first, each with its own owner.
- The owner `0x446ff8b3` has no code and nonce 0; the account's EntryPoint nonce for key 0 is 0.
- Ruled out: a locked balance: the owner's direct execute moves what the account holds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #554, family 13 of the post-snapshot proxy rows).
- 2026-12-18: rewritten for the amended EIP-8151.
