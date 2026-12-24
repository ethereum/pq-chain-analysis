---
id: contract-40aa1c64-signed-shortcut-lost
format: 2
title: Smart account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed path through the entry point; the owner can still call execute directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  code: bytecode
  code_url: https://etherscan.io/address/0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f#code
  proxy_of: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc949a7339122e5f68da874ba511500ed468ee2eb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Call execute directly from the owner once its account takes real code, or upgrade the account's logic before
  the owner migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  says: the proxy runs the implementation 0xcfff8d84
  for:
  - notes
- id: owner
  call: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  fn: owner()(address)
  is: '0xc949a7339122e5f68da874ba511500ed468ee2eb'
  says: the account's owner at the block
  for:
  - what
  - whose
- id: owner-slot
  storage: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  slot: '0x0'
  is: '0x000000000000000000000000c949a7339122e5f68da874ba511500ed468ee2eb'
  says: the owner is stored in slot 0, which validation reads
  for:
  - what
- id: owner-code
  code: '0xc949a7339122e5f68da874ba511500ed468ee2eb'
  is: empty
  says: the owner is a plain address with no code
  for:
  - what
  - whose
- id: ep
  call: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: the account's entry point
  for:
  - evidence-3
  - what
- id: ep-handleops
  selector: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  fn: handleOps((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes)[],address)
  says: the entry point runs ERC-4337 handleOps for packed user operations
  for:
  - evidence-3
  - what
- id: nonce
  call: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  fn: getNonce()(uint256)
  is: '2'
  says: two user operations have run through the entry point
  for:
  - evidence-3
- id: validate-sel
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has ERC-4337 validateUserOp
  for:
  - what
- id: prefix
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: validation hashes the operation with the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 5f5281601c52603c5f209060018060a01b035f5416
  says: validation hashes the prefixed message and loads the owner from slot 0 to compare with the recovered address
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 82805260015afa1561095b57
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account has no ERC-1271 function
  for:
  - evidence-1
- id: guard-ep
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 7f000000000000000000000000ceb6e002b787c3987b7029051f876947aaaede2b6001600160a01b03163381148015610e7d575b5f546001600160a01b03169015610e53575050565b60849250604051916362018a3160e01b835233600484015230602484015260448301526064820152fd5b505f546001600160a01b03163314610e3e56
  says: execute and executeBatch accept the caller if it is the entry point or the owner in slot 0, else revert
    NotOwnerOrEntryPoint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct-owner
  call: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc949a7339122e5f68da874ba511500ed468ee2eb'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct-other
  call: '0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another caller cannot call execute
  for:
  - evidence-2
  - what
- id: guard-owner
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 5b5f546001600160a01b03163381148015610ee1575b15610ec75750565b631979c09b60e31b5f52336004523060245260445260645ffd5b50303314610ebf56
  says: upgradeToAndCall and withdrawDepositTo accept the caller if it is the owner in slot 0 or the account itself
  for:
  - action
- id: upgrade-sel
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded by UUPS upgradeToAndCall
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
  call: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: "the account's entry point 0xceb6e002... refuses a bundle sent by a caller with code (Multicall3)"
  for: [what]
- id: handleops-plain
  call: '0xceb6e002b787c3987b7029051f876947aaaede2b'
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
- who: r-40aa1c64, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: an ERC-4337 account whose owner, if its account takes
    real code, loses only signed user operations and can still call execute (and upgrade) directly. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers with ecrecover over the prefixed hash and compares with the slot-0 owner, has no isValidSignature, and an eth_call shows the plain-address owner can still call execute directly"
  claims: "8f22318361947a02d38408ba32080ab9489cf01ac3f775ab58730d7dd8fb6790"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "eecd117ee1843d265b4e8fdd2597da81a3a1d8bbab55b1a4f07d7be647f28ee8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "2c293a1311f78a07498c1afe95d29731dbc42271d51b62985cbedd2b4c5b385c"
related: []
---

## What happens

This smart account runs a user operation only when ECDSA recovers its stored owner. If the owner's account takes real code, that stops: the account's entry point refuses a sender with code, so the owner's wallet can't send the operation and vouch first. The owner can still call execute directly.

## Evidence

- The [account's code](https://etherscan.io/address/0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd#code) checks a user operation by recovering the owner with ECDSA, and has no ERC-1271 path.
- [execute](https://etherscan.io/address/0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd#code) accepts a direct call from the owner with no signature; other callers but the entry point are refused.
- The [account](https://etherscan.io/address/0x40aa1c64b476ceba0d13e11fe7cc093ba367a31f) has run two user operations through its entry point.

## Reviewer notes

### Mechanism

The address is a 130-byte EIP-1967 proxy whose implementation slot names 0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd, unverified bytecode of an ERC-4337 single-owner account (selectors validateUserOp, execute, executeBatch, upgradeToAndCall with OpenZeppelin 5 UUPS, initialize(address), entryPoint, getNonce; custom errors NotOwnerOrEntryPoint and ExecuteError). Its entry point is the immutable 0xceb6e002b787c3987b7029051f876947aaaede2b (code has handleOps for packed user operations). validateUserOp (0x19822f7c, from the entry point only) builds the Ethereum signed-message hash, reads the owner from slot 0, recovers with the ecrecover precompile (all gas forwarded) and compares; on a mismatch it tries a second recovery, again compared with the owner; OpenZeppelin ECDSA reverts on a zero result. execute and executeBatch pass a guard that accepts msg.sender == entry point or msg.sender == owner (NotOwnerOrEntryPoint otherwise). upgradeToAndCall and withdrawDepositTo pass a guard that accepts msg.sender == owner or the account itself. The owner at the block is 0xc949a7339122e5f68da874ba511500ed468ee2eb, a plain address with nonce 9. Under EIP-8151 an owner with real code makes every recovery fail, so user operations are refused; its direct calls to execute and upgradeToAndCall still pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A key the wallet refuses until replaced (the row's old root issue, a key only an upgrade can replace): the owner keeps execute, executeBatch and upgradeToAndCall by direct call (eth_call from the owner returns, from another address reverts with NotOwnerOrEntryPoint), so only the signed shortcut is lost.
- Ruled out: An ERC-1271 path for an owner with code: validateUserOp makes no call to the owner, and the code has no isValidSignature selector (0x1626ba7e).
- Ruled out: A break with nobody migrating: the recovery forwards all gas (GAS before STATICCALL to address 1), no fixed amount.
- Ruled out: An unset or contract owner: owner() returns a plain address with no code.
- Ruled out: An unused implementation: this is the proxy in use; its getNonce through the entry point is 2. The account holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: still `no-vouch`: the entry point refuses a sender with code.
