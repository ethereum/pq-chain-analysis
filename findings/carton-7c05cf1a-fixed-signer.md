---
id: carton-7c05cf1a-fixed-signer
format: 2
title: Carton claims stop if the box key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the box key's account takes real code; claimers submit the claim and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  name: Carton
  code: verified
  code_url: https://etherscan.io/address/0x7c05cf1a1608ee23652014fb12cb614f3325cfb5#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Ask the box key holder to let claimers claim, or claim its boxes and move the tokens, before its account
  takes real code.
evidence_level: source
checks:
- id: fill-owner
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 49
  - 50
  has: address _tokenOwner = YaytsoInterface.ownerOf(_tokenId); require(_tokenOwner == _key, "KEY_MUST_BE_OWNER");
  says: fillBox requires the named key to be the token's owner
  for:
  - what
- id: fill-approved
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 51
  - 54
  has: require( YaytsoInterface.getApproved(_tokenId) == address(this), "CARTON_MUST_BE_APPROVED" );
  says: fillBox requires the token owner to have approved Carton
  for:
  - what
- id: fill-lock
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  line: 48
  has: require(_box.locked == false, "BOX_IS_LOCKED");
  says: fillBox runs only while the box is unlocked
  for:
  - action
  - evidence-1
  - what
- id: fill-key
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 55
  - 59
  has: _box.locked = true; _box.nonce += 1; idToKey[_boxId] = _key; Boxes[_boxId] = _box; boxIdToTokenId[_boxId]
    = _tokenId;
  says: fillBox locks the box, increments the nonce and stores the key and token
  for:
  - evidence-1
  - what
- id: hash
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 63
  - 69
  has: return keccak256(abi.encodePacked(_id, _nonce));
  says: the signed message is the box id and nonce
  for:
  - what
