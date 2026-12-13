---
id: contract-00078dc2-signed-shortcut-lost
format: 2
title: Catapultar account owner loses signed batches if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still approve batches by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  name: "Catapultar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc#code
  proxy_of: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  copies: 1699
  family: "0x71b9de042379ddde8f9034f85dacdcd0a69a176664661dc63d9e17e7f54fa708"
  upgradeable: "no"
  admin: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Approve batches with setSignature directly, make the owner's new code answer ERC-1271, or transfer ownership
  first.
evidence_level: source
checks:
- id: clone
  bytecode: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  has: "73d57deeeabb0d4dd2c8421db036ac2225e54cd9cc5af4"
  says: the account is a clone that delegates every call to the Catapultar implementation
  for: [proxy_of, name, what]
- id: name-src
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  line: 55
  has: "contract Catapultar is ERC7821LIFI, EIP712, BitmapNonce, KeyedOwnable, Initializable, UUPSUpgradeable {"
  says: the implementation is Catapultar
  for: [name]
- id: up-slot
  storage: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0"
  says: the account's EIP-1967 implementation slot is empty
  for: [upgradeable]
- id: up-call
  call: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  fn: upgradeable()(bool)
  is: false
  says: the account reports itself not upgradeable
  for: [upgradeable]
- id: up-src
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  line: 199
  has: "if (_notUpgradeable()) revert NotUpgradeable();"
  says: an upgrade is refused while the implementation slot is empty
  for: [upgradeable]
- id: owner-slot
  storage: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  slot: "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927"
  is: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
  says: the stored owner key is the address 0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7
  for: [what, evidence-1]
- id: key-type
  call: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  fn: publicKeyType()(uint8)
  is: 0
  says: the owner key is of the ECDSA-or-contract type, so the account is initialized with an address owner
  for: [what, evidence-1]
- id: owner-code
  code: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
  is: 5
  says: the owner has nonce 5
  for: [notes]
- id: exec-src
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/libs/ERC7821LIFI.sol
  line: 90
  has: "if (!_validateOpData(mode, calls, opData)) revert InvalidOpData();"
  says: execute runs a batch only if its opData validates
  for: [what]
- id: opdata-sig
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  line: 242
  has: "return _validateSignature(digest, opData[0x20:]);"
  says: the opData carries the owner's signature over the batch
  for: [what, evidence-1]
- id: opdata-approved
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  line: 229
  has: "if (opdataLength32 && approvedDigest[callTypeHash] == DigestApproval.Call) return true;"
  says: a batch the owner approved beforehand runs with no signature
  for: [what, evidence-2, justification, action]
- id: msg-sig
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  lines: [135, 141]
  has: "bool isValid = _validateSignature(digest, signature);"
  says: isValidSignature answers for the account from the same owner check, or from an approved message
  for: [what]
- id: ecdsa-len
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/libs/KeyedOwnable.sol
  lines: [244, 246]
  has: "return SignatureCheckerLib.isValidSignatureNowCalldata(account, digest, signature);"
  says: a 64- or 65-byte signature is checked against the stored owner address
  for: [what, evidence-1]
- id: checker-code
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 90
  has: "if iszero(extcodesize(signer)) {"
  says: ecrecover runs only for an owner with no code
  for: [what, evidence-1]
- id: checker-1271
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 118
  has: "isValid := staticcall(gas(), signer, m, add(signature.length, 0x64), d, 0x20)"
  says: an owner with code is asked through ERC-1271 with the full signature and all the gas
  for: [what, evidence-1, action]
- id: setsig-src
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/Catapultar.sol
  line: 115
  has: "if (!ownerOrSelf() && _getInitializedVersion() != 0) revert Unauthorized();"
  says: setSignature is open to the owner or the account itself
  for: [evidence-2, action]
- id: caller-owner
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/libs/KeyedOwnable.sol
  line: 125
  has: "v := eq(caller(), sload(_OWNER_SLOT))"
  says: the owner is recognised as the caller, with no signature
  for: [evidence-2, justification]
