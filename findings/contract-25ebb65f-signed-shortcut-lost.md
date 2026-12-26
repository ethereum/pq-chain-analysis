---
id: contract-25ebb65f-signed-shortcut-lost
format: 2
title: Smart account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path stops; the owner can still call execute or upgrade the account directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  code: bytecode
  code_url: https://etherscan.io/address/0x25ebb65f545d1a4adc9d52a5034133433ff6ebff#code
  proxy_of: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Upgrade the account to ask an owner with real code through ERC-1271, or call execute directly once the owner
  migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  says: the EIP-1967 slot names the account code 0xcfff8d84
  for:
  - notes
- id: recover
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 805260015afa15
  says: the account code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332000000005f5281601c52603c5f209060018060a01b035f5416
  says: the signature check hashes the operation hash and loads the owner from storage slot 0 to compare with the
    recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: entrypoint
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: the account runs user operations from this entry point
  for:
  - what
- id: owner
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  fn: owner()(address)
  is: '0x9d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
  says: the account's owner
  for:
  - evidence-1
  - what
  - whose
- id: slot0
  storage: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  slot: '0x0'
  is: '0x0000000000000000000000009d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
  says: storage slot 0 holds the owner
  for:
  - evidence-1
- id: owner-code
  code: '0x9d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
  is: delegation
  target: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  says: the owner is an EOA with an EIP-7702 delegation, not real code
  for:
  - what
- id: exec-owner
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
  is: 0x
  says: the owner can call execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another caller cannot call execute
  for:
  - evidence-2
- id: upgrade-owner
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  data: '0x4f1ef286000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d1af7ec1dc4486768e6c9e113fa412ba70df7cd'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-other
  call: '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  data: '0x4f1ef286000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another caller cannot upgrade the account
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  is: '26446'
  says: the account holds about 0.03 USDT, its owner's funds
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25ebb65f545d1a4adc9d52a5034133433ff6ebff'
  is: '33001'
  says: the account holds about 0.03 USDC, its owner's funds
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: validate-sel
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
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
- who: r-25ebb65f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode calls ecrecover and compares the result with the slot-0 owner, has no isValidSignature, and node calls show the owner can still call execute and upgradeToAndCall directly"
  claims: "53ff03f79ab706e5725dbebafc81e641db757dff5712d0f048ad3a376747b457"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "36abace083c9336a2b789fdc3c02e4c95c44956a5e91b0d6e357c425e9193188"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "72357aa21b77e0e0ae30a1a25eee523986c3276f773f37f3969a7a8edfad3179"
related: []
---

## What happens

This smart account runs a user operation only when ECDSA recovers its stored owner. If the owner's account takes real code, that stops: the account's entry point refuses a sender with code, so the owner's wallet can't send the operation and vouch first. The owner can still call execute directly.

## Evidence

- [The account code](https://etherscan.io/address/0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd#code) recovers a user operation's signer with ECDSA and compares it with the owner kept in storage.
- [The account](https://etherscan.io/address/0x25ebb65f545d1a4adc9d52a5034133433ff6ebff) accepts execute and upgradeToAndCall directly from its owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is a 130-byte EIP-1967 proxy (implementation slot names 0xcfff8d84) to unverified code: an ERC-4337 account on OpenZeppelin UUPS, bound to entry point 0xceb6e002 (entryPoint()). validateUserOp (selector 0x19822f7c) loads the owner from storage slot 0, recovers the signer of the user operation hash with the ecrecover precompile (called with all gas), retries over the eth_sign-prefixed hash, and accepts only a match with the owner. There is no ERC-1271 selector and no code-size branch. execute accepts the entry point or the owner as caller (NotOwnerOrEntryPoint otherwise); upgradeToAndCall accepts the owner (NotOwner otherwise). initialize reverts (already initialized), so only an upgrade replaces the owner. The owner 0x9d1af7ec holds an EIP-7702 delegation to 0x7515a27f (nonce 35), which still recovers under EIP-8151. This is the same code as the filed card for 0x663a1489; every read here is this address's own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key the wallet refuses until it is replaced (the row's old root issue): the owner keeps execute and upgradeToAndCall by direct call (calls from the owner return, calls from another address revert), so only the signed shortcut is lost.
- Ruled out: an ERC-1271 path for an owner with code: the ERC-1271 selector 0x1626ba7e is absent from the implementation code.
- Ruled out: a break with nobody migrating: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), so no fixed gas amount is at stake.
- Ruled out: an unused address: the proxy is initialized (initialize reverts) with an owner, and holds small USDT and USDC balances; the other copies of this code are separate wallets with their own owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: still `no-vouch`: the entry point refuses a sender with code.
