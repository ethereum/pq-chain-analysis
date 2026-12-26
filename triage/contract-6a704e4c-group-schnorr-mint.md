---
id: contract-6a704e4c-group-schnorr-mint
format: 2
title: Bridged Monero token mints on a Schnorr key a quantum attacker could recover
status: candidate
severity: CRITICAL
justification: "A forged group signature mints without limit; the token and its registry cannot change, and minting is open."
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  name: "ZXMR"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a token whose mint checks a post-quantum signature, and move holders to it before they rely on this one.
evidence_level: source
checks:
- id: token
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: symbol()(string)
  is: zXMR
  says: the token's symbol is zXMR
  for: [what]
- id: decimals
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: decimals()(uint8)
  is: 12
  says: the token has 12 decimals, as Monero amounts do
  for: [what]
- id: registry
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: registry()(address)
  is: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  says: the token's registry is 0xa59b...2d36
  for: [evidence-2, notes]
- id: supply
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: totalSupply()(uint256)
  is: 0
  says: no zXMR exists at the block
  for: [notes]
- id: no-proxy
  storage: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, justification, action]
- id: no-upgrade
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: owner()
  absent: true
  says: the code has no owner function
  for: [justification, action]
- id: authorize-schnorr
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 81
  has: "if (!_schnorr(key, keccak256(abi.encode(block.chainid, address(this), slot, root)), r, s)) revert BadSignature();"
  says: authorize accepts a batch root only with a Schnorr signature by the slot's key
  for: [what, evidence-1]
- id: authorize-sets
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 82
  has: "authorized[slot][root] = true;"
  says: a signed root is marked authorized
  for: [what, evidence-1, notes]
- id: schnorr-ecrecover
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 126
  has: "address got = ecrecover(sp, 27, px, ep);"
  says: the Schnorr check is secp256k1 arithmetic done through one ecrecover
  for: [what, evidence-1]
- id: key-from-registry
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 77
  has: "bytes32 key = IRegistry(registry).slots(slot);"
  says: the signing key is the one the registry holds for the slot
  for: [what, evidence-2]
- id: claim-needs-root
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 88
  has: "if (!authorized[slot][root]) revert NotAuthorized();"
  says: claim mints only a leaf of an authorized root
  for: [what, evidence-3]
- id: claim-mints
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 92
  has: "_mint(leaf.recipient, uint256(leaf.amount) - leaf.fee);"
  says: claim mints to the recipient the leaf names
  for: [what, evidence-3]
- id: burn-to-monero
  source: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  file: ZXMR.sol
  line: 111
  has: "emit Burned(msg.sender, amount, fee, xmrAddress);"
  says: a burn names a Monero address, for the custody side to pay off this chain
  for: [notes]
- id: slot-bound-once
  source: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  file: CustodyRegistry.sol
  line: 57
  has: "if (current != bytes32(0)) revert SlotConflict();"
  says: the registry binds a slot's key once; a bound key cannot be replaced
  for: [evidence-2, notes]
- id: supply-zero
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: totalSupply()(uint256)
  is: 0
  says: no zXMR exists at the block, so no mint and no burn has happened
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize checks a Schnorr signature by the registry's slot key via ecrecover (ZXMR.sol 77, 81, 126); claim mints leaves of authorized roots (88, 92); no owner or upgrade"
  claims: "f84792dd02631d3ce2f3343ca4dd1e6f967b91858edd5cb4ca6bc3d7f31d70a3"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26,590,000 and the mint path is read from the verified source: authorize reads the slot's key from the registry, checks a Schnorr signature with one ecrecover, and claim mints only a leaf of an authorized root; the registry binds a key once and the token has no owner, proxy or upgrade. The undecided part is stated as a question, not as a claim: whether the custody nodes release XMR for a burn, which no chain read or source can show. The card is a candidate with that question sharpened and the searches recorded."
  claims: "01e6fc982137b95b98bb4d27686a54e4b82e8d3288fb4e2984cd2d5e698ba660"
related: []
---

## What happens

zXMR is a token for Monero. It mints only under a batch root that a custody cluster's Schnorr key signed, checked with secp256k1 arithmetic through ecrecover against the key its registry holds. A quantum attacker could recover that key from its public key and mint at will.

## Evidence

- [authorize](https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code) checks the cluster's Schnorr signature with secp256k1 arithmetic and ecrecover before it authorizes a batch root.
- The key comes from the token's [registry](https://etherscan.io/address/0xa59bc21366b4dd229353926f86f6a10c55212d36#code), which binds each slot's key once.
- [claim](https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code) mints only a leaf of an authorized root, to the recipient the leaf names.

## Reviewer notes

### Mechanism

Verified source (ZXMR.sol). authorize (75-85) reads the key bound to a slot in CustodyRegistry 0xa59b (line 77), folds the batch's leaves into a root and checks a Schnorr signature over (chain id, token, slot, root) with _schnorr (119-128): e = keccak(r, px, keccak(m)) mod n, then one ecrecover with px as r computes sG - eA and compares its address with r. A passing root is marked authorized (82). claim (87-95) mints a leaf of an authorized root to the recipient it names, once per deposit id. burn (105-112) destroys tokens and names a Monero address. With the secret behind a slot's key, anyone signs a root of their own leaves and mints. The registry binds a slot's key once (CustodyRegistry.sol 55-59), and the token has no owner, proxy or upgrade, so neither can switch the scheme. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does.

### Checks

- Header facts from tools/new_finding.py at block 26,590,000; the token is verified on Sourcify (exact match, 2026-12-09). The one DELEGATECALL byte is at offset 7,435 of 7,472, inside the metadata. No proxy slot, upgrade or owner function.
- The registry (CustodyRegistry, brought to Sourcify from Etherscan for this check): birth binds a slot's key once, signed by a quorum of the bonded roster with ecrecover; hop moves the roster. Linked by ZFIStaking 0xb993…b101: setZxmr at block 26,494,129; created at block 26,494,126 by 0x803b…bc6a.
- Not checked: which key ids the registry holds; key id 0 holds none. totalSupply is 0 and the token has no transfers, so no mint and no burn has happened.
- Searched for the Monero side (2026-12-11, for #1019): the three sources link nowhere; a GitHub repository search for zXMR, CustodyRegistry and Monero custody bridges returns no project of this deployment (the one zXMR repository is a design sketch for another chain); Blockscout has no project tag.

### History

- 2026-12-09: reported; created at block 26,494,126, after the study's snapshot (task #465).
- 2026-12-10: the mint path is read from the verified source for #960 by casparschwa (authorize and claim).
- 2026-12-11: for #1019 a non-Claude reader looked for the release rule off chain and found none; the entry stays a candidate on it.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.

### Questions

- Do the custody nodes release XMR on Monero for a burn of zXMR? If they do, a forged mint followed by a burn takes what the clusters hold for others. No check can show it: the token has no supply and no transfers, the sources carry no link to node software, and no public repository matches this deployment, so the release rule lives with the team. A payout per burn makes a forged mint a theft of the clusters' pooled XMR (HIGH or CRITICAL); a check on the nodes' side before paying makes the exposure smaller.
