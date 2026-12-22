---
id: babupunks-727afba6-fixed-signer
format: 2
title: BabuPunks claims stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the key is set at deployment and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x727afba60608d254aded8b75308317dd69bda1c8'
  name: BabuPunks
  code: verified
  code_url: https://etherscan.io/address/0x727afba60608d254aded8b75308317dd69bda1c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner's account free of real code; if it must take real code, deploy a new claim contract with
  a replaceable key first.
evidence_level: source
checks:
- id: owner-decl
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 722
  has: address OWNER;
  says: OWNER is the stored address that claimBabu compares against
  for:
  - evidence-1
  - justification
  - what
- id: owner-ctor
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 732
  has: OWNER = msg.sender;
  says: the constructor sets OWNER once, to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  lines:
  - 735
  - 741
  has: function setMintState(uint256 _MINT_STATE) external onlyOwner { MINT_STATE = _MINT_STATE; } function setPrice(uint256
    _PRICE) external onlyOwner { PRICE = _PRICE; }
  says: the owner-only setters change the mint state and price, not OWNER
  for:
  - evidence-1
  - justification
  - what
- id: no-set-owner
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: setOwner(address)
  absent: true
  says: the runtime code has no setOwner(address) function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-transfer-ownership
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership(address) function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-set-signer
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner(address) function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo(address) function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
- id: no-1271-legacy
  selector: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: claim-fn
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 761
  has: function claimBabu(uint256 index, bytes calldata signature) external {
  says: claimBabu is external with no caller restriction, so the claimant sends it
  for:
  - what
- id: claim-msg
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 767
  has: abi.encode(msg.sender, index)
  says: the signed message is the caller's address and an index
  for:
  - what
- id: claim-compare
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  lines:
  - 769
  - 776
  has: ECDSA.recover( ECDSA.toEthSignedMessageHash(message), signature ) != OWNER
  says: claimBabu recovers the signer with ECDSA and requires it to equal OWNER
  for:
  - evidence-1
  - what
- id: claim-revert
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 775
  has: revert InvalidSnapshotProof();
  says: a recovery that does not equal OWNER reverts the claim
  for:
  - evidence-1
  - what
- id: claim-effect
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 778
  has: claimed[msg.sender] = true;
  says: a passing check marks the caller claimed
  for:
  - what
- id: claim-emit
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 781
  has: emit Mint(msg.sender, 1, TOTAL_SUPPLY, TOTAL_SUPPLY++);
  says: a passing claim emits Mint and counts the claim
  for:
  - what
- id: claim-caps
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  lines:
  - 762
  - 764
  has: (CLAIM_SUPPLY + 1) > CLAIM_MAX_SUPPLY
  says: claimBabu stops at the claim cap and the total supply cap
  for:
  - notes
- id: ecdsa-zero
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 616
  has: if (signer == address(0)) {
  says: ECDSA treats a zero recovery as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x727afba60608d254aded8b75308317dd69bda1c8'
  file: BabuPunks.sol
  line: 503
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the claim with an ECDSA error
  for:
  - what
- id: owner-slot
  storage: '0x727afba60608d254aded8b75308317dd69bda1c8'
  slot: '0x4'
  is: '0x000000000000000000000000639b7f33443f73ab1a068f7e19fec5664cc3db02'
  says: the stored OWNER at the block is 0x639b7f33443f73ab1a068f7e19fec5664cc3db02
  for:
  - evidence-2
  - evidence-3
- id: owner-code
  code: '0x639b7f33443f73ab1a068f7e19fec5664cc3db02'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x639b7f33443f73ab1a068f7e19fec5664cc3db02'
  is: 1198
  says: the owner account has sent 1,198 transactions, so it is live
  for:
  - evidence-2
- id: claim-supply
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: CLAIM_SUPPLY()(uint256)
  is: 56
  says: 56 claims are used at the block
  for:
  - evidence-2
- id: claim-max
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: CLAIM_MAX_SUPPLY()(uint256)
  is: 888
  says: the claim cap is 888
  for:
  - evidence-2
- id: total-supply
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: TOTAL_SUPPLY()(uint256)
  is: 1216
  says: total supply is 1,216 at the block
  for:
  - evidence-2
- id: max-supply
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: MAX_SUPPLY()(uint256)
  is: 10000
  says: the total supply cap is 10,000
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x727afba60608d254aded8b75308317dd69bda1c8'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: claim-junk
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: claimBabu(uint256,bytes)()
  args:
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: a junk-signature claim reaches the ECDSA check and reverts
  for:
  - notes
- id: claim-otherkey
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: claimBabu(uint256,bytes)()
  args:
  - 0
  - '0x3ffca2ec2c55a83b341d0ba0cfa68dd7fe39e1fa75a4383cd9de4e833d13042d3985dd0320ea1855d848af49d5edea7137549b5a2c5c6be0fabed7e57ad0cd881b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xa4513f65'
  says: a valid signature from another key reverts InvalidSnapshotProof
  for:
  - evidence-3
- id: claim-override
  call: '0x727afba60608d254aded8b75308317dd69bda1c8'
  fn: claimBabu(uint256,bytes)()
  args:
  - 0
  - '0x3ffca2ec2c55a83b341d0ba0cfa68dd7fe39e1fa75a4383cd9de4e833d13042d3985dd0320ea1855d848af49d5edea7137549b5a2c5c6be0fabed7e57ad0cd881b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x727afba60608d254aded8b75308317dd69bda1c8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: null
  says: 'with slot 4 set to the signing key, claimBabu succeeds: slot 4 is OWNER'
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns nothing for real code unless it vouches; 7702 delegations still recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-727afba6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BabuPunks''s claimBabu records a claim when ECDSA recovers OWNER, set once in the constructor with
    no setter, proxy or upgrade and no ERC-1271 path, from a signature over the caller and index; claims are open
    with 56 of 888 used and the contract holds no ETH. PQ-17 INFORMATIONAL liveness notice, unfixed third-party:
    claimants send the signature and cannot make the owner''s account vouch; the owner loses nothing. Refuter agreed;
    no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: claimBabu recovers with ECDSA and requires OWNER, set once in the constructor with no setter, proxy or upgrade and no ERC-1271; a valid signature from another key reverts and succeeds with the owner slot overridden; claims are open with 56 of 888 used; claimants send and cannot make the owner's account vouch; unfixed third-party."
  claims: "f6dde619d74bde6934b110099671737a1d59e1f0781f8ba3a41b0fef08cbd8fa"
related: []
---

## What happens

claimBabu records a claim when ECDSA recovers OWNER, set at deployment, from a signature over the caller and index. If the owner's account takes real code, recovery returns nothing and claims revert; EIP-7702 delegations still work. Claimants send the signature and cannot make that account vouch.

## Evidence

- [claimBabu](https://etherscan.io/address/0x727afba60608d254aded8b75308317dd69bda1c8#code) recovers the signer with ECDSA and reverts unless it equals OWNER, which the constructor sets once and no function replaces.
- [The owner account](https://etherscan.io/address/0x639b7f33443f73ab1a068f7e19fec5664cc3db02) has no code at the block and has sent 1,198 transactions; claims are open with 56 of 888 used and the contract holds no ETH.
- [claimBabu](https://etherscan.io/address/0x727afba60608d254aded8b75308317dd69bda1c8#code) rejects a valid signature from another key with InvalidSnapshotProof; with the stored owner set to that key the claim succeeds.

## Reviewer notes

### Mechanism

claimBabu (BabuPunks.sol 761-784) is external with no caller restriction. It checks claimed[msg.sender] and the caps (762-764), hashes abi.encode(msg.sender, index) with the EIP-191 prefix (766-768) and requires ECDSA.recover(...) == OWNER (769-776), reverting InvalidSnapshotProof otherwise (775). On a match it sets claimed[msg.sender] (778), emits Mint and increments TOTAL_SUPPLY and CLAIM_SUPPLY (780-783). OWNER is declared at 722 and written only in the constructor (731-733); setMintState (735-737), setPrice (739-741) and purchaseBabus (743-759) do not write it. No setter, upgrade or ERC-1271 selector is in the runtime code. ECDSA.tryRecover turns a zero recovery into InvalidSignature (615-617), which recover reverts (503, 564-568). At the block slot 4 is 0x639b7f33443f73ab1a068f7e19fec5664cc3db02 (no code, nonce 1,198); TOTAL_SUPPLY 1,216 of 10,000, CLAIM_SUPPLY 56 of 888, so claims are open. Under EIP-8151 ecrecover returns nothing for real code, so claims revert; an EIP-7702 delegation still recovers. The claimant sends the call holding only the owner's signature and cannot make the owner's account vouch (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: neither isValidSignature selector is in the runtime code; claimBabu compares ECDSA.recover directly with OWNER (769-776).
- Ruled out: a function that replaces OWNER: no setOwner, transferOwnership, setSigner or upgradeTo selector; OWNER is written only in the constructor (732); the owner-only setters write MINT_STATE (736) and PRICE (740).
- Ruled out: slot 4 being another variable: with slot 4 set to key 1's address, key 1's signature makes claimBabu succeed; with the stored OWNER it reverts InvalidSnapshotProof.
- Ruled out: the claim path closed at the block: TOTAL_SUPPLY 1,216 < MAX_SUPPLY 10,000 and CLAIM_SUPPLY 56 < CLAIM_MAX_SUPPLY 888; claimBabu has no pause or caller restriction, and a junk call reaches the ECDSA check.
- Ruled out: a direct call for the same free one-per-address claim: purchaseBabus is the sale entry (needs MINT_STATE == 1, up to 69 per call, forwards msg.value to OWNER, emits Mint) and does not set claimed[msg.sender].
- Ruled out: PQ-15: the voucher is checked in the same call that records the claim; the owner can withhold the signature without migrating.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all gas; no replay of this contract is listed.
- Ruled out: the owner account has no code at the block, so its signatures recover today; an EIP-7702 delegation still recovers; the owner is live (nonce 1,198).
- Ruled out: covered by the amended text: claimants submit the owner's signature and cannot make the owner's account vouch (unfixed third-party).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
