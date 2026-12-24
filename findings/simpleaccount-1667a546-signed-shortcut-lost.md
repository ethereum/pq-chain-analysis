---
id: simpleaccount-1667a546-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6#code
  proxy_of: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
value:
  usd: 14
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the EntryPoint the wallet trusts is v0.9
  for:
  - evidence-3
- id: recover
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 90
  - 97
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/core/BaseAccount.sol
  lines:
  - 81
  - 90
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
- id: no1271
  selector: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 78
  - 87
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner,
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 50
  - 60
  has: msg.sender == owner || msg.sender == address(this)
  says: an upgrade (through _onlyOwner in _authorizeUpgrade) needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  fn: owner()(address)
  is: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
  is: 5
  says: the owner has sent five transactions
  for:
  - notes
- id: exec-owner
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
  is: 0x
  says: the owner can call execute directly and send ETH out of the wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x62018a31'
  says: another address cannot call execute (NotOwnerOrEntryPoint)
  for:
  - evidence-2
- id: upg-owner
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  data: '0x4f1ef286000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x219954fdadf92cae781067f998e5fa06d785c4a2'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  data: '0x4f1ef286000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcbce04d8'
  says: another address cannot upgrade the wallet (NotOwner)
  for:
  - evidence-2
- id: init
  call: '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner (InvalidInitialization)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  is: '7492551820607488'
  says: the wallet holds 0.0075 ETH
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1667a54602d171a4b3ad975840c39a406e55aef5'
  is: '980794097766546'
  says: 0.00098 ETH is deposited for the wallet at its EntryPoint
  for:
  - evidence-3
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
- who: r-1667a546, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only _validateSignature with no 1271; owner's direct execute and upgradeToAndCall succeed; balance 0.0075 ETH and EntryPoint deposit 0.00098 ETH match the node"
  claims: "7c32ccbaa7fbf89ebe3826af83bd9eb70a57931345204c542392f56f561e167d"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "c118f3257ba9d1216159dddbd1ae573bbcc4bd889030b99ee1da47f11e8a18d9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "1c902116e48c5dbd52c1c1828f243686deda00d5e88941b3f02ad0fa6f05302f"
related: []
---

## What happens

This SimpleAccount runs user operations its owner signs with ECDSA, or the owner's own calls. If the owner's account takes real code, signed operations fail: EntryPoint v0.9 refuses a sender with code, so the owner's wallet can't send them and vouch first. Direct calls still work.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6#code) accepts the EntryPoint or a direct call from the owner; only the owner or the wallet itself can upgrade it.
- The [wallet](https://etherscan.io/address/0x1667a54602d171a4b3ad975840c39a406e55aef5) holds 0.0075 ETH, and 0.00098 ETH more is deposited for it at its EntryPoint.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6 (account-abstraction 0.9.0), whose EntryPoint is v0.9 0x433709009b8330fda32311df1c2afa402ed8d009. validateUserOp (BaseAccount, line 87) calls _validateSignature (SimpleAccount, lines 90-97), which compares the stored owner with OpenZeppelin ECDSA.recover of the user operation hash; recover calls ecrecover with no code check and no fixed gas, and there is no ERC-1271 branch. owner is written only by _initialize (lines 68-75); initialize reverts with InvalidInitialization at the block. execute and executeBatch (BaseAccount, lines 48-78) call _requireForExecute (SimpleAccount, lines 78-87), which accepts the EntryPoint or the owner as caller; _authorizeUpgrade (lines 122-125) needs the owner or the wallet itself (_onlyOwner, lines 50-60), so the owner can upgrade through upgradeToAndCall. The owner 0x219954fdadf92cae781067f998e5fa06d785c4a2 has no code and nonce 5. An owner whose account takes real code no longer passes _validateSignature, but keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost. An EIP-7702 delegation at the owner still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), as eth_call from the owner at the block shows, so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts with InvalidInitialization (0xf92ee8a9) at the block.
- Ruled out: a break with nobody migrating: OpenZeppelin recover gives the precompile all gas, so no fixed gas amount; no replay of this wallet is listed (the row was added in review, with no study leads).
- Ruled out: an unused implementation: this address is the proxy, initialized with a live owner, and holds 0.0075 ETH plus an EntryPoint deposit; the implementation itself was settled as not affected.
- Ruled out: other proxies of the same implementation (0xc81d3a05..., 0x22eb5f44..., 0xdab16342...) are their own wallets and their own rows; a wallet is rated as one wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: still `no-vouch`: the entry point refuses a sender with code.
