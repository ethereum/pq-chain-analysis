---
id: ctr10000-64903fbd-fixed-signer
format: 2
title: NFT mints stop for voucher holders if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; voucher mints then revert and no function replaces
  the signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  name: CTR10000
  code: verified
  code_url: https://etherscan.io/address/0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19513016edf7480dff7cc3f09f10c0e42c33ce80'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with a new signer before the signer's account takes real code; the signer
  here cannot be replaced.
evidence_level: source
checks:
- id: mint-recover
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  lines:
  - 136
  - 139
  has: address recoveredSigner = ECDSA.recover(
  says: mint recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: mint-check
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 141
  has: require(recoveredSigner == ctrSigner);
  says: mint requires the recovered address to equal the fixed signer ctrSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint-hash
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 134
  has: bytes32 messageHash = keccak256(abi.encodePacked(msg.sender, balanceOf(msg.sender)));
  says: the signed hash binds the caller's address and token balance
  for:
  - what
- id: mint-public
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 131
  has: function mint(bytes memory ctrSignature) public {
  says: 'mint is public: the voucher holder sends the call'
  for:
  - what
- id: mint-body
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  lines:
  - 131
  - 150
  has: creatorOf[currentTokenId] = msg.sender;
  says: mint's body calls ECDSA.recover and mints to msg.sender, with no call to ctrSigner
  for:
  - what
- id: mint-to
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 147
  has: _safeMint(msg.sender, currentTokenId);
  says: a valid signature mints the token to the caller
  for:
  - what
  - whose
- id: signer-decl
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 129
  has: address internal ctrSigner;
  says: the signer is an internal address, with no getter beside it
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-ctor
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 76
  has: ctrSigner = _ctrSigner;
  says: the constructor sets the signer once
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: enum
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/CTR10000.sol
  line: 14
  has: enum Status { Deployed, ProvenanceReceived, StartingIndexReceived, MintingCompleted, MetadataFrozen }
  says: StartingIndexReceived is status value 2
  for:
  - what
- id: status
  call: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: currentStatus()(uint8)
  is: 2
  says: currentStatus() is StartingIndexReceived (2), so mint's status require passes
  for:
  - what
- id: supply
  call: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: totalSupply()(uint256)
  is: 45
  says: 45 tokens are minted at the block
  for:
  - what
- id: max
  call: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: maxSupply()(uint16)
  is: 10000
  says: the supply cap is 10,000, so minting is open
  for:
  - what
- id: starting
  call: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: startingIndex()(uint256)
  is: 8190
  says: startingIndex is set (8190), which makes the status StartingIndexReceived
  for:
  - what
- id: mint-reachable
  call: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: mint(bytes)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ECDSA: invalid signature'
  says: a caller with an invalid signature reaches the ECDSA check in mint
  for:
  - what
- id: ecdsa-zero
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0)) {
  says: ECDSA treats a zero answer from ecrecover as an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-revert
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ''ECDSA: invalid signature'' on an invalid recovery'
  for:
  - evidence-3
  - justification
  - what
- id: signer-slot
  storage: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  slot: '0x15'
  is: '0x00000000000000000000402772ffdd4069b7a61a328ed41f50a0f016dd3400fa'
  says: slot 21 packs creatorRoyaltyInHundredthPercent (250) and the signer 0x402772ffdd4069b7a61a328ed41f50a0f016dd34
  for:
  - evidence-2
- id: signer-code
  code: '0x402772ffdd4069b7a61a328ed41f50a0f016dd34'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: no-1271
  selector: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: no-upgrade
  selector: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade2
  selector: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for:
  - action
  - evidence-2
  - justification
- id: no-setter
  selector: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner(address) selector
  for:
  - action
  - evidence-2
  - justification
- id: eip-7702
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 keeps an EIP-7702 delegation recovering; real code returns nothing
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for a signature
  for:
  - what
- id: meta-verify
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: executeMetaTransaction checks the user's own signature, not the fixed signer
  for:
  - notes
- id: meta-call
  source: '0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: function executeMetaTransaction(
  says: the meta-transaction path is a separate signed call for the user's own address
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64903fbd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: CTR10000: mint (CTR10000.sol 131-141) is public and the signed hash binds msg.sender and balanceOf(msg.sender);
    the recovered address must equal the signer 0x402772ffdd4069b7a61a328ed41f50a0f016dd34 (packed with the royalty
    in slot 21 at the block; no code). ctrSigner is internal and assigned only in the constructor; no setter, no
    upgrade path, not a proxy. mint never calls the signer''s account, so the voucher holder sends the call and
    the signer''s code cannot run first to vouch: PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed
    no-vouch under the lead''s interim on #209. The path is live at the block (currentStatus 2, startingIndex 8190,
    totalSupply 45 of 10,000). The meta-transaction path checks the user''s own address and is a separate issue.
    Refuter r-64903fbd agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the constructor-set ctrSigner over msg.sender and its balance; voucher holders send mint and cannot make the signer vouch (no-vouch); no setter or upgrade; no other card covers it."
  claims: "41ab9541dd7c0ceafcba64857906d830db31ec8502419adfd3b808c0b0aed128"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher holders submit the signer's signature and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "78b7f010323b8932e7ec02697b1c9accd9c3fed7b5e17c5b5976416f99d740ff"
