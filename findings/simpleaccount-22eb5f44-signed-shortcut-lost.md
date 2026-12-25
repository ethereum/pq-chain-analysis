---
id: simpleaccount-22eb5f44-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses signed operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6#code
  proxy_of: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
value:
  usd: 8
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before moving the owner key's account to real code, plan to call execute directly, or upgrade to code that
  asks it by ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  says: the account runs the code at 0xf8d5d4ca
  for:
  - what
- id: owner
  call: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  fn: owner()(address)
  is: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
  says: the account's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
  is: 16
  says: the owner has sent 16 transactions
  for:
  - notes
- id: ep
  call: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the entry point the account trusts
  for:
  - what
- id: validate-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 94
  - 95
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation fails unless ECDSA recovers the stored owner
  for:
  - evidence-1
  - what
- id: ecdsa-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's recover calls ecrecover with no code check and no fixed gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - what
- id: exec-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  line: 79
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner,
  says: execute accepts the entry point or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-owner
  call: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: upgrade-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  line: 53
  has: msg.sender == owner || msg.sender == address(this),
  says: an upgrade needs the owner or the account itself as caller
  for:
  - action
- id: upgrade-owner
  call: '0x22eb5f44b76dd09ce9b2a36b432ad68dcae73c69'
  data: '0x4f1ef286000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa1a0428befbcccc68a29e58069a3b51dae9f6d60'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-refused
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: "EntryPoint v0.9 refuses a bundle sent by a caller with code (Multicall3)"
  for: [what]
- id: handleops-plain
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x'
  says: "the same bundle from an account without code runs"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-22eb5f44, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: a SimpleAccount v0.9 wallet whose owner, if its account
    takes real code, loses only signed user operations and can still call execute and upgradeToAndCall directly.
    Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature line 94 compares owner with ECDSA.recover, no isValidSignature; owner's direct execute and upgradeToAndCall succeed on the node"
  claims: "89ac6dbaf5e6208d7400b4b93d7b8303696ab66c1d76b67be302295c030e0055"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "a599b2d0809b6d5f93584a67afa7c1fdbf4a671abc6a744f8917aacdbb1e5b08"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "144d2b4aa4959d0624c6aa03391e376a43d76326f521f01cea3773e8a99c5830"
related: []
---

## What happens

This SimpleAccount runs user operations its owner signs with ECDSA, or the owner's own calls. If the owner's account takes real code, signed operations fail: EntryPoint v0.9 refuses a sender with code, so the owner's wallet can't send them and vouch first. Direct calls still work.

## Evidence

- [_validateSignature](https://eth.blockscout.com/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6?tab=contract) fails an operation unless ECDSA recovers its signature to the owner; the account has no ERC-1271 function.
- [execute](https://eth.blockscout.com/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6?tab=contract) accepts a direct call from the owner or the entry point and refuses any other caller.

## Reviewer notes

### Mechanism

The address is a 176-byte EIP-1967 proxy to SimpleAccount from account-abstraction 0.9.0 (0xf8d5d4ca, verified on Sourcify and Blockscout), bound to the entry point 0x43370900. owner() is 0xa1a0428b, a plain address with nonce 16; the account's entry-point nonce is 2. validateUserOp admits only the entry point, then _validateSignature (SimpleAccount.sol line 94) compares the owner with OpenZeppelin ECDSA.recover, which calls the ecrecover builtin with all gas (ECDSA.sol line 148) and reverts on a zero result; a mismatch returns SIG_VALIDATION_FAILED. Under EIP-8151 an owner whose account has real code recovers nothing, so its user operations fail; the implementation has no isValidSignature. execute and executeBatch go through _requireForExecute, which accepts the entry point or the owner as caller (SimpleAccount.sol line 79), so the owner keeps every act by calling directly from its new code. Upgrades need the owner or the account itself (_onlyOwner, line 53); no function changes the owner except an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature is absent from the implementation.
- Ruled out: a locked account: execute and upgradeToAndCall called directly by the owner succeed at the block.
- Ruled out: the old root issue (a key only an upgrade replaces): the owner keeps a direct call path, so the act is not lost.
- Ruled out: an unused address: the account has an owner, an entry-point nonce of 2, a deposit at the entry point and about 0.004 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: still `no-vouch`: the entry point refuses a sender with code.
