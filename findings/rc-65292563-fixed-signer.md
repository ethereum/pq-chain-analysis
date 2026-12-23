---
id: rc-65292563-fixed-signer
format: 2
title: Reopened token sale refuses buyers once both KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit a KYC signer's signature and cannot make it vouch; the constructor fixed both signers.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  name: RC
  code: verified
  code_url: https://etherscan.io/address/0x652925633dbe6d274a3cf3d762ee920e2170c041#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: If both KYC signers' accounts will take real code, sell through a new contract with other signers instead of
  reopening this one.
evidence_level: source
checks:
- id: hash
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  line: 154
  has: bytes32 hash = sha256("Eidoo icoengine authorization", address(0), buyerAddress, buyerId, maxAmount);
  says: the signed hash binds the buyer address, buyerId and maxAmount
  for:
  - evidence-1
  - what
- id: recover
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 155
  - 158
  has: address signer = ecrecover(hash, v, r, s); if (!isKycSigner[signer]) { revert(); }
  says: the recovered signer needs only to be one that isKycSigner lists, so either signer's signature is enough; else
    the call reverts
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: constructor
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 121
  - 125
  has: isKycSigner[kycSigners[i]] = true;
  says: the KYC signer set is written in the constructor from its kycSigners argument
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 131
  - 135
  has: return buyer == msg.sender;
  says: senderAllowedFor accepts only the buyer itself as the caller
  for:
  - justification
  - what
- id: buyfor
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 137
  - 142
  has: require(senderAllowedFor(buyerAddress));
  says: buyTokensFor requires its buyer argument to be the caller
  for:
  - justification
  - what
- id: buytokens
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 144
  - 148
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens passes its caller as the buyer
  for:
  - justification
  - what
- id: gate
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 222
  - 225
  has: require(msg.sender == tokenSaleContract.owner() );
  says: setTime, changeMinimum and withdraw are restricted to the token sale's owner
  for:
  - admin
  - evidence-3
  - what
- id: settime
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 227
  - 230
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: setTime writes any non-zero end time
  for:
  - evidence-3
  - what
- id: ts-owner
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: owner()(address)
  is: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  says: the token sale contract's owner is 0xa24c2da4ab12d8192db7a8277d23bad7360196d0
  for:
  - admin
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 327
  says: the owner account has sent 327 transactions by the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: set-owner
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: the token sale's owner can call setTime with a new end time
  for:
  - evidence-3
  - what
- id: set-other
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: a call to setTime from another account reverts
  for:
  - what
- id: signer1
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: 0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520 is a KYC signer at the block, so its signature alone passes the check
  for:
  - evidence-2
  - justification
  - what
- id: signer2
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: 0x4e315e5de2abbf7b745d9628ee60e4355c0fab86 is a KYC signer at the block, so its signature alone passes the check
  for:
  - evidence-2
  - justification
  - what
- id: zero
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a KYC signer, so an empty recovery fails the check
  for:
  - what
- id: signer1-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: signer 0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520 has no code at the block
  for:
  - evidence-2
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: signer 0x4e315e5de2abbf7b745d9628ee60e4355c0fab86 has no code at the block
  for:
  - evidence-2
