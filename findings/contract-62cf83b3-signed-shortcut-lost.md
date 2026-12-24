---
id: contract-62cf83b3-signed-shortcut-lost
format: 2
title: Smart account owner loses user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  code: bytecode
  code_url: https://etherscan.io/address/0x62cf83b32b55c7eafb04c455264d243405d32ecd#code
  proxy_of: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: validate-foreign
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000062cf83b32b55c7eafb04c455264d243405d32ecd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation whose signature recovers another address fails validation
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation hashes with the Ethereum signed message header, as ECDSA signing does
  for:
  - what
- id: ecrecover
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 60015afa
  says: the implementation calls the ecrecover precompile forwarding all gas
  for:
  - what
- id: no1271
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature either
  for:
  - evidence-1
  - what
- id: owner
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  fn: owner()(address)
  is: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  says: the account's owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: exec-owner
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x62018a31000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000062cf83b32b55c7eafb04c455264d243405d32ecd000000000000000000000000ceb6e002b787c3987b7029051f876947aaaede2b000000000000000000000000a9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  says: another address cannot call execute (NotOwnerOrEntryPoint)
  for:
  - evidence-2
- id: upg-owner
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0x4f1ef286000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - what
- id: upg-other
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0x4f1ef286000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcbce04d8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000062cf83b32b55c7eafb04c455264d243405d32ecd000000000000000000000000a9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  says: another address cannot upgrade the account (NotOwner)
  for:
  - notes
- id: withdraw-owner
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  data: '0x4d44560d000000000000000000000000a9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa9b0b5b5f8f2d760fb2e522ed7a8e2e58f24166a'
  is: 0x
  says: the owner can call withdrawDepositTo directly
  for:
  - notes
- id: no-setter
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership; only an upgrade replaces the owner
  for:
  - notes
- id: ep
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: the EntryPoint the account trusts
  for:
  - notes
- id: nonce
  call: '0x62cf83b32b55c7eafb04c455264d243405d32ecd'
  fn: getNonce()(uint256)
  is: '2'
  says: two user operations have run through the account
  for:
  - notes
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
- who: r-62cf83b3, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp returns 1 for a foreign signer, the code has ecrecover with the signed-message prefix and no ERC-1271, and eth_calls show the owner can call execute and upgradeToAndCall directly"
  claims: "885e73e42419b8953614d4365de4acac15ddd524eae46028b3872a8731dab4b6"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "12569cfdd6cf3a3e1c9c6aa8b6d3fb2625a3eca7be2b034f7993dfebf4dd6418"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "8556ff1071edd3bb554d1cbb840608636a7c1a2a564e2ee85a7e737d345886ec"
related: []
---

## What happens

This smart account runs a user operation only when ECDSA recovers its stored owner. If the owner's account takes real code, that stops: the account's entry point refuses a sender with code, so the owner's wallet can't send the operation and vouch first. The owner can still call execute directly.

## Evidence

- [The account](https://etherscan.io/address/0x62cf83b32b55c7eafb04c455264d243405d32ecd#code) refuses a user operation whose signature recovers another address, and its code has no ERC-1271 branch.
- [The account](https://etherscan.io/address/0x62cf83b32b55c7eafb04c455264d243405d32ecd#readProxyContract) names its owner, who can call execute directly; anyone else is refused.

## Reviewer notes

### Mechanism

The address is a 130-byte ERC-1967 proxy of 0xcfff8d84, unverified. The implementation's selectors (validateUserOp for packed user operations, execute, executeBatch, upgradeToAndCall, UPGRADE_INTERFACE_VERSION 5.0.0, initialize(address)) and custom errors (NotFromEntryPoint, NotOwnerOrEntryPoint, NotOwner) match eth-infinitism's SimpleAccount on OpenZeppelin 5. Its EntryPoint is 0xceb6e002, not a canonical EntryPoint address. validateUserOp accepts only the EntryPoint and returns 1 (failed) for a signature that recovers anyone but the stored owner (slot 0); the code prefixes the hash with the Ethereum signed message header and calls the ecrecover precompile forwarding all gas. execute and withdrawDepositTo accept the owner's direct call and upgradeToAndCall accepts the owner, so the owner keeps every act if its signatures stop recovering: a lost signed shortcut, not a key only an upgrade can replace. No function other than an upgrade replaces the owner. The account's EntryPoint nonce is 2: two user operations have run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key replaceable only by upgrade as the root issue: the owner keeps execute and upgradeToAndCall by direct call, so the loss is the signed shortcut only.
- Ruled out: a fixed gas amount: the four STATICCALLs in the implementation all forward GAS, the ecrecover one included.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a locked balance: the owner's direct execute runs any call and withdrawDepositTo answers the owner; the account holds no ETH and its EntryPoint deposit is 0.
- Ruled out: an unused address: the account is initialized (owner set, a plain address with nonce 3) and its EntryPoint nonce is 2.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: still `no-vouch`: the entry point refuses a sender with code.
