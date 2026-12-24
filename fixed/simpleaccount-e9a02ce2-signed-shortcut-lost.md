---
id: simpleaccount-e9a02ce2-signed-shortcut-lost
format: 2
title: Smart account owner loses signed user operations after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9a02ce2319bbc263baab66f8f6b74305cf42777'
  name: SimpleAccount
  label: 'deployed by Pimlico: ERC-4337 Bundler 2'
  code: verified
  code_url: https://etherscan.io/address/0x8abb13360b87be5eeb1b98647a016add927a136c#code
  proxy_of: '0x8abb13360b87be5eeb1b98647a016add927a136c'
  copies: 613
  family: c43fd5ca18cb64065bcadf7c2d1c4bf4
  upgradeable: 'yes'
  admin: '0x27a007d1317310d56546ec20726d59522d86b53c'
value:
  usd: 1512
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner's account to real code, upgrade this account to logic that accepts it, or call execute
  directly.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8abb13360b87be5eeb1b98647a016add927a136c'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 95
  - 97
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation's signature is recovered with ECDSA and must equal the stored owner, else validation fails
  for:
  - evidence-1
  - what
- id: direct
  source: '0x8abb13360b87be5eeb1b98647a016add927a136c'
  file: contracts/samples/SimpleAccount.sol
  line: 89
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute and executeBatch also accept a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x8abb13360b87be5eeb1b98647a016add927a136c'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 133
  - 136
  has: _onlyOwner();
  says: an upgrade of the account's logic is authorised for the owner (or the account itself)
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe9a02ce2319bbc263baab66f8f6b74305cf42777'
  fn: owner()(address)
  is: '0x27a007d1317310d56546ec20726d59522d86b53c'
  says: the account's single owner at the block
  for:
  - action
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x27a007d1317310d56546ec20726d59522d86b53c'
  is: empty
  says: the owner is an account without code, so its signatures recover today and it can call the account directly
  for:
  - justification
- id: owner-nonce
  nonce: '0x27a007d1317310d56546ec20726d59522d86b53c'
  is: 0
  says: the owner has never sent a transaction of its own; it is presumed live
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9a02ce2319bbc263baab66f8f6b74305cf42777'
  is: '837665029462936646'
  says: the account holds about 0.84 ETH
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xe9a02ce2319bbc263baab66f8f6b74305cf42777'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9a02ce2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). A SimpleAccount proxy holding about 0.84 ETH with
    one owner without code: relayed EntryPoint operations need that owner''s ECDSA signature (lines 95-97), with
    no ERC-1271 path, while the owner can still call execute (line 89) and upgradeTo directly. The row''s signer-upgrade-only
    sibling is covered by this one. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (SimpleAccount.sol:95-97) needs ECDSA recovery equal to owner, no ERC-1271; execute allows the owner directly (line 89); owner is a codeless account on the node"
  claims: "55dd520fa958056bd6ebb948025dc5fe67a164c3533db50f244e29d0aec88512"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "d449bf31ebe005bb043bb2e42f6da9a6b62af49f2f71e43ddb162707fdbe028f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "559201b429c4968f5a535943f78b4277e390ac47f77a6a4b63e78cc508362a00"
related: []
---

## What happens

This smart account, holding about 0.84 ETH, runs user operations only when its one owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x8abb13360b87be5eeb1b98647a016add927a136c#code) recovers the operation's signature with ECDSA and compares it with the stored owner, with no ERC-1271 path.
- [execute and executeBatch](https://etherscan.io/address/0x8abb13360b87be5eeb1b98647a016add927a136c#code) also accept a direct call from the owner, and the owner can upgrade the account's code.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running SimpleAccount (eth-infinitism sample, EntryPoint v0.6 at 0x5FF137D4...2789). validateUserOp (BaseAccount.sol 42-48) is callable only by the entry point and calls _validateSignature (SimpleAccount.sol 93-99), which recovers userOpHash.toEthSignedMessageHash() with OpenZeppelin ECDSA (ecrecover with all remaining gas, ECDSA.sol 152) and fails validation unless the result equals the stored owner. Under EIP-8151 an owner whose account has real code recovers nothing, so every user operation fails validation. execute and executeBatch (lines 57-71) also accept msg.sender == owner (line 89), so an owner with real code can still act by calling the account directly. _authorizeUpgrade (lines 133-136) lets the owner (or the account itself) call upgradeTo/upgradeToAndCall to install logic that checks the owner another way. There is no setter for owner outside initialize, which the initializer guard closes after the first call. At block 26,438,999 the owner is 0x27a0...b53c, an account without code that has never sent a transaction of its own (nonce 0); it has signed user operations (the deployment operation, tx 0x428ee0c3...ae9, block 19,533,295). The account holds 0.8377 ETH and has 0.0103 ETH deposited at the entry point.

### Checks

- Header facts: this address alone, at block 26,438,999; 613 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature (lines 93-99) only compares the ECDSA result with owner.
- Ruled out: a break with nobody migrating: recovery goes through OpenZeppelin ECDSA with all gas, no fixed gas amount; the family's replay passes under EIP-8151 alone. That replay (tx 0xd10774...dd2d) is another address's bundle of many operations, so it is not cited.
- Ruled out: unused implementation: this address is the proxy, initialized with owner 0x27a0...b53c (owner() read through it), and holds ETH; the implementation 0x8abb...136c is not the subject.
- Ruled out: a rated issue: the signature is checked in the same call that uses it (a relayed call), nobody else relies on it later; the entry point's own re-check is a separate contract.
- Ruled out: the 612 other addresses running this code are not covered by this card; each has its own owner and holdings.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
