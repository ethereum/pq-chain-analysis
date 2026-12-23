---
id: charmoriginslindacollection-7b8e1f48-rotate-signer-before-migrating
format: 2
title: CharmOriginsLindaCollection presale mints stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints fail only if the signer account takes real code; the owner can replace the key, so
  a migration notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  name: CharmOriginsLindaCollection
  code: verified
  code_url: https://etherscan.io/address/0x7b8e1f4871d2323ef6679d357ac51be97faa6574#code
  copies: 1
  upgradeable: 'no'
  admin: '0x236b9e8169d646027bfcc042d259f2f571706cce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer key with setPresaleSignerAddress before the signer account takes real code.
evidence_level: source
checks:
- id: presale-fn
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 403
  - 409
  has: function presaleMint( bytes32 messageHash, bytes calldata signature, uint256 numTokens, uint256 maximumAllowedMints
    ) external payable nonReentrant originalUser { require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint is external, requires presale active and takes a signed message and signature
  for:
  - evidence-1
  - what
- id: bind
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 433
  - 441
  has: keccak256(abi.encode(msg.sender, maximumAllowedMints)) == messageHash, "MESSAGE_INVALID" ); require( verifySignerAddress(messageHash,
    signature), "SIGNATURE_VALIDATION_FAILED" );
  says: the signed hash binds the buyer and allowed mints, and the signature is checked
  for:
  - evidence-1
  - what
- id: verify-fn
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 390
  - 398
  has: presaleSignerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered signer must equal the stored presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: orig-user
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 119
  - 122
  has: modifier originalUser() { require(tx.origin == msg.sender, "CANNOT_CALL_FROM_CONTRACT"); _; }
  says: presaleMint can only be called directly by an account, not by a contract
  for:
  - notes
- id: signer-slot
  storage: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  slot: 14
  is: '0x0000000000000000000000008c92d6d446ef1d82b740ee68f4940589ee62dd78'
  says: storage slot 14 holds the presale signer 0x8C92D6D446EF1D82b740Ee68F4940589eE62Dd78 at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8c92d6d446ef1d82b740ee68f4940589ee62dd78'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x8c92d6d446ef1d82b740ee68f4940589ee62dd78'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: rotate
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 379
  - 385
  has: function setPresaleSignerAddress(address _presaleSignerAddress) external onlyOwner { require(_presaleSignerAddress
    != address(0)); presaleSignerAddress = _presaleSignerAddress; }
  says: setPresaleSignerAddress replaces the stored signer and is onlyOwner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: Ownable.sol
  lines:
  - 35
  - 38
  has: modifier onlyOwner() { _checkOwner(); _; }
  says: onlyOwner runs the owner check before the call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: checkowner
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: Ownable.sol
  lines:
  - 50
  - 52
  has: 'function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not
    the owner"); }'
  says: only the owner's own call passes the onlyOwner check
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: owner()(address)
  is: '0x236b9e8169d646027bfcc042d259f2f571706cce'
  says: owner() at the block is 0x236B9e8169d646027bFCc042d259F2F571706CCe
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x236b9e8169d646027bfcc042d259f2f571706cce'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x236b9e8169d646027bfcc042d259f2f571706cce'
  is: 13
  says: the owner account has sent 13 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-state
  call: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: isPresaleActive()(bool)
  is: false
  says: isPresaleActive is false at the block
  for:
  - justification
  - what
- id: reopen
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: CharmOriginsLindaCollection.sol
  lines:
  - 326
  - 332
  has: function setPresaleState(bool _saleActiveState) external onlyOwner { require( isPresaleActive != _saleActiveState,
    "NEW_STATE_IDENTICAL_TO_OLD_STATE" ); isPresaleActive = _saleActiveState; }
  says: setPresaleState, onlyOwner, can set isPresaleActive true again
  for:
  - justification
  - what
- id: paused
  call: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: supply
  call: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: totalSupply()(uint256)
  is: 166
  says: totalSupply is 166 at the block
  for:
  - notes
- id: presale-cap
  call: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: PRESALE_MAX_SUPPLY()(uint256)
  is: 4500
  says: PRESALE_MAX_SUPPLY is 4500, above totalSupply
  for:
  - notes
- id: oz-zero
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ECDSA.recover treats an empty recovery as an invalid signature
  for:
  - justification
  - what
- id: oz-revert
  source: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  file: ECDSA.sol
  lines:
  - 23
  - 27
  has: 'function _throwError(RecoverError error) private pure { if (error == RecoverError.NoError) { return; //
    no error: do nothing } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - justification
  - what
