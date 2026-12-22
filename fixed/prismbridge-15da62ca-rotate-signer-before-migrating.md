---
id: prismbridge-15da62ca-rotate-signer-before-migrating
format: 2
title: Elves bridge stops if its validator key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator key's account takes real code; the admin can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15da62caae17bc3b526483897a14196c43377c72'
  name: PrismBridge
  project: ethernal-elves
  code: verified
  code_url: https://etherscan.io/address/0x3e387f099a15ae749dc18ad2e1238a73c9289019#code
  proxy_of: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7779f54e74fd020f25679d9af568e5ca9eed7901'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new validator with setAddresses, keeping the current elves address, before the validator key's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 179
  has: address signer = ecrecover(_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 180
  has: return signer == validator;
  says: the recovered address must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: path-tokens
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 105
  has: require(_isSignedByValidator(encodeTokenForSignature(
  says: transferTokensIn requires the validator's signature for each item
  for:
  - what
- id: path-sentinels
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 137
  has: require(_isSignedByValidator(encodeSentinelForSignature(
  says: checkOutSentinel requires the validator's signature for each sentinel
  for:
  - what
- id: users-tokens
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  lines:
  - 108
  - 113
  has: elves.setAccountBalance(owners[i], tokenAmounts[i], false, 0);
  says: a signed token transfer sets the named player's balance in the Elves contract
  for:
  - what
  - whose
- id: users-sentinels
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 142
  has: elves.prismBridge(ids, sentinel, owner);
  says: a signed check-out passes the player's sentinels to the Elves contract
  for:
  - what
  - whose
- id: setter
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  lines:
  - 39
  - 44
  has: validator            = _validator;
  says: setAddresses writes the elves address and the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  lines:
  - 201
  - 203
  has: require(admin == msg.sender);
  says: onlyOwner lets only the stored admin call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x15da62caae17bc3b526483897a14196c43377c72'
  fn: admin()(address)
  is: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  says: the bridge's admin at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin-eoa
  code: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
- id: admin-live
  nonce: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  min: 748
  says: the admin account has sent 748 transactions
  for:
  - notes
- id: validator
  storage: '0x15da62caae17bc3b526483897a14196c43377c72'
  slot: '0x1'
  is: '0x0000000000000000000000005a5f094437df669a2ec79a99589bb0e7aa9c26bb'
  says: the stored validator is 0x5a5f...26bb, not unset
  for:
  - evidence-1
- id: validator-eoa
  code: '0x5a5f094437df669a2ec79a99589bb0e7aa9c26bb'
  is: empty
  says: the validator key's account has no code today
  for:
  - notes
- id: elves
  call: '0x15da62caae17bc3b526483897a14196c43377c72'
  fn: elves()(address)
  is: '0xa351b769a01b445c04aa1b8e6275e03ec05c1e75'
  says: the current elves address that setAddresses must be given again
  for:
  - action
  - what
- id: closed
  call: '0x15da62caae17bc3b526483897a14196c43377c72'
  fn: isBridgeOpen()(bool)
  is: false
  says: the bridge is closed at the block
  for:
  - evidence-3
  - what
- id: status-guard
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 190
  has: require(isBridgeOpen, "bridgenotOpen");
  says: every bridge function first requires the bridge to be open
  for:
  - notes
- id: flip
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  lines:
  - 54
  - 57
  has: isBridgeOpen = !isBridgeOpen;
  says: flipActiveStatus, admin only, toggles the bridge open or closed
  for:
  - evidence-3
  - what
- id: team
  source: '0x3e387f099a15ae749dc18ad2e1238a73c9289019'
  file: contracts/PrismBridge.sol
  line: 12
  has: The Ethernal Elves Gasles multichain bridge
  says: the verified source names the Ethernal Elves bridge
  for:
  - project
- id: elves-impl
  storage: '0xa351b769a01b445c04aa1b8e6275e03ec05c1e75'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d51cd85504d2e9baa8c8c052d3c68535ab9a0b2e'
  says: the Elves proxy runs implementation 0xd51c...0b2e
  for:
  - what
- id: no-setbal
  selector: '0xd51cd85504d2e9baa8c8c052d3c68535ab9a0b2e'
  fn: setAccountBalance(address,uint256,bool,uint256)
  absent: true
  says: the Elves implementation has no setAccountBalance, which transferTokensIn calls
  for:
  - evidence-3
  - what
- id: no-prism
  selector: '0xd51cd85504d2e9baa8c8c052d3c68535ab9a0b2e'
  fn: prismBridge(uint256[],uint256[],address)
  absent: true
  says: the Elves implementation has no prismBridge, which checkOutSentinel calls
  for:
  - evidence-3
  - what
- id: not-auth
  call: '0xa351b769a01b445c04aa1b8e6275e03ec05c1e75'
  fn: auth(address)(bool)
  args:
  - '0x15da62caae17bc3b526483897a14196c43377c72'
  is: false
  says: Elves does not authorize the bridge
  for:
  - evidence-3
  - what
- id: setbal-reverts
  call: '0xa351b769a01b445c04aa1b8e6275e03ec05c1e75'
  fn: setAccountBalance(address,uint256,bool,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - false
  - 0
  from: '0x15da62caae17bc3b526483897a14196c43377c72'
  reverts: true
  says: a credit call from the bridge to Elves reverts
  for:
  - what
- id: elves-proxyadmin
  storage: '0xa351b769a01b445c04aa1b8e6275e03ec05c1e75'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007779f54e74fd020f25679d9af568e5ca9eed7901'
  says: Elves is upgradeable through ProxyAdmin 0x7779...7901
  for:
  - evidence-3
  - what
- id: pa-owner
  call: '0x7779f54e74fd020f25679d9af568e5ca9eed7901'
  fn: owner()(address)
  is: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  says: the ProxyAdmin is owned by the bridge's admin EOA
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-15da62ca, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: at the block the signed functions cannot move anything into the Elves game: Elves implementation
    0xd51c...0b2e has no setAccountBalance or prismBridge and auth(bridge) is false; the card should state the bridge
    is dormant on the Elves side too; what-3/evidence-3: flipActiveStatus alone does not reopen the bridge; reopening
    also needs an Elves upgrade via ProxyAdmin 0x7779...7901 (owned by the same admin EOA) and setAuth for the bridge
    (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PrismBridge (Ethernal Elves) proxy: its two signed functions credit tokens and sentinels to the
    Elves game only on one stored validator''s ECDSA signature. Moved from signer-upgrade-only (was LOW) to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17: the admin, an account without code that sent 748 transactions, can set a new validator
    with setAddresses. Reader corrections on the refuter''s objections: the card now says it is dormant on both
    sides, since the bridge is closed and the Elves implementation 0xd51c…0b2e has neither credit function nor authorizes
    the bridge, and that reopening needs the admin to flip the bridge, upgrade Elves through ProxyAdmin 0x7779…7901
    (which it owns) and authorize the bridge; with the refuter''s checks.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isSignedByValidator (PrismBridge.sol:179-180) accepts only the stored validator, which setAddresses (39-44) lets the live code-less admin replace; closed bridge and Elves state match the node"
  claims: "b8bc91556f7310e3506820d3b193474f10107a4d7631d826c6300f322d0bad7a"
related: []
---

## What happens

Its two signed functions credit tokens and sentinels to Elves, accepting only one stored validator's signatures. If that key's account takes real code, both refuse until the admin sets a new validator. It is dormant: the bridge is closed and Elves takes no credits; the admin could restore both.

## Evidence

- [The validator check](https://etherscan.io/address/0x3e387f099a15ae749dc18ad2e1238a73c9289019#code) recovers each signature with ecrecover and accepts it only if it equals the stored validator.
- setAddresses lets only the [admin](https://etherscan.io/address/0xe7af77629e7eced41c7b7490ca9c4788f7c385e5), an account without code, replace the validator.
- [The bridge](https://etherscan.io/address/0x15da62caae17bc3b526483897a14196c43377c72#readProxyContract) is closed and [Elves](https://etherscan.io/address/0xa351b769a01b445c04aa1b8e6275e03ec05c1e75) lacks its credit functions; reopening needs the admin to flip it, upgrade Elves and authorize it.

## Reviewer notes

### Mechanism

transferTokensIn and checkOutSentinel first require isBridgeOpen, then (chain 1) a caller with no code that is tx.origin, or (other chains) the admin or an auth operator. For each item they reject a signature byte string already used, then call _isSignedByValidator on an Ethereum signed-message hash of the item. _isSignedByValidator reads r, s and v from the bytes, calls ecrecover and returns signer == validator, where validator is a storage variable. On success transferTokensIn calls elves.setAccountBalance for the named owner, and checkOutSentinel calls elves.prismBridge(ids, sentinel, owner). setAddresses (onlyOwner: admin == msg.sender) writes both elves and validator; flipActiveStatus (onlyOwner) toggles isBridgeOpen. At the block, through the proxy: admin 0xe7af...85e5 (no code, nonce 748), validator 0x5a5f...26bb in slot 1 (no code, nonce 0), elves 0xa351...1e75, initialized true, isBridgeOpen false. The proxy's ProxyAdmin 0x7779...7901 is owned by the same admin account, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: _isSignedByValidator has none (lines 168-182).
- Ruled out: the old root issue (a key only an upgrade can replace): setAddresses replaces the validator, and its admin is a live account without code (nonce 748).
- Ruled out: a closed path: the bridge is closed at the block, but flipActiveStatus lets the live admin reopen it.
- Ruled out: an unused implementation: this is the proxy, initialized at the block, with its own admin and validator.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; no replay or recovery lead is in the dossier.
- Ruled out: a signature another party already relies on (rated): the admin can already void outstanding signatures without the validator migrating, by closing the bridge (closed at the block) or replacing the validator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
