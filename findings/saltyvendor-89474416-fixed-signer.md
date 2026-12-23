---
id: saltyvendor-89474416-fixed-signer
format: 2
title: SaltyVendor claims stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Claims stop for good if the signer''s account takes real code: the key is fixed and users cannot
  make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  name: SaltyVendor
  code: verified
  code_url: https://etherscan.io/address/0x89474416e9f6c10701228b10736a7b1d4372865c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new vendor with a replaceable signer before the signer's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: contracts/SaltyVendor.sol
  lines:
  - 37
  - 41
  has: keccak256(abi.encodePacked(sender)) .toEthSignedMessageHash() .recover(signature) == _signer
  says: the check hashes the caller's address with the signed-message prefix, recovers the ECDSA signer and compares
    it with _signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: contracts/SaltyVendor.sol
  lines:
  - 43
  - 50
  has: require(_verifySignature(msg.sender, _signature), "You are not on the whitelist");
  says: claim checks the signature against the caller's own address and reverts if it does not match
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: contracts/SaltyVendor.sol
  line: 47
  has: collection.mint(msg.sender, currentIdSchedule, 1, bytes(""));
  says: a passing claim mints one token from the collection to the caller
  for:
  - what
- id: collection
  call: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  fn: collection()(address)
  is: '0x00D98586F3af8E9652950F27E44694a880c39633'
  says: the collection the vendor mints from
  for:
  - what
- id: collname
  call: '0x00d98586f3af8e9652950f27e44694a880c39633'
  fn: name()(string)
  is: Saltyverse
  says: the collection is named Saltyverse
  for:
  - what
- id: fixed
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: contracts/SaltyVendor.sol
  lines:
  - 30
  - 34
  has: _signer = __signer;
  says: the constructor assigns the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: source-read
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: contracts/SaltyVendor.sol
  lines:
  - 18
  - 60
  has: function setIdSchedule(uint256 _currentIdSchedule) external
  says: 'the whole contract source (60 lines): _signer is assigned only in the constructor and read by getSigner'
  for:
  - evidence-2
  - what
- id: no-setter
  bytecode: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  has: '600255'
  absent: true
  says: the runtime code has no direct store to slot 2, where the signer is held
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  slot: '0x02'
  is: '0x0000000000000000000000007ede977ff15d67487e12d9dd0fb8c92b0c1fafaf'
  says: storage slot 2 holds the signer returned by getSigner
  for:
  - what
- id: no-proxy
  storage: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  fn: getSigner()(address)
  is: '0x7Ede977fF15D67487e12D9Dd0fB8c92B0C1fAfaF'
  says: the signer at the block is this account
  for:
  - evidence-3
- id: signer-code
  code: '0x7ede977ff15d67487e12d9dd0fb8c92b0c1fafaf'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x7ede977ff15d67487e12d9dd0fb8c92b0c1fafaf'
  is: 0
  says: the signer account has never sent a transaction; such a key is presumed live
  for:
  - action
  - evidence-3
- id: ecrecover
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: throw
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 90
  - 94
  has: _throwError(error);
  says: recover throws the error from tryRecover instead of returning an address
  for:
  - evidence-1
  - what
- id: revert
  source: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 35
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that returns no address reverts the call
  for:
  - evidence-1
  - what
- id: owner
  call: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  fn: owner()(address)
  is: '0x510F48Bd365EC58F58D7978a362F0aE2E3b7C953'
  says: the owner at the block
  for:
  - notes
- id: schedule
  call: '0x89474416e9f6c10701228b10736a7b1d4372865c'
  fn: currentIdSchedule()(uint256)
  is: 1
  says: the id schedule at the block is 1
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89474416, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SaltyVendor is a PQ-17 migration notice (INFORMATIONAL, liveness): claim mints on an ECDSA signature
    over msg.sender from _signer set in the constructor; no setter, no ERC-1271, not a proxy. Users send and cannot
    make the signer vouch, so unfixed third-party. Refuter agreed; I reworded one Reviewer-notes line to drop a
    wording-check word, and re-checked the card.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim mints on an ECDSA signature over msg.sender from the fixed _signer; users send and cannot make the signer vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "3531806cd46c1705a3af522ed063030167b6d24bb040db0ac8b25e5fd1cb00ee"
