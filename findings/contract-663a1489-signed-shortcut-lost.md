---
id: contract-663a1489-signed-shortcut-lost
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
  address: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  code: bytecode
  code_url: https://etherscan.io/address/0x663a1489b309f51bc7b90bb95cbee79acea28ad7#code
  proxy_of: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  copies: 6
  family: c562786d7a147871ebb488bc285b03de
  upgradeable: 'yes'
  admin: '0x07faf070b1f7b5eeb04d63ba7546294ea4b7e409'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Upgrade the account to ask an owner with real code through ERC-1271, or call execute directly once the owner
  migrates.
evidence_level: bytecode
checks:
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
- id: owner
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  fn: owner()(address)
  is: '0x07faf070b1f7b5eeb04d63ba7546294ea4b7e409'
  says: the account's owner
  for:
  - evidence-1
  - what
  - whose
- id: slot0
  storage: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  slot: '0x0'
  is: '0x00000000000000000000000007faf070b1f7b5eeb04d63ba7546294ea4b7e409'
  says: storage slot 0 holds the owner
  for:
  - evidence-1
- id: owner-code
  code: '0x07faf070b1f7b5eeb04d63ba7546294ea4b7e409'
  is: empty
  says: the owner is a plain address with no code
  for:
  - evidence-2
  - what
- id: exec-owner
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x07faf070b1f7b5eeb04d63ba7546294ea4b7e409'
  is: 0x
  says: the owner can call execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another caller cannot call execute
  for:
  - evidence-2
- id: upgrade-owner
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  data: '0x4f1ef286000000000000000000000000cfff8d8452208949ac947ea804b58ebbdb5f2fcd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x07faf070b1f7b5eeb04d63ba7546294ea4b7e409'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-other
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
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
  - '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  is: '5000000'
  says: the account holds 5 USDT, its owner's funds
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
- id: entrypoint-used
  call: '0x663a1489b309f51bc7b90bb95cbee79acea28ad7'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: "the account trusts the account's entry point 0xceb6e002..."
  for: [what]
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
reviews:
- who: r-663a1489, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: an ERC-4337 account whose owner, if it takes real
    code, loses only signed user operations and can still call execute and upgradeToAndCall directly. Author and
    refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover vs slot-0 owner with no 1271 selector (recover, owner-cmp, no1271) while the code-free owner keeps execute and upgradeToAndCall directly (exec-owner, upgrade-owner) fits PQ-19"
  claims: "9fcd9f66d3ac94597796a76fbc238049f4270c2594baecef08885c130662a221"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "efa0b124f00ab0b6b6baffd2f368468abcaf60346b55134ff585f1089566b8a5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "6db129f3bfe17b3cbc216174597c46c920498d03748bc85c3fe5da502c338e70"
related: []
---

## What happens

This smart account runs a user operation only when ECDSA recovers its stored owner. If the owner's account takes real code, that stops: the account's entry point refuses a sender with code, so the owner's wallet can't send the operation and vouch first. The owner can still call execute directly.

## Evidence

- [The account code](https://etherscan.io/address/0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd#code) recovers a user operation's signer with ECDSA and compares it with the owner kept in storage.
- [The account](https://etherscan.io/address/0x663a1489b309f51bc7b90bb95cbee79acea28ad7) accepts execute and upgradeToAndCall directly from its owner, a plain address, and refuses other callers.

## Reviewer notes

### Mechanism

The address is a 130-byte EIP-1967 proxy to unverified code 0xcfff8d84 (an ERC-4337 account built on OpenZeppelin 5 UUPS, UPGRADE_INTERFACE_VERSION 5.0.0) bound to entry point 0xceb6e002. validateUserOp (selector 0x19822f7c, offset 0xa53) requires the caller to be that entry point, then (offset 0xd34) loads the owner from storage slot 0, recovers the signer of the user operation hash with ECDSA (precompile 0x01 called with all gas), and if it differs, recovers again over the eth_sign-prefixed hash; it returns 0 only on a match with the owner, else 1. There is no code-size branch and no ERC-1271 call. execute (0xb61d27f6) and executeBatch accept the entry point or the owner as caller (NotOwnerOrEntryPoint otherwise); upgradeToAndCall accepts the owner (NotOwner otherwise). initialize reverts (already initialized), and no other selector writes the owner, so only an upgrade replaces it. The owner 0x07faf070 is a plain address with nonce 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a key the wallet refuses until it is replaced (the row's old root issue): the owner keeps execute, executeBatch and upgradeToAndCall by direct call, shown by calls from the owner that succeed while other callers revert, so this is a lost signed shortcut.
- Ruled out: an ERC-1271 path for an owner with code: the validation path compares the recovered address with slot 0 only, and the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a break with nobody migrating: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), and no transaction called the account in the 90 days to the block, so no replay exists.
- Ruled out: an unused address: the proxy is initialized with an owner and holds 5 USDT; its 6 code copies are separate wallets with their own owners and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: still `no-vouch`: the entry point refuses a sender with code.