- id: no-1271
  selector: '0x7b8e1f4871d2323ef6679d357ac51be97faa6574'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned change returns nothing from ecrecover for an account with real code; a 7702 delegation still
    recovers
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account with real code vouch for a signature in the same transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b8e1f48, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended EIP-8151 (no unfixed): CharmOriginsLindaCollection
    presaleMint recovers the voucher signer with ECDSA and compares it with the stored presaleSignerAddress 0x8C92D6D4;
    setPresaleSignerAddress is external onlyOwner and the owner 0x236B9e81 is a live EOA (nonce 13), so the key
    is replaceable by a direct call behind a plain caller check. Presale is inactive at the block and the owner
    can reopen it with setPresaleState; the card says so. Author and refuter agree; no reader correction. Card checked
    with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: presaleMint recovers the signer with ECDSA and compares it with the stored presaleSignerAddress; setPresaleSignerAddress is onlyOwner with a live owner EOA, so the key is replaceable by a direct call and the amended text covers it (no unfixed); the presale is inactive but reopenable by the owner and the card says so; no other card covers this contract."
  claims: "36a0df71aecfa8c214209679774ef0bfcba5a0ed415c9e966ae1cf6239a1ebac"
related: []
---

## What happens

CharmOriginsLindaCollection presale mints when a buyer submits the stored signer's ECDSA signature. Presale is inactive at the block; the owner can reopen it. If the signer takes real code, presale mints revert until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x7b8e1f4871d2323ef6679d357ac51be97faa6574#code) recovers each presale voucher with ECDSA and compares it with the stored signer.
- The stored signer is [0x8C92…d78](https://etherscan.io/address/0x8C92D6D446EF1D82b740Ee68F4940589eE62Dd78), an account with no code.
- The [owner](https://etherscan.io/address/0x236B9e8169d646027bFCc042d259F2F571706CCe) is an account with no code that can replace the signer with setPresaleSignerAddress.

## Reviewer notes

### Mechanism

presaleMint (CharmOriginsLindaCollection.sol lines 403-450) requires isPresaleActive (line 409), then keccak256(abi.encode(msg.sender, maximumAllowedMints)) == messageHash (lines 433-437) and verifySignerAddress(messageHash, signature) (lines 438-441). verifySignerAddress (lines 390-398) returns presaleSignerAddress == messageHash.toEthSignedMessageHash().recover(signature); OpenZeppelin ECDSA.recover turns an empty ecrecover into InvalidSignature (ECDSA.sol lines 157-160) and reverts (lines 26-27). presaleSignerAddress (slot 14) is 0x8C92D6D446EF1D82b740Ee68F4940589eE62Dd78 at the block, an account with no code and nonce 0; setPresaleSignerAddress (lines 379-385), external onlyOwner (Ownable.sol lines 35-38, 50-52), is its only writer. owner() is 0x236B9e8169d646027bFCc042d259F2F571706CCe, an account with no code and nonce 13. isPresaleActive is false; setPresaleState (lines 326-332, onlyOwner) can reopen it, paused() is false, totalSupply 166 is below PRESALE_MAX_SUPPLY 4500. Under EIP-8151 ecrecover returns nothing for real code, so recover and presaleMint revert; a 7702 delegation still recovers. The key is replaceable by a direct onlyOwner call, so covered; no unfixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none; verifySignerAddress calls ECDSA.recover directly (line 397) and the code has no isValidSignature selector.
- Ruled out: Other recoveries: ECDSA.recover appears only at line 397, called only by presaleMint (line 439).
- Ruled out: Key state: slot 14 holds 0x8C92D6D446EF1D82b740Ee68F4940589eE62Dd78 at the block, the address line 396 compares with; the account has no code and nonce 0.
- Ruled out: Setter: setPresaleSignerAddress (lines 379-385) is the only writer, external onlyOwner; owner() is 0x236B9e8169d646027bFCc042d259F2F571706CCe, an account with no code and nonce 13, so the key can be replaced by a direct call; not fixed, not upgrade-only, not signed by its keys; covered, no unfixed.
- Ruled out: Buyer sends presaleMint (originalUser, lines 119-122), so the buyer cannot make the signer vouch; the owner can still replace the key directly.
- Ruled out: Path: presale is dormant (isPresaleActive false, isPublicSaleActive false); setPresaleState (lines 326-332, onlyOwner) can reopen it; paused is false; totalSupply 166 is below PRESALE_MAX_SUPPLY 4500.
- Ruled out: Not a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL; no upgrade selector; upgradeable no; one copy of the code.
- Ruled out: Not PQ-15: the voucher is checked in the same call that mints.
- Ruled out: No fixed gas to ecrecover: OpenZeppelin calls ecrecover with all gas (ECDSA.sol line 157).
- Ruled out: Value: the contract holds 0 ETH and no priced tokens at the block.
- Ruled out: Not a wallet: one operator key, not an owner set.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
