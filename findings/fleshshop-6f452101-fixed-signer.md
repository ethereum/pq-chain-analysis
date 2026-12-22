---
id: fleshshop-6f452101-fixed-signer
format: 2
title: FleshShop offers stop working if its verifier account takes real code
status: confirmed
severity: INFORMATIONAL
justification: No function replaces the verifier; it breaks only if that account takes real code, and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  name: FleshShop
  code: verified
  code_url: https://etherscan.io/address/0x6f452101b2ddc808f2928fb26549f051e434eeca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy the shop with a new verifier address before the verifier account takes real code; no function replaces
  it here.
evidence_level: source
checks:
- id: recover
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: contracts/FleshShop.sol
  lines:
  - 65
  - 68
  has: ) == verifier;
  says: validate recovers the offer signature with ECDSA and requires the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: contracts/FleshShop.sol
  lines:
  - 57
  - 59
  has: keccak256(abi.encodePacked(_id, _key, _cost, _spots, _expires))
  says: the signed message is the packed hash of the offer fields
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: contracts/FleshShop.sol
  lines:
  - 23
  - 27
  has: verifier = _verifier;
  says: the constructor sets the verifier once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: purchase
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: contracts/FleshShop.sol
  lines:
  - 32
  - 41
  has: flesh.transferFrom(msg.sender, receivable, _cost);
  says: 'purchase is external and moves the caller''s tokens to receivable: buyers send the call'
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: buyer-call
  call: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: purchase(uint256,uint256,uint256,uint256,uint256,bytes)
  args:
  - 1
  - 2
  - 3
  - 4
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'ECDSA: invalid signature'
  says: a call from another account reaches the signature check and reverts there
  for:
  - evidence-3
  - what
- id: ecdsa-zero
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: if (signer == address(0)) {
  says: ECDSA.tryRecover returns InvalidSignature when ecrecover gives no address
  for:
  - what
- id: ecdsa-revert
  source: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 24
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature when the precompile gives no address'
  for:
  - what
- id: verifier-code
  code: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
  is: empty
  says: the verifier account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier-nonce
  nonce: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
  is: 0
  says: the verifier account has never sent a transaction
  for:
  - action
  - evidence-2
  - justification
- id: verifier-slot
  storage: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  slot: '0x1'
  is: '0x00000000000000000000000084f16a350a4d1f618db6a78818fbd10b1a67cb74'
  says: storage slot 1 holds the verifier 0x84f1...cb74 at the block
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: owner()
  absent: true
  says: the runtime has no owner() function
  for:
  - evidence-2
  - what
- id: no-pause
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: paused()
  absent: true
  says: the runtime has no paused() function
  for:
  - evidence-2
  - what
- id: no-setverifier
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: setVerifier(address)
  absent: true
  says: the runtime has no setVerifier(address) function
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) function
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot holds no address at the block
  for:
  - action
  - justification
  - what
- id: self-code
  code: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  is: contract
  bytes: 2652
  says: the address holds the 2,652-byte runtime code itself
  for:
  - what
- id: no-1271
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: sel-purchase
  selector: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  fn: purchase(uint256,uint256,uint256,uint256,uint256,bytes)
  says: the runtime has the purchase selector
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: only the signer''s own code can vouch; an EIP-7702 delegation still recovers'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: flesh-balance
  call: '0x25d4bfeeae3360e68c466c65a5e8f8d5cebc5093'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  is: 0
  says: the contract holds no FLESH at the block
  for:
  - notes
- id: receivable-slot
  storage: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  slot: '0x0'
  is: '0x000000000000000000000000cceca7db30af360cadcac3df6ecd033a52344384'
  says: storage slot 0 holds receivable 0xccec...4384 at the block
  for:
  - notes
- id: flesh-slot
  storage: '0x6f452101b2ddc808f2928fb26549f051e434eeca'
  slot: '0x2'
  is: '0x00000000000000000000000025d4bfeeae3360e68c466c65a5e8f8d5cebc5093'
  says: storage slot 2 holds the FLESH token at the block
  for:
  - notes
