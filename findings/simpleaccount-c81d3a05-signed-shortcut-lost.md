---
id: simpleaccount-c81d3a05-signed-shortcut-lost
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
  address: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6#code
  proxy_of: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  copies: 4
  family: d772db2a6125f23ac554ef1213ae25dd
  upgradeable: 'yes'
  admin: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Before moving the owner key's account to real code, plan to call execute directly, or upgrade to code that
  asks it by ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  says: the account runs the code at 0xf8d5d4ca
  for:
  - notes
- id: owner
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  fn: owner()(address)
  is: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
  says: the stored owner is 0x53bc80e3
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
  is: empty
  says: the owner is a plain address with no code
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
  is: 3
  says: the owner has sent three transactions
  for:
  - notes
- id: ep
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the account trusts the ERC-4337 entry point at 0x43370900
  for:
  - what
- id: validate-other
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c81d3a0530e580f69b11e10033d65622eddc7525000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000031b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a signature that recovers an address other than the owner fails validation (returns 1)
  for:
  - evidence-1
  - what
- id: validate-caller
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c81d3a0530e580f69b11e10033d65622eddc7525000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000031b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xfe34a6d3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000c81d3a0530e580f69b11e10033d65622eddc7525000000000000000000000000433709009b8330fda32311df1c2afa402ed8d009'
  says: only the entry point may call validateUserOp
  for:
  - what
- id: no1271
  selector: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - what
- id: exec-owner
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  from: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x62018a31000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000c81d3a0530e580f69b11e10033d65622eddc7525000000000000000000000000433709009b8330fda32311df1c2afa402ed8d00900000000000000000000000053bc80e309f6cc8140d2ec8f16137df101a68a45'
  says: any other caller is refused with NotOwnerOrEntryPoint, naming the entry point and the owner
  for:
  - evidence-2
  - whose
- id: upgrade-owner
  call: '0xc81d3a0530e580f69b11e10033d65622eddc7525'
  from: '0x53bc80e309f6cc8140d2ec8f16137df101a68a45'
  data: '0x4f1ef286000000000000000000000000f8d5d4ca16dbb5ad3029bf218903350acc5dd6d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can upgrade the account's code directly
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: name-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  line: 22
  has: contract SimpleAccount is BaseAccount, TokenCallbackHandler, UUPSUpgradeable, Initializable {
  says: the implementation is SimpleAccount
  for:
  - name
- id: ep-version
  source: '0x433709009b8330fda32311df1c2afa402ed8d009'
  file: contracts/core/EntryPoint.sol
  line: 27
  has: EntryPoint v0.9
  says: the entry point is EntryPoint v0.9
  for:
  - notes
- id: validate-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 94
  - 95
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: an operation fails unless its signature recovers to the stored owner
  for:
  - evidence-1
  - what
- id: ecdsa-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 78
  - 79
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner,
  says: execute and executeBatch accept the entry point or the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  lines:
  - 122
  - 124
  has: _onlyOwner();
  says: an upgrade is authorised by the owner or the account itself
  for:
  - action
- id: withdraw-src
  source: '0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6'
  file: dependencies/account-abstraction-0.9.0/contracts/accounts/SimpleAccount.sol
  line: 118
  has: function withdrawDepositTo(address payable withdrawAddress, uint256 amount) public virtual onlyOwner {
  says: only the owner withdraws the account's deposit
  for:
  - whose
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
reviews:
- who: r-c81d3a05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: a SimpleAccount v0.9 proxy whose owner, if its account
    takes real code, loses only signed user operations and can still call execute and authorise an upgrade directly.
    The card waited for #956 so its code field reads the verified implementation; author and refuter agree, and
    verify_card accepted it.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: _validateSignature (SimpleAccount.sol:94) needs ECDSA to the owner, no isValidSignature, and the owner's direct execute call succeeds."
  claims: "fce9738f0c6da1bc5679c865ffe4a4a09eae627e80ad23dd98239a288d6c55a0"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "0fa7dcb7246b5770963625cdfbfcfb563fda082b8b1c27586dbefcc5a93be695"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "75e10272f68bbc83156f07554c3d94f1668606eb0b090d65a502b536b192efb7"
related: []
---

## What happens

This SimpleAccount runs user operations its owner signs with ECDSA, or the owner's own calls. If the owner's account takes real code, signed operations fail: EntryPoint v0.9 refuses a sender with code, so the owner's wallet can't send them and vouch first. Direct calls still work.

## Evidence

- [_validateSignature](https://eth.blockscout.com/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6?tab=contract) fails an operation unless ECDSA recovers its signature to the owner; the account has no ERC-1271 function.
- [execute](https://eth.blockscout.com/address/0xf8d5d4ca16dbb5ad3029bf218903350acc5dd6d6?tab=contract) accepts a direct call from the owner or the entry point and refuses any other caller.

## Reviewer notes

### Mechanism

The address is a 176-byte EIP-1967 proxy to SimpleAccount from account-abstraction 0.9.0 (0xf8d5d4ca, verified on Sourcify and Blockscout), bound to EntryPoint v0.9 (0x43370900). owner() is 0x53bc80e3, a plain address with nonce 3. validateUserOp (BaseAccount.sol line 86) admits only the entry point, then _validateSignature (SimpleAccount.sol line 94) compares the owner with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol line 148) and reverts on a zero result; a mismatch returns SIG_VALIDATION_FAILED. Under EIP-8151 an owner whose account has real code recovers nothing, so its user operations fail; the account has no isValidSignature, so ERC-1271 is never asked. execute and executeBatch (BaseAccount.sol lines 48-49, 63-64) go through _requireForExecute, which accepts the entry point or the owner as caller (SimpleAccount.sol line 79), so the owner keeps every act by calling directly from its new code. upgradeToAndCall and withdrawDepositTo are owner-only (lines 118-124); no function changes the owner except an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature is absent from the implementation.
- Ruled out: a locked account: execute and upgradeToAndCall from the owner succeed at the block.
- Ruled out: the old root issue (a key only an upgrade replaces): the owner keeps a direct call path, so the act is not lost.
- Ruled out: an unused address: the account has an owner, an entry-point nonce of 1 and a deposit; the implementation itself is initializer-disabled (constructor, SimpleAccount.sol line 47).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: still `no-vouch`: the entry point refuses a sender with code.