- id: setsig-owner
  call: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  data: "0x873c58a800000000000000000000000000000000000000000000000000000000000000ee0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
  is: "0x"
  says: the owner can call setSignature directly to approve a batch
  for: [evidence-2, justification, action]
- id: setsig-other
  call: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  data: "0x873c58a800000000000000000000000000000000000000000000000000000000000000ee0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: another address cannot
  for: [notes]
- id: transfer-src
  source: "0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc"
  file: src/libs/KeyedOwnable.sol
  lines: [218, 220]
  has: "function transferOwnership( address newOwner ) public payable onlyOwnerOrSelf {"
  says: the owner can name a new owner
  for: [evidence-2, action]
- id: transfer-owner
  call: "0x00078dc29c3db3d02e792fe1aee84dc3f0ee4fd5"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x6f9d9716bb2b6f22b313ec5459fcf832a08d3aa7"
  is: "0x"
  says: the owner can call transferOwnership directly
  for: [evidence-2, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner check by ECDSA or ERC-1271 (KeyedOwnable 244-246, SignatureCheckerLib 90/118) and setSignature by direct owner call (line 115) re-run ok on the node."
  claims: "73b57153ab6d726f6fd287955607c68f6509b25bf344aff8ab465da8982c4fd0"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xd57deeea, verified on Sourcify or Blockscout (#1114)"
  claims: "afb83cb0b20f46efa67efb4dbcac2e40caa2bfbc7e0bfe6f09aa9e5331c29a10"
related: []
---

## What happens

This Catapultar account runs a batch, or signs a message, when its owner signs: by ECDSA while the owner has no code,
through ERC-1271 once it has. If the owner's account takes real code that answers no ERC-1271, signed batches stop;
the owner can still approve them by direct call.

## Evidence

- [_validateSignature](https://eth.blockscout.com/address/0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc?tab=contract) checks the owner's signature by ecrecover if the owner has no code, else through ERC-1271.
- [setSignature](https://eth.blockscout.com/address/0xd57deeeabb0d4dd2c8421db036ac2225e54cd9cc?tab=contract) lets the owner approve a batch or a message by direct call; transferOwnership names a new owner.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to Catapultar 0.1.0 `0xd57deeea` (LI.FI), verified on Blockscout. Its
owner key is an address (key type 0) stored at the owner slot: `0x6f9d9716`, no code, nonce 5. execute (ERC-7821)
runs a batch only when _validateOpData passes (ERC7821LIFI.sol line 90): a self-call, a batch the owner approved with
setSignature (Catapultar.sol line 229), or the owner's signature over the batch (line 242). isValidSignature uses the
same check, or a message approved with setSignature (lines 135-141). _validateSignature sends a 64- or 65-byte
signature to Solady's SignatureCheckerLib (KeyedOwnable.sol lines 244-246), which runs ecrecover only when the owner
has no code (line 90) and otherwise asks the owner through ERC-1271 with the full signature and all the gas (line
118). Under EIP-8151 an owner with real code recovers nothing, so its signatures count only if that code answers
ERC-1271. setSignature, transferOwnership and invalidateUnorderedNonces accept the owner as caller (line 125), so the
owner keeps every act: it approves the batch directly and anyone then runs it with a 32-byte opData.

### Checks

- Header facts at block 26,590,000; 1,699 accounts of the post-snapshot proxy rows (#524) run this clone code, none
  holding priced value; this is the family's first row, an initialized account. Copies may hold P-256 or WebAuthn
  owner keys, which never reach ecrecover; this card is about address owners.
- The clone has an empty EIP-1967 slot and upgradeable() is false, so _authorizeUpgrade refuses any upgrade.
- Ruled out: a fixed gas: the recovery and the ERC-1271 call both get gas().
- Ruled out: a signature someone else relies on later: the batch's signature is checked in the call that runs it.
- Ruled out: a locked account: the owner's direct setSignature and transferOwnership succeed at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #553, family F1 of the post-snapshot proxy rows).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
