---
id: yolostealthregistry-3a209b26-entry-by-own-signature-only
format: 2
title: Stealth keys whose accounts take real code can no longer be registered here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a spending key's own account moves to real code; entries already registered stay readable.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  name: YOLOStealthRegistry
  code: verified
  code_url: https://etherscan.io/address/0x3a209b266e79f5484fc80c5b33ad89df1b186ce8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register or update a spending key here before its account moves to real code, or register a fresh spending
  key.
evidence_level: source
checks:
- id: recover
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  line: 144
  has: address signer = ethSignedHash.recover(signature);
  says: registerStealthMetaAddress recovers the signer of the registration message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: expected
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 146
  - 147
  has: require(signer == expectedSigner, "Invalid proof-of-possession signature");
  says: the recovered signer must equal the address derived from the spending key given in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pubkey-addr
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 182
  - 183
  has: addr = address(uint160(uint256(hash)));
  says: the expected signer is the Ethereum address of the spending public key
  for:
  - evidence-1
  - justification
  - what
- id: oz-ecrecover
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: store
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 168
  - 173
  has: _registrantByKeyHash[keyHash] = msg.sender;
  says: after the check the spending and viewing keys are stored for the caller and the key hash
  for:
  - action
  - what
- id: update
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 149
  - 153
  has: existingRegistrant == address(0) || existingRegistrant == msg.sender,
  says: the same registrant may register the key again, through the same signature check
  for:
  - action
  - what
- id: getter
  source: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 214
  - 216
  has: return _metaAddressesByUser[user];
  says: reading a registered entry checks no signature
  for:
  - justification
- id: owner
  call: '0x3a209b266e79f5484fc80c5b33ad89df1b186ce8'
  fn: owner()(address)
  is: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
  says: the owner at the block is 0x9fbf3fde1669de4dfa529fbef979552edad7d26b
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3a209b26, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: YOLOStealthRegistry: a spending key is registered or updated only with its own ECDSA signature,
    and no direct call does the same, so the root issue is entry by own signature: PQ-21, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registering needs the spending key's own ECDSA signature and has no other path; stored entries stay readable: PQ-21, INFORMATIONAL."
  claims: "33431442df3aec1fb343fc3f71443a4cb1efa5fefe18c6fbdc6d110bb6e0fb2b"
related: []
---

## What happens

This registry records a user's stealth spending and viewing keys. Registering needs an ECDSA signature by the spending key, and the recovered address must be that key's own address. If that address takes real code, registering or updating that key fails; an EIP-7702 delegation keeps working.

## Evidence

- [registerStealthMetaAddress](https://etherscan.io/address/0x3a209b266e79f5484fc80c5b33ad89df1b186ce8#code) recovers the signer and requires it to equal the address of the spending key.

## Reviewer notes

### Mechanism

registerStealthMetaAddress (YOLOStealthRegistry.sol, lines 123-176) builds a message from the caller, both keys, the chain id and this address, recovers the signer with OpenZeppelin ECDSA.recover (a plain ecrecover, no ERC-1271 branch, ECDSA.sol line 148), and requires it to equal _pubKeyToAddress(spendingPubKey), the keccak address of the 64-byte key (lines 181-184). It then stores the keys under msg.sender and the key hash (lines 168-173). The same caller re-registering or updating a key (lines 149-153) passes the same signature check. Reads (getStealthMetaAddress, lines 214-216, and the key-hash lookups) return stored data and check no signature, so entries already registered are unaffected. Under EIP-8151 a spending key whose address holds real code recovers nothing, so that key can no longer be registered or updated. Under the amended text that account can vouch for its signature in the transaction. The owner (a Safe at 0x9fbf...d26b) can only set authorized emitters and transfer ownership; it cannot register keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct registration without a signature: no other function writes _registrantByKeyHash or _metaAddressesByUser (lines 104-116, 173, 304-316 only touch emitters, owner and labels).
- Ruled out: an ERC-1271 path for a spending key with code: ECDSA.recover has none (ECDSA.sol line 148).
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover call that forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later: the signature is checked only in the registering call itself; reads never recheck it.
- Ruled out: the row's old root issue (a signed shortcut beside a direct call): no direct call registers a key, so this is entry by the key's own signature.
- Ruled out: whether anyone has registered here: the contract was deployed at block 24,088,018 and event logs over that range could not be read, so activity is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