- id: flesh-name
  call: '0x25d4bfeeae3360e68c466c65a5e8f8d5cebc5093'
  fn: symbol()(string)
  is: FLESH
  says: the token at storage slot 2 is FLESH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f452101, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: FleshShop (contracts/FleshShop.sol): purchase (32-42) validates the offer with validate (65-68),
    which hashes keccak256(abi.encodePacked(_id,_key,_cost,_spots,_expires)) with the EIP-191 prefix and recovers
    with OpenZeppelin ECDSA.recover; the recovered address must equal verifier, assigned only in the constructor
    (23-27, slot 1). ECDSA.tryRecover returns InvalidSignature when ecrecover yields address(0), so recover reverts
    ECDSA: invalid signature (ECDSA.sol 170-173, 23-24). purchase moves the caller''s FLESH tokens to receivable
    (flesh.transferFrom(msg.sender, receivable, _cost)). No function writes verifier: the runtime has only purchase,
    getPurchases and getParams; no owner, no pause, no upgrade, EIP-1967 slot empty. Buyers send purchase() and
    pay from their own balance; the verifier is compared, never called, so its code cannot run first: PQ-17 INFORMATIONAL
    migration notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. At the block verifier
    0x84f1...cb74 has no code and nonce 0. Fix: redeploy with a new verifier before its account takes real code.
    Refuter r-6f452101 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase recovers the offer with ECDSA and requires the constructor-set verifier; buyers send it and cannot make the verifier vouch (no-vouch); no setter, ERC-1271 or proxy; no other card covers it."
  claims: "06390604c2ff951ee8d32167d5bd316d5b72c29d824ecc98b56178b770c67590"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit purchase() and lose the purchase; the verifier does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "62e4c49ccbfcef354159eeaab9ba087096ccdeec7225d42c3edea27893cf8d54"
related: []
---

## What happens

FleshShop sells offers when purchase() carries an ECDSA signature recovering to the verifier set in its constructor. No function replaces the verifier, which has no code at the block. Buyers send purchase(): buyers lose the purchase and the verifier does not lose, so offers stop selling.

## Evidence

- [purchase](https://etherscan.io/address/0x6f452101b2ddc808f2928fb26549f051e434eeca#code) recovers the signed offer with ECDSA and requires the verifier set in its constructor; it moves the buyer's FLESH tokens to receivable.
- [The verifier account](https://etherscan.io/address/0x84f16a350a4d1f618db6a78818fbd10b1a67cb74) has no code and has never sent a transaction at the block; the contract has no owner or pause, and an EIP-7702 delegation there keeps working.
- [Buyers](https://etherscan.io/address/0x6f452101b2ddc808f2928fb26549f051e434eeca#code) send purchase() and pay with their own tokens, so a verifier whose account takes real code cannot vouch first.

## Reviewer notes

### Mechanism

FleshShop (contracts/FleshShop.sol) stores receivable, verifier and flesh in slots 0, 1 and 2, set only in the constructor (lines 23-27). purchase (lines 32-42) is external: validate hashes the offer fields with keccak256(abi.encodePacked(_id,_key,_cost,_spots,_expires)) (line 58), applies the EIP-191 prefix and calls OpenZeppelin ECDSA.recover (lines 65-68); the recovered address must equal verifier. ECDSA.tryRecover returns InvalidSignature when ecrecover returns address(0), so recover reverts with "ECDSA: invalid signature" (ECDSA.sol lines 170-173, 23-24). On success purchase checks expiry, capacity and the caller's FLESH balance, increments purchases[_id] and transfers _cost FLESH from msg.sender to receivable (lines 34-41). No function writes verifier: the runtime has only the purchase, getPurchases and getParams selectors, no owner or upgrade path, and the EIP-1967 implementation slot holds no address. At the block verifier 0x84f16a350a4d1f618db6a78818fbd10b1a67cb74 has no code and nonce 0. Buyers send purchase() and pay from their own balance; the verifier is only compared, never called, so a buyer cannot make it vouch. If the verifier account takes real code, ecrecover returns no address and every purchase reverts; buyers lose the purchase and the verifier does not lose. An EIP-7702 delegation at the verifier still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: validate compares ECDSA.recover only (lines 65-68), and the runtime has neither isValidSignature selector.
- Ruled out: a setter or upgrade for the verifier: the constructor assigns it (line 25); the runtime has only purchase, getPurchases and getParams selectors, and the EIP-1967 slot holds no address.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA.recover calls the ecrecover opcode (ECDSA.sol line 170), which forwards all remaining gas; the dossier lists no scan flags or replays.
- Ruled out: a second path that buys without the verifier's signature: purchase is the only non-view function that moves tokens; getPurchases and getParams are view and pure.
- Ruled out: a verifier with code or a dead key: it has no code and nonce 0 at the block, so it is presumed live.
- Ruled out: EIP-7702 at the verifier: it still recovers; only real code stops the purchase.
- Ruled out: a proxy or copy: the runtime is the 2,652-byte contract itself, the implementation slot holds no address; the dossier lists no copies.
- Ruled out: the interim no-vouch reading: buyers who send purchase() lose the purchase and the verifier (signer) does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: a closed path: purchase has no pause or global cap; expiry and spots are fields the verifier signs, and the key is live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
