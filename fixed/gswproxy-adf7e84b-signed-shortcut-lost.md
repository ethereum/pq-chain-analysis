---
id: gswproxy-adf7e84b-signed-shortcut-lost
format: 2
title: GaslessSmartWallet owner loses relayed casts if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call cast directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  name: GSWProxy
  code: verified
  code_url: https://etherscan.io/address/0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88#code
  proxy_of: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  copies: 2
  family: 1b95592eed6e2c2ec9eabc66b899cbef
  upgradeable: 'yes'
  admin: '0x910e413dbf3f6276fe8213ff656726bdc142e08e'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send casts directly from the owner's account instead of relayed signatures once that account takes real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  slot: '0x0'
  is: '0x000000000000000000000000e52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  says: slot 0 holds the logic address the proxy delegates to
  for:
  - proxy_of
  - what
- id: proxy-src
  source: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  file: contracts/GSWProxy.sol
  line: 59
  has: let result := delegatecall(gas(), gswImpl_, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: recover
  source: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  file: contracts/GSW/GaslessSmartWallet.sol
  lines:
  - 270
  - 274
  has: return recoveredSigner_ == owner;
  says: a signature counts only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: auth-src
  source: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  file: contracts/GSW/GaslessSmartWallet.sol
  line: 141
  has: if (msg.sender != owner && isSenderForwarder_ != true) {
  says: cast accepts the owner or the forwarder as caller
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: fwd-src
  source: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  file: contracts/GSW/GaslessSmartWallet.sol
  lines:
  - 151
  - 156
  has: if (!_verifySig(digest_, signature_)) {
  says: only a cast through the forwarder checks the signature
  for:
  - evidence-1
  - justification
  - what
- id: upg-src
  source: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  file: contracts/GSW/SelfUpgradeable.sol
  lines:
  - 27
  - 31
  has: _gswImpl = gswImpl_;
  says: upgradeTo, callable by the wallet itself, replaces the logic with a registry-listed version
  for:
  - upgradeable
  - what
- id: no1271
  selector: '0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: owner
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  fn: owner()(address)
  is: '0x910E413DBF3F6276Fe8213fF656726bDc142E08E'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x910e413dbf3f6276fe8213ff656726bdc142e08e'
  is: delegation
  target: '0x4049d89f5c83a76aff4a1ddffc504da5e0597bff'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - justification
- id: owner-nonce
  nonce: '0x910e413dbf3f6276fe8213ff656726bdc142e08e'
  min: 812
  says: the owner's key has sent transactions
  for:
  - notes
- id: fwd
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  fn: gswForwarder()(address)
  is: '0x52f30c01795e84e5c12fa29345f1274d517FB865'
  says: the forwarder allowed to relay signed casts
  for:
  - evidence-2
- id: gswnonce
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  fn: gswNonce()(uint256)
  is: '1'
  says: one cast has run on this wallet
  for:
  - evidence-2
- id: fwd-tx
  tx: '0x8039c14a2f71671b8f232003a82bf408c91fdf170d49e2aceb445cc628d3ac4f'
  to: '0x52f30c01795e84e5c12fa29345f1274d517fb865'
  ok: true
  says: a relayer sent a signed cast for this wallet through the forwarder
  for:
  - evidence-2
- id: cast-owner
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  data: '0x5e315de400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x910e413dbf3f6276fe8213ff656726bdc142e08e'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: the owner runs a cast directly with no signature and it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cast-other
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  data: '0x5e315de400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf3ad1e9b'
  says: another caller is refused (GaslessSmartWallet__Unauthorized)
  for:
  - evidence-1
- id: upg-owner
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  data: '0x5e315de400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000adf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000e52a6bb1ef848508bf3033a30a7e39ade60e4c880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x910e413dbf3f6276fe8213ff656726bdc142e08e'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: a direct cast from the owner that calls upgradeTo on the wallet succeeds
  for:
  - action
  - upgradeable
  - what
- id: init
  call: '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  is: '5000000000000000'
  says: the wallet holds 0.005 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xadf7e84b14c0baf0dd23a3a1f15c3fb28c5d665d'
  is: '1999000'
  says: the wallet holds 1.999 USDC
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-adf7e84b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The GaslessSmartWallet family''s parent (logic 0xe52a6bb1 in slot 0): casts relayed by the forwarder
    need the owner''s ECDSA signature, but the owner can call cast directly with no signature, for ordinary actions
    and upgrades alike. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). The owner
    holds an EIP-7702 delegation; the wallet holds 0.005 ETH and about 2 USDC; gswNonce 1. The refuter agrees; no
    correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the ECDSA recovery of the owner for relayed casts, the owner direct cast path (including upgrades), the stored owner and its EIP-7702 delegation. PQ-19 at INFORMATIONAL fits."
  claims: "417fcb573716649cd64b7de7a73bada3b89074ac6eb4c14cb2370d836b6cd928"
related: []
---

## What happens

This wallet runs casts that its owner signs with ECDSA and a relayer forwards; the owner can also call cast directly, which needs no signature and can upgrade the wallet. If the owner's account takes real code, relayed casts stop; an EIP-7702 delegation keeps working.

## Evidence

- [cast and _verifySig](https://etherscan.io/address/0xe52a6bb1ef848508bf3033a30a7e39ade60e4c88#code) accept the owner as caller, or the forwarder with a signature that ECDSA recovers to the owner.
- The wallet's [one relayed cast](https://etherscan.io/tx/0x8039c14a2f71671b8f232003a82bf408c91fdf170d49e2aceb445cc628d3ac4f) went through the forwarder.

## Reviewer notes

### Mechanism

The address is a GSWProxy that delegates every call to the logic address kept in storage slot 0, GaslessSmartWallet 0xe52a6bb1. cast (lines 129-199) accepts msg.sender == owner, or the forwarder 0x52f30c01 (line 141); only on the forwarder route does it check the signature (lines 151-156): _verifySig (lines 270-274) compares OpenZeppelin ECDSA.recover of the EIP-712 digest with the stored owner. ECDSA.recover calls ecrecover with no fixed gas and the code has no ERC-1271 path. owner is written only by initialize (lines 86-95), which reverts as already initialized. upgradeTo and upgradeToAndCall (SelfUpgradeable, lines 27-56) accept only the wallet itself, which the owner reaches by a direct cast; the new logic must be a version the registry lists. The owner 0x910e...e08e holds an EIP-7702 delegation and has sent 812 transactions; it still recovers under EIP-8151. If it takes real code instead, the forwarder route fails, while a direct cast from the owner still runs every action and the upgrade, so only the gasless signed route is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act and the upgrade by calling cast directly, so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the logic has no isValidSignature selector, and _verifySig asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas (OpenZeppelin ECDSA calls ecrecover directly); the dossier lists no replays.
- Ruled out: an unused address: gswNonce is 1 and the wallet holds 0.005 ETH and about 2 USDC; the logic address 0xe52a6bb1 itself has no owner and is a separate row; the family's other copy is judged on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
