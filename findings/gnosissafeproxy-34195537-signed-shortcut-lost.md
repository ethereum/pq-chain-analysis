---
id: gnosissafeproxy-34195537-signed-shortcut-lost
format: 2
title: A Safe owner's off-chain signature stops counting once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner's account takes real code; a delegation still signs, and on-chain
  approvals remain.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3419553762343818e424143b63b2385658f67d2b'
  name: GnosisSafeProxy
  code: verified
  code_url: https://etherscan.io/address/0x9fa3e93531c85d61fd76e80020d4565b134d26ba#code
  proxy_of: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Choose how an owner keeps approving before its account takes real code: send its Safe transactions itself
  or approve hashes first.'
evidence_level: source
checks:
- id: singleton
  storage: '0x3419553762343818e424143b63b2385658f67d2b'
  slot: '0'
  is: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  says: the proxy's first storage slot holds the address of the code it runs
  for:
  - proxy_of
- id: version
  call: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  fn: VERSION()(string)
  is: 1.3.0
  says: the singleton this Safe runs reports version 1.3.0
  for:
  - notes
- id: threshold
  call: '0x3419553762343818e424143b63b2385658f67d2b'
  fn: getThreshold()(uint256)
  is: 3
  says: three owner signatures are required
  for:
  - what
- id: owners
  call: '0x3419553762343818e424143b63b2385658f67d2b'
  fn: getOwners()(address[])
  is:
  - '0x0b7cc81d83f299a6b6f5e82ccce8b213a8f70e6a'
  - '0xad60ab0296f2b4b2165ccefb664d3812d861cbe5'
  - '0xddfc422fb1bbde85c8e4af82b057cad66bbb603b'
  - '0x52c904abc83fd537a508f56fc6f3d723ff5403e1'
  - '0xd534b9530425e9f32b7281f4ffcca97203a182ad'
  - '0xf636bde8d51221e2a83a8c30329c296f80bddfe7'
  says: 'the stored owner set: six addresses the code matches signatures against'
  for:
  - what
- id: owner1
  code: '0x0b7cc81d83f299a6b6f5e82ccce8b213a8f70e6a'
  is: empty
  says: owner 1 of the stored set holds no code
  for:
  - what
- id: owner2
  code: '0xad60ab0296f2b4b2165ccefb664d3812d861cbe5'
  is: empty
  says: owner 2 of the stored set holds no code
  for:
  - what
- id: owner3
  code: '0xddfc422fb1bbde85c8e4af82b057cad66bbb603b'
  is: empty
  says: owner 3 of the stored set holds no code
  for:
  - what
- id: owner4
  code: '0x52c904abc83fd537a508f56fc6f3d723ff5403e1'
  is: empty
  says: owner 4 of the stored set holds no code
  for:
  - what
- id: owner5
  code: '0xd534b9530425e9f32b7281f4ffcca97203a182ad'
  is: empty
  says: owner 5 of the stored set holds no code
  for:
  - what
- id: owner6
  code: '0xf636bde8d51221e2a83a8c30329c296f80bddfe7'
  is: empty
  says: owner 6 of the stored set holds no code
  for:
  - what
- id: nonce
  call: '0x3419553762343818e424143b63b2385658f67d2b'
  fn: nonce()(uint256)
  is: 2530
  says: 2,530 transactions have been executed through this Safe
  for:
  - what
- id: recovery
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: a plain owner signature is recovered with ecrecover from the transaction hash
  for:
  - evidence-1
  - justification
  - what
- id: ownermatch
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: the recovered address must be in the stored owner set, else the transaction reverts
  for:
  - evidence-1
  - what
- id: senderapproved
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/GnosisSafe.sol
  line: 291
  has: msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0
  says: an approved-hash signature counts when the owner sends the transaction itself or approved the hash earlier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvehash
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/GnosisSafe.sol
  lines:
  - 333
  - 336
  has: require(owners[msg.sender] != address(0), "GS030");
  says: approveHash marks the caller's hash approved; the caller only has to be an owner
  for:
  - action
  - evidence-2
  - what
- id: execsig
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: the signatures are checked in the same call that executes the transaction
  for:
  - notes
- id: legacy
  selector: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  fn: isValidSignature(bytes,bytes)
  says: the singleton asks owner contracts through the legacy validator interface
  for:
  - notes
- id: final1271
  selector: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from this singleton
  for:
  - notes
- id: allgas
  bytecode: '0x3419553762343818e424143b63b2385658f67d2b'
  has: 5af4
  says: the proxy's delegatecall forwards all its gas
  for:
  - notes