related: []
---

## What happens

SaltyVendor mints one Saltyverse NFT to a caller presenting its signer's ECDSA signature over that address. The signer is set in the constructor, with no way to replace it and no upgrade. If the signer's account takes real code, EIP-8151 makes claims revert; the user cannot make the signer vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x89474416e9f6c10701228b10736a7b1d4372865c#code): `claim` recovers an ECDSA signer over `msg.sender` and reverts unless it equals `_signer`.
- The [same source](https://etherscan.io/address/0x89474416e9f6c10701228b10736a7b1d4372865c#code): `_signer` is set only in the constructor; no function replaces it and the contract has no upgrade.
- The signer [account](https://etherscan.io/address/0x7Ede977fF15D67487e12D9Dd0fB8c92B0C1fAfaF) has no code and nonce 0 at the block; `getSigner()` returns it.

## Reviewer notes

### Mechanism

SaltyVendor._verifySignature (contracts/SaltyVendor.sol lines 37-41) hashes keccak256(abi.encodePacked(sender)), applies the EIP-191 signed-message prefix with OpenZeppelin ECDSA.toEthSignedMessageHash, calls ECDSA.recover and compares the result with the private _signer. ECDSA.recover (ECDSA.sol lines 90-94) calls tryRecover, which calls ecrecover (line 157) and reverts through _throwError with "ECDSA: invalid signature" when it returns address(0) (lines 158-160, 23-35). claim (lines 43-50) requires _verifySignature(msg.sender, _signature) and addressMinted[msg.sender] < currentIdSchedule, then calls collection.mint(msg.sender, currentIdSchedule, 1, "") on Saltyverse (0x00d98586f3af8e9652950f27e44694a880c39633). _signer is written only in the constructor (line 31, slot 2) and read by getSigner (line 53); no function writes it, and the contract is not a proxy and has no upgrade. Under EIP-8151, code at the signer makes ecrecover return nothing, so recover reverts and claim fails. The user sends claim and the signature is over msg.sender, so the signer's account never runs and cannot vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a function that replaces the signer: read all 60 lines of contracts/SaltyVendor.sol; _signer is written only at line 31 in the constructor and read at lines 40 and 53. The runtime code has three SSTOREs (slot 4, the addressMinted mapping, slot 0); none writes slot 2.
- Ruled out: setIdSchedule as a bypass: it raises only currentIdSchedule and has no access check, but claim still requires _verifySignature(msg.sender, _signature).
- Ruled out: an ERC-1271 path: none; _verifySignature compares only the ECDSA recovery with _signer.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is 0, upgradeTo(address) is absent, and no DELEGATECALL appears in the runtime code.
- Ruled out: the owner as a route to replace the signer: owner() is 0x510f48bd365ec58f58d7978a362f0ae2e3b7c953 (an EOA, nonce 290); the source has no owner-only function, and Ownable only moves ownership.
- Ruled out: a signer that is zero or dead at the block: getSigner() returns 0x7ede977ff15d67487e12d9dd0fb8c92b0c1fafaf (storage slot 2); its code is empty and its nonce is 0, so it is presumed live.
- Ruled out: whether a vouch covers the users: the amended vouch needs the signer's own code to run in the claim transaction; the user sends claim and the signature binds msg.sender, so the signer cannot vouch for the user (third-party).
- Ruled out: an EIP-7702 delegation at the signer: still recovers under the amended text; only real code breaks the check, and the signer holds no delegation at the block.
- Ruled out: activity and copies: the dossier holds no calls, recoveries or copies; the card claims no use or holdings.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
