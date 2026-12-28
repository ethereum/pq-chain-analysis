---
id: bridge-10248cd8-owner-key
format: 2
title: Bridge pays deposits out on its owner key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging the owner key drains deposits; its owner can hand ownership to a post-quantum contract by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x10248cd8ced4341af27695f7d5fc7b66371a43f6"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x012116f5156da0adc1b677d6bd4563e041627ba0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract with a post-quantum check that lends it, per release, to a fresh key whose code it checks; then move users."
evidence_level: source
checks:
- id: release
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: contracts/Bridge.sol
  lines:
  - 64
  - 68
  has: require(signedByOwner(hash, signature), "invalid signature");
  says: release requires the owner's signature before it transfers the tokens
  for:
  - what
  - evidence-2
- id: recover
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: contracts/Bridge.sol
  line: 76
  has: return hash.recover(signature) == owner();
  says: the signature is recovered with ECDSA and compared with the stored owner
  for:
  - what
  - evidence-1
  - justification
- id: transfer
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner by a direct call
  for:
  - what
  - evidence-2
  - action
- id: owner
  call: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  fn: owner()(address)
  is: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
  says: the owner whose key signs releases
  for:
  - what
  - notes
- id: owner-eoa
  code: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: dep
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: Bridge.sol
  line: 68
  has: token.transfer(to, amount);
  says: a signed release pays the tokens out to the named recipient
  for:
  - what
  - evidence-2
- id: no-upgrade
  selector: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: release-weth
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: contracts/Bridge.sol
  line: 43
  has: function releaseWETH(
  says: releaseWETH is the entry that unwraps and sends ETH
  for:
  - evidence-3
  - what
- id: weth-zero
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  is: 0
  says: The bridge holds 0 WETH at the block
  for:
  - what
  - notes
- id: held-renbtc
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  is: 1000
  says: The bridge holds 0.00001 renBTC at the block
  for:
  - what
  - notes
- id: owner-route-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/d6ab8e53be165e2df5226bf27f42c91712ebbc42/owner-check-bridges/README.md'
  says: 'fork run at the block: a fresh key, made owner for one EIP-7702 transaction by a stand-in PQ contract, pays 1,000 renBTC; controls refused'
  for: [justification, action, notes]
- id: delegation-guard-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/f5aadfad5476addceb362704622b84c794d8abc0/delegation-swap/README.md'
  says: 'runs on three other route contracts: a forger who swaps the delegated code wins, unless the new owner checks that code'
  for: [action, notes]
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de, GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol has only release (68) and releaseWETH (51) as exits, both gated by signedByOwner (76) with no other owner withdraw, pause or timed path; cited lines and amounts match."
  claims: "1e1a86f2dbb1f9a880946d59fed030650f58a5726e851aef222bce52850a08ce"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: the owner (EOA, nonce 6) can hand ownership to a PQ-checked contract by a direct call, and the cited fork run shows a fresh key pay a release and hand ownership back."
  claims: "7edf1720a4709cee588ad9a85fe5253b8665cc529983a6a8746081d0778b0d7e"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows by the one-time-signer route; the action's code-hash guard on the fresh key is shown here by my fork run (swap wins without it, is refused with it); impersonation is stated."
  claims: "838f9cfb5bd44f482406cbc96a2ddacd713e34f9c38c73a2032d27fae8b270e7"
related: []
---

## What happens

The bridge pays deposited tokens or ETH out only against its owner's ECDSA signature, which the caller supplies. It holds no ETH or WETH now and 0.00001 renBTC; other tokens are not read. Forging the owner key drains whatever is deposited.

## Evidence

- [release](https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code) marks the foreign deposit id used and pays out on signedByOwner.
- [signedByOwner](https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code) recovers the signature and compares it with owner() only.
- [releaseWETH](https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code) unwraps and sends ETH the same way.

## Reviewer notes

### Mechanism

release (Bridge.sol 55-69) marks the foreign transaction id used, hashes token, caller, amount, id and the bridge, and requires signedByOwner (71-77), which compares hash.recover(signature) with owner(); then it pays the tokens to the named recipient (68). releaseWETH (43-53) unwraps and sends ETH the same way (51). transferOwnership installs another owner by a direct call, which the route below uses. At block 26,600,000 the bridge holds no WETH (and no ETH); its holdings of other tokens were not read. The code is immutable: no proxy, no upgrade selector. The pool's only exit is owner-signed releases. Rated MEDIUM (exposure rubric, step 3, by the one-time-signer route, the owner, 2026-12-27): transferOwnership is gated on the caller, so the owner can hand ownership to a contract with its own post-quantum check. For each release that contract first checks the fresh key's code hash (0xef0100 plus the approved code's address), then passes ownership to it in one EIP-7702 transaction, whose code signs the release and hands ownership back; no recoverable key stays owner. The fix is that handover plus a new bridge users move to.

### Checks

- eth_getCode at block 26,600,000: 5,039 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x012116f5156da0adc1b677d6bd4563e041627ba0
- Sourcify/Blockscout for 0x10248cd8ced4341af27695f7d5fc7b66371a43f6: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds about $0 (no ETH, no WETH) at block 26,600,000; other tokens it may hold were not read; tokens deposited later are exposed the same way.
- Without that check, a forger who recovers the fresh key while the transaction is pending can swap its code and pay out first; the check was run on three other contracts, not here.
- The run sent the first handover by impersonating the owner.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-27: #5477: CRITICAL to MEDIUM at step 3 by the one-time-signer route (the owner, 2026-12-27): ownership changes by a call gated on the caller, and a fork run shows the route paying a release.
- 2026-12-27: #5477: the route names the code-hash check on the fresh key before ownership moves; MEDIUM stands.