- id: swapowner
  source: '0x9fa3e93531c85d61fd76e80020d4565b134d26ba'
  file: contracts/base/OwnerManager.sol
  line: 94
  has: function swapOwner(
  says: the owners can replace an owner key by their own transaction
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34195537, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Safe 1.3.0 3-of-6 multisig (verified singleton behind its own proxy; all six owners plain keys,
    2,530 transactions at the block — the census''s 2,582 was wrong, its 3-of-6 and slot-0 singleton right). Re-rooted
    from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19), INFORMATIONAL, no unfixed reason, per AUTHOR.md''s
    Safe guidance: an owner whose account takes real code loses only its off-chain ECDSA signature — it still approves
    by sending the Safe transaction itself (the v=1 sender path needs no recovery) or by approveHash, and the amended
    text lets its own code vouch when it runs first. The 1.3.0 singleton asks owner contracts only through the legacy
    validator selector, so the PQ-12 wallet-owner-keys lead (six forgeable owner keys) is a separate row, which
    the card notes. The author''s draft was accepted; the refuter agreed after re-reading the singleton''s recovery,
    sender and approveHash paths. The model check accepted.'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the verified 1.3.0 singleton recovers each owner signature and requires three of the six stored owners, counts a sender-owner and an approved-hash owner without recovery, the legacy validator selector is present and the final one absent, the Safe's nonce and threshold read as stated, all six owners are code-less, and the sender/approveHash paths support the covered reading with no unfixed"
  claims: "7cb60765ac0f3ef51618d8db6b20b6ec69a5c339ff9a9d6011ac0aa6113039fc"
related: []
---

## What happens

A transaction of this Safe needs signatures from three of its six owners, all plain keys today. 2,530 transactions have gone through it. An owner whose account takes real code stops counting until it sends a Safe transaction itself or approves its hash first; an EIP-7702 delegation keeps signing.

## Evidence

- The [verified code](https://etherscan.io/address/0x9fa3e93531c85d61fd76e80020d4565b134d26ba#code) recovers each plain owner signature and requires it to be in the stored owner list.
- The [same code](https://etherscan.io/address/0x9fa3e93531c85d61fd76e80020d4565b134d26ba#code) counts an owner that sends the transaction itself and accepts a hash the owner approved in advance.

## Reviewer notes

### Mechanism

execTransaction (GnosisSafe.sol line 111) increments the nonce and calls checkSignatures with the transaction's hash (line 145). checkNSignatures loops over 65-byte signatures (line 255): v=0 is a contract signature, asked through the legacy isValidSignature(bytes,bytes) with magic 0x20c13b0b (line 285); the final ERC-1271 selector 0x1626ba7e is absent from this singleton. v=1 is an approved hash, valid when the sender is that owner or it approved the hash earlier (line 291). Otherwise the signature is recovered with ecrecover(dataHash, v, r, s) (line 299; the eth_sign branch at line 295 recovers too), and line 301 reverts (GS026) unless the recovered address is in the stored owners mapping. The proxy is 124 bytes, answers masterCopy() and delegates every call with all its gas to the singleton in slot 0, 0x9fa3e93531c85d61fd76e80020d4565b134d26ba (VERSION 1.3.0). At the block the Safe has six owners, all without code, threshold 3, nonce 2,530. Under the amended EIP-8151 an owner whose account takes real code keeps every path: sending the Safe transaction itself passes line 291 with no recovery at all (msg.sender == currentOwner), and its own code runs first there, so it can also vouch for its plain signature; approveHash (lines 333-337) needs only owners[msg.sender]. The lead's batch-D ruling of 2026-12-20 (#3673) confirms a holder can bundle its own Safe transaction and vouch. OwnerManager.swapOwner (line 94) can also replace an owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path is in use for today's owners: getOwners returns six addresses and each holds no code at the block, so every signature today takes the ecrecover branch.
- Ruled out: The old root issue (rotate the key before migrating) does not fit: the owner need not rotate, because it still approves by sending the transaction itself (line 291 passes for the sender) or by approving the hash first, which is the signed-shortcut notice.
- Ruled out: Not a gas finding: the proxy forwards all gas, Solidity's ecrecover sets no fixed gas, and a Safe transaction's gas limit is estimated at send time, so nothing fails on activation day with nobody migrating.
- Ruled out: Not a re-checked signature: checkSignatures runs in the same call that executes the transaction, not after another party has relied on the signatures.
- Ruled out: The row's old note read the nonce as 2,582; the call at the block reads 2,530. Its 3-of-6 count and the singleton address in slot 0 were right.
- Ruled out: A quantum-exposure card for the owner keys themselves (a wallet's owner keys a quantum computer could forge) is a separate root issue of this wallet, not part of this notice.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