related: []
---

## What happens

mint gives the caller an NFT when an ECDSA signature over the caller and its balance recovers to a signer fixed at deployment; mint is open, 45 of 10,000 minted. If the signer's account takes real code, mints revert: voucher holders lose the mint, the signer does not lose. EIP-7702 delegations work.

## Evidence

- [mint](https://etherscan.io/address/0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c#code) recovers the signature with ECDSA and requires it to equal ctrSigner, an address set only in the constructor.
- [The contract](https://etherscan.io/address/0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c#code) has no upgrade function and no function that changes the signer; its signer 0x402772ffdd4069b7a61a328ed41f50a0f016dd34 has no code at the block.
- [OpenZeppelin ECDSA](https://etherscan.io/address/0x64903fbd6eedaa7eeb5e79e24597a90e62a3de0c#code) reverts when ecrecover returns nothing, so a signer with real code makes mint revert instead of matching.

## Reviewer notes

### Mechanism

mint (CTR10000.sol lines 131-150) is public and requires currentStatus() == StartingIndexReceived (line 132); at the block currentStatus() is 2, startingIndex 8190, totalSupply 45 of maxSupply 10000. It hashes keccak256(abi.encodePacked(msg.sender, balanceOf(msg.sender))) (line 134), recovers with ECDSA.recover(messageHash, ctrSignature) (lines 136-139), requires recoveredSigner == ctrSigner (line 141), mints _nextTokenId.current() to msg.sender (lines 143-147) and records creatorOf (line 149). ctrSigner is an internal address (line 129) assigned only in the constructor (line 76); the runtime has no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or setSigner selector. ECDSA.tryRecover calls ecrecover (ECDSA.sol line 173) and treats a zero answer as InvalidSignature (lines 174-176), which recover turns into revert 'ECDSA: invalid signature' (lines 26-27): once the signer's account has real code, ecrecover returns nothing and mint reverts. Voucher holders lose the mint; the signer does not. The hash binds msg.sender (line 134): the voucher holder sends mint, and mint makes no call to ctrSigner's account, so its code cannot have run first to vouch. executeMetaTransaction (NativeMetaTransaction.sol lines 33-67, verify 89-105) checks the user's own address, a separate path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint calls ECDSA.recover only; the isValidSignature(bytes32,bytes) and isValidSignature(bytes,bytes) selectors are absent from the runtime code.
- Ruled out: a way to replace the signer: ctrSigner is internal, assigned only in the constructor (lines 76, 129); the runtime has no upgradeTo, upgradeToAndCall or setSigner selector and no DELEGATECALL opcode.
- Ruled out: a closed path: currentStatus() is StartingIndexReceived (2), startingIndex 8190, totalSupply 45 of 10000; mint has no pause or window; freezeMetadata needs MintingCompleted.
- Ruled out: an empty recovery taken as a match: ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 173-176, 26-27).
- Ruled out: a rated issue that breaks by itself: ECDSA.sol line 173 calls the precompile with all gas, with no fixed amount; the dossier lists no replay.
- Ruled out: a replay or a signature another party acted on: the hash binds msg.sender and balanceOf(msg.sender) (line 134); the signature is verified in the call that mints.
- Ruled out: the meta-transaction path: executeMetaTransaction checks the user's own address (NativeMetaTransaction.sol lines 89-105), not the signer.
- Ruled out: the signer sending mint itself: the signed hash includes msg.sender (line 134), so a voucher signed for a user only works in that user's call; the signer cannot use it for another address.
- Ruled out: copies and dependents: none listed; this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