- id: verify
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  line: 81
  has: return ECDSA.recover(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered address with the given signer
  for:
  - evidence-1
  - what
- id: claim-guards
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 89
  - 93
  has: Box memory _box = Boxes[_boxId]; require(_nonce == _box.nonce, "NONCE_MISMATCH"); require(_box.locked ==
    true, "BOX_NOT_LOCKED"); address _key = idToKey[_boxId]; require(verify(_key, _boxId, _nonce, signature), "INVALID_CLAIM");
  says: claimYaytso checks the nonce, the lock and the key's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-pay
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 94
  - 97
  has: uint256 _yaytsoId = boxIdToTokenId[_boxId]; address _yaytsoOwner = YaytsoInterface.ownerOf(_yaytsoId); require(_yaytsoOwner
    == _key, "SIGNATURE_NOT_OWNER"); YaytsoInterface.transferFrom(_key, msg.sender, _yaytsoId);
  says: claimYaytso sends the token from the key to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-unlock
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: contracts/Carton.sol
  lines:
  - 98
  - 100
  has: _box.locked = false; boxIdToTokenId[_boxId] = 0; Boxes[_boxId] = _box;
  says: claimYaytso unlocks the box only after the signature check
  for:
  - action
  - what
- id: ecdsa-recover
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a zero recovered address makes ECDSA.recover revert
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
- id: no-owner
  selector: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: owner()
  absent: true
  says: the runtime code has no owner function
  for:
  - admin
- id: no-admin
  selector: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: admin()
  absent: true
  says: the runtime code has no admin function
  for:
  - admin
- id: no-upgrade
  selector: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - admin
- id: box1
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: Boxes(uint256)(uint256,bytes32,bytes32,bool,bool,uint256)
  args:
  - 1
  is:
  - 1
  - '0x33342e3034333437323138303637333838000000000000000000000000000000'
  - '0x2d3131382e323338303338353138313034343500000000000000000000000000'
  - true
  - true
  - 2
  says: box 1 is created, locked and at nonce 2
  for:
  - action
  - evidence-2
  - what
- id: key1
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: idToKey(uint256)(address)
  args:
  - 1
  is: '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  says: box 1's key is 0x64Cd8c5207A69916232Bda691aC52Bc3326D80AE
  for:
  - action
  - evidence-2
  - what
- id: token1
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: boxIdToTokenId(uint256)(uint256)
  args:
  - 1
  is: 4
  says: box 1 holds token 4
  for:
  - evidence-2
  - what
- id: owner4
  call: '0x155b65c62e2bf8214d1e3f60854df761b9aa92b3'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  says: the key owns token 4 at the block
  for:
  - action
  - evidence-2
  - what
- id: approved4
  call: '0x155b65c62e2bf8214d1e3f60854df761b9aa92b3'
  fn: getApproved(uint256)(address)
  args:
  - 4
  is: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  says: Carton is approved to move token 4
  for:
  - what
- id: key-code
  code: '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  is: empty
  says: the key's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: key-nonce
  nonce: '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  is: 408
  says: the key's account has sent 408 transactions
  for:
  - evidence-2
- id: verify-ours
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: verify(address,uint256,uint256,bytes)(bool)
  args:
  - '0xe5eca6716433ae1f2ea2b8f0f834cc8d1e05031d'
  - 1
  - 2
  - '0xe0997dcbea424e260a23a433e4a663864437d943bce6f9481156ec19c011f85f1acf0ddf055060ad301525ae58af61cdbd35a8518d0295d63641e286ef328ff21c'
  is: true
  says: verify accepts a valid ECDSA signature for the named signer
  for:
  - what
- id: verify-key
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: verify(address,uint256,uint256,bytes)(bool)
  args:
  - '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  - 1
  - 2
  - '0xe0997dcbea424e260a23a433e4a663864437d943bce6f9481156ec19c011f85f1acf0ddf055060ad301525ae58af61cdbd35a8518d0295d63641e286ef328ff21c'
  is: false
  says: the same signature does not recover the box key
  for:
  - what
- id: claim-zero
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: claimYaytso(uint256,uint256,bytes)
  args:
  - 1
  - 2
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a claim whose recovery returns zero reverts with ECDSA: invalid signature'
  for:
  - evidence-3
  - justification
  - what
- id: claim-wrong
  call: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  fn: claimYaytso(uint256,uint256,bytes)
  args:
  - 1
  - 2
  - '0xe0997dcbea424e260a23a433e4a663864437d943bce6f9481156ec19c011f85f1acf0ddf055060ad301525ae58af61cdbd35a8518d0295d63641e286ef328ff21c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: INVALID_CLAIM
  says: a valid signature for another address is refused with INVALID_CLAIM
  for:
  - evidence-1
- id: key-transfer
  call: '0x155b65c62e2bf8214d1e3f60854df761b9aa92b3'
  data: '0x23b872dd00000000000000000000000064cd8c5207a69916232bda691ac52bc3326d80ae00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000004'
  from: '0x64cd8c5207a69916232bda691ac52bc3326d80ae'
  is: 0x
  says: the key can transfer token 4 directly at the block
  for:
  - action
- id: slot0
  storage: '0x7c05cf1a1608ee23652014fb12cb614f3325cfb5'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 15
  says: 15 boxes have been created
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for real code unless its own code vouches; a warm recovery costs 3,000
    gas
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c05cf1a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Carton''s claimYaytso sends the token to msg.sender on a signature recovered with ECDSA to idToKey[boxId],
    which fillBox writes while the box is unlocked and the box unlocks only after the signature check passes; box
    1 is locked with key 0x64Cd…80AE. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: claimers send the
    claim and cannot make the key vouch; the key loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: claimYaytso sends the token to msg.sender on an ECDSA signature recovered to idToKey[boxId], written only in fillBox while the box is unlocked and the box unlocks only after the signature check passes; box 1 is locked with key 0x64cd...80ae (no code, nonce 408); claimers send and cannot make the key vouch; unfixed third-party."
  claims: "f001bf8aebf5da4835ac446ac3f27a9e2c9c85cd62a3df87f84fe273308678ff"
related: []
---

## What happens

Carton puts a Yaytso token in a box under its owner's key, fixed while locked. A claimer submits the key's ECDSA signature over the box and nonce to receive the token. If the key's account takes real code, recovery returns nothing, claims fail; claimers cannot make it vouch; the key keeps the token.

## Evidence

- [Carton](https://etherscan.io/address/0x7c05cf1a1608ee23652014fb12cb614f3325cfb5#code) recovers the box key with ECDSA and sends the token to the caller when the signer matches idToKey[boxId], set in fillBox while the box is unlocked.
- [Box 1](https://etherscan.io/address/0x7c05cf1a1608ee23652014fb12cb614f3325cfb5#code) at the block is locked with key [0x64Cd8c5207A69916232Bda691aC52Bc3326D80AE](https://etherscan.io/address/0x64cd8c5207a69916232bda691ac52bc3326d80ae), which owns token 4, has no code and has sent 408 transactions.
- [The amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) still recovers an EIP-7702 delegation; an account with real code returns nothing unless its own code vouches, and warming changes only gas.

## Reviewer notes

### Mechanism

Verified Carton.sol (137 lines): fillBox (41-61) requires the box created and unlocked, the token owner equal to the named key and Carton approved; it sets locked = true, increments nonce, writes idToKey[_boxId] = _key and boxIdToTokenId[_boxId] = _tokenId. getMessageHash (63-69) is keccak256(abi.encodePacked(id, nonce)); verify (71-82) returns ECDSA.recover(toEthSignedMessageHash(hash), signature) == _signer; ECDSA.recover (ECDSA.sol 53-70) requires low s, v in {27,28}, calls ecrecover and requires signer != address(0). claimYaytso (84-102) checks the nonce and lock, reads _key = idToKey[_boxId], requires verify(_key, ...) and ownerOf(tokenId) == _key, transfers the token from _key to msg.sender and sets locked = false. idToKey is written only in fillBox (57), which needs the box unlocked (48): the key is fixed while locked. Under EIP-8151 ecrecover returns empty for an account with real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts with 'ECDSA: invalid signature' and claimYaytso fails. The claimer sends and receives the token; the key's account is not called, so it cannot vouch, and warming changes only gas. The key keeps the token: the loss falls on the claimer, unfixed third-party. At the block, box 1 is locked at nonce 2 with key 0x64Cd...80AE, which owns token 4 (approved to Carton), has no code and nonce 408; slot 0 shows 15 boxes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector and verify calls ECDSA.recover directly.
- Ruled out: a setter or upgrade: fillBox needs the box unlocked, idToKey is assigned only at line 57, and no owner, admin or upgrade selector exists; not a proxy.
- Ruled out: a claim without the key's signature: claimYaytso requires verify; another address's signature reverts INVALID_CLAIM and a zero recovery reverts 'ECDSA: invalid signature'.
- Ruled out: a closed path: box 1 is locked at nonce 2, its key is a live EOA (no code, nonce 408) owning token 4; the claim path is open today.
- Ruled out: a fixed gas amount or sender gas limit: ECDSA.recover gives ecrecover all gas, and the dossier has no replay; this is a notice.
- Ruled out: a direct claim without a signature: the token sits in the key's account and moves on the key's claim signature or its own ERC-721 transfer.
- Ruled out: the signer sending the claim: the key could call claimYaytso and get its own token, but the claimer sends to receive and cannot make the key vouch; the key loses nothing, so third-party.
- Ruled out: value: the header reads 0 ETH and 0 priced tokens; the Yaytso tokens are owned by the key, not by Carton.
- Ruled out: EIP-7702: the amended text still recovers a delegation; only real code returns nothing unless its own code vouches.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