- id: signer-send
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: buyTokensFor(address,uint64,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0'
  - '1000000000000000000'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  reverts: true
  says: a KYC signer calling buyTokensFor for another buyer reverts
  for:
  - justification
  - what
- id: ended
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: ended()(bool)
  is: true
  says: ended() is true at the block
  for:
  - evidence-3
  - what
- id: endtime
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: endTime()(uint256)
  is: '1527026400'
  says: endTime() returns 1527026400
  for:
  - evidence-3
  - what
- id: sold
  call: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  fn: soldTokens()(uint256)
  is: '0'
  says: 'soldTokens() is 0: nothing was sold through this contract'
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: fallback
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 271
  - 279
  has: takeEther(msg.sender);
  says: the fallback takes ETH through takeEther and does not call giveToken
  for:
  - notes
- id: give
  source: '0x652925633dbe6d274a3cf3d762ee920e2170c041'
  file: RC.sol
  lines:
  - 236
  - 240
  has: giveToken(buyer);
  says: releaseTokensTo delivers tokens only after the signed check passes
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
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
- who: r-65292563, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: RC (Eidoo ICO engine for XRA): buyTokens and buyTokensFor call buyImplementation (RC.sol 150-165),
    which hashes ("Eidoo icoengine authorization", address(0), buyerAddress, buyerId, maxAmount), recovers signer
    = ecrecover(...) and reverts unless isKycSigner[signer]; releaseTokensTo takes the ETH and giveToken delivers
    tokens. isKycSigner is written only in the KYCBase constructor (121-125) from the two signers 0xdd5e...0520
    and 0x4e31...ab86 (both no code, nonce 0 at the block); RC.sol has no other assignment, no owner, no setter,
    no proxy/upgrade. senderAllowedFor (131-135) requires buyer == msg.sender and buyTokensFor requires it (140);
    buyTokens passes msg.sender (147), so only the buyer sends the checking call and the signer cannot vouch: PQ-17
    INFORMATIONAL migration notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. The sale
    is dormant, not closed: endTime 1527026400 (2018-05-22), soldTokens 0, ended() true, and the TokenSale owner
    0xa24c...96d0 (EOA, nonce 327) can call RC.setTime (222-230) for a new end time (succeeds from that address,
    reverts from another). Fix: deploy a new sale with new signer keys before any KYC signer moves to real code.
    Refuter r-65292563 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyImplementation recovers the KYC signer and checks isKycSigner; only the buyer sends the call (no-vouch); signers are fixed in the constructor; no other card covers it."
  claims: "15146ad52f8bd53cc547ea92b17bc39727722f49927fcdee0bf6eef50de582b1"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the KYC signer's authorization and lose the purchase; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "6578bb0b738e2c5a0ed19562876890679ee152cbb4b0236e4616bd2416ab6763"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok. The buyer must be the caller (checks sender, buyfor, buytokens, signer-send), so neither KYC signer can send: third-party holds."
  claims: "07510aff1591ddc179665ab392369672b12079b722e5673267a5fc09b58e1328"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The purchase requires only isKycSigner of the recovered address and both 0xdd5e and 0x4e31 are listed, so either signature passes and sales stop once both have real code; buyers send the call: third-p"
  claims: "014ef622fed9bf4fc293b060f2bc3c4df7d96f408dcbeacd6df2ad5c8fd2565c"
related: []
---

## What happens

Purchases need a signature from one of two KYC signers set in the constructor. The sale ended in May 2018 unsold; the token sale's owner can set a new end time. One signer without real code is enough; once both have it, a reopened sale refuses buyers, who cannot make a signer vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0x652925633dbe6d274a3cf3d762ee920e2170c041#code) hashes the buyer, buyerId and maxAmount, recovers the signer with ECDSA and reverts unless isKycSigner holds it.
- The constructor lists two signers, [0xdd5e…0520](https://etherscan.io/address/0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520) and [0x4e31…ab86](https://etherscan.io/address/0x4e315e5de2abbf7b745d9628ee60e4355c0fab86); a signature of either is accepted. Neither has code at the block.
- The sale ended in May 2018 with nothing sold; the token sale's [owner](https://etherscan.io/address/0xa24c2da4ab12d8192db7a8277d23bad7360196d0) can call setTime to set a new end time.

## Reviewer notes

### Mechanism

Eidoo ICO engine for the MasterXriba (XRA) token sale. buyTokens and buyTokensFor call buyImplementation (RC.sol lines 150-165): it hashes ("Eidoo icoengine authorization", address(0), buyerAddress, buyerId, maxAmount), recovers signer = ecrecover(hash, v, r, s) and reverts unless isKycSigner[signer], so either signer is enough; releaseTokensTo then takes the ETH and giveToken delivers tokens via TokenSale.claim. isKycSigner is written only in the KYCBase constructor (lines 121-125) from its kycSigners argument; RC has no owner(), no setter and no upgrade path. The deployment passes two signers, 0xdd5e...0520 and 0x4e31...ab86, both without code and nonce 0 at the block. senderAllowedFor (lines 131-135) returns buyer == msg.sender and buyTokensFor requires it (line 140); buyTokens passes msg.sender (line 147), so only the buyer sends the checking call. Under the amended EIP-8151 ecrecover returns nothing for an account with real code; Solidity 0.4.23's wrapper yields address(0), isKycSigner[address(0)] is false and the purchase reverts. Nothing in the purchase calls the signer's account, so its code does not run first and no vouch is set. At the block: endTime 1527026400 (2018-05-22), soldTokens 0, ended() true; the TokenSale 0xc1cf194c1449713bf811a93f4e1a6211c1713e34 has rc[RC] = true and owner 0xa24c2da4ab12d8192db7a8277d23bad7360196d0 (EOA, nonce 327), who can call RC.setTime for a new end time.

### Checks

- Header facts: block 26,438,999.
- Ruled out: ERC-1271: buyImplementation checks only isKycSigner[ecrecover(...)] (lines 153-157); the runtime code has no 1626ba7e selector and nothing calls the signer account.
- Ruled out: setter: isKycSigner is assigned only in the constructor (line 123) and read at line 156; RC.sol has no other assignment, RC is not a proxy and has no owner.
- Ruled out: closed for good: the sale ended on 2018-05-22, but RC.setTime (lines 222-230) lets tokenSaleContract.owner() (0xa24c…96d0, EOA, nonce 327) set a new end time (succeeds from that address, reverts from another): dormant, not closed.
- Ruled out: direct path: the fallback (lines 271-279) calls takeEther only, recording pending tokens; giveToken, which delivers tokens, is reached only through releaseTokensTo from the signed buyImplementation.
- Ruled out: PQ-15: the signature is checked in the same call that delivers the tokens, not later.
- Ruled out: fixed gas: ecrecover and sha256 are called with GAS (all gas), not a constant.
- Ruled out: copies: the dossier lists none; this address is the deployed RC instance (created by 0xa24c…96d0 in block 5,556,005), not an implementation.
- Ruled out: activity: not established; the dossier has no use leads and no log scan was run.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: no-vouch to third-party (lead, #4232). Corrected: sales stop once both signers have real code, not one.
