---
id: rc-c6522199-fixed-signer
format: 2
title: MasterXriba token sale stops if a KYC signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit the KYC signature and lose; the signer does not lose, and the signer set is fixed at
  deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  name: RC
  code: verified
  code_url: https://etherscan.io/address/0xc652219977dc5a8fc5534f5b8303a1605c6d0970#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new sale contract with new signer keys before any KYC signer moves its account to real code.
evidence_level: source
checks:
- id: hash
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  line: 154
  has: bytes32 hash = sha256("Eidoo icoengine authorization", address(0), buyerAddress, buyerId, maxAmount);
  says: the signed hash binds the buyer address, buyerId and maxAmount
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 155
  - 158
  has: address signer = ecrecover(hash, v, r, s); if (!isKycSigner[signer]) { revert(); }
  says: the recovered signer is checked against isKycSigner and the call reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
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
- id: mapping
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  line: 116
  has: mapping (address => bool) public isKycSigner;
  says: the KYC signer set is a public mapping
  for:
  - what
- id: sender
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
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
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 137
  - 142
  has: require(senderAllowedFor(buyerAddress));
  says: buyTokensFor requires its buyer argument to be the caller
  for:
  - what
- id: buytokens
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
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
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 222
  - 225
  has: require(msg.sender == tokenSaleContract.owner() );
  says: setTime, changeMinimum, refundEther and withdraw are restricted to the token sale's owner
  for:
  - action
  - admin
  - evidence-3
  - what
- id: settime
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 227
  - 230
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: setTime writes any non-zero end time
  for:
  - evidence-3
  - what
- id: release
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 236
  - 240
  has: giveToken(buyer);
  says: releaseTokensTo takes ETH through takeEther and gives tokens through giveToken
  for:
  - notes
- id: takeether
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 283
  - 287
  has: require( now < endTime );
  says: takeEther requires the sale not to have ended (now < endTime)
  for:
  - what
- id: give
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 314
  - 315
  has: require( pendingTokenUser[_buyer] > 0 );
  says: giveToken requires a pending token balance for the buyer
  for:
  - notes
- id: soldupdate
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  line: 320
  has: soldTokens = soldTokens.add(pendingTokenUser[_buyer]);
  says: soldTokens is incremented only in giveToken
  for:
  - notes
- id: fallback
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 271
  - 279
  has: takeEther(msg.sender);
  says: the fallback takes ETH through takeEther and does not call giveToken
  for:
  - notes
- id: already
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 159
  - 161
  has: require(totalPayed <= maxAmount);
  says: buyImplementation caps alreadyPayed[buyerId] + msg.value at maxAmount
  for:
  - notes
- id: rcctor
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  lines:
  - 187
  - 207
  has: KYCBase(kycSigner)
  says: the RC constructor passes its kycSigner argument to KYCBase
  for:
  - notes
- id: init
  source: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  file: RC.sol
  line: 202
  has: remainingTokens = _remainingTokens;
  says: the constructor sets remainingTokens from its _remainingTokens argument
  for:
  - notes
- id: ts-rc
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rc(address)(bool)
  args:
  - '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  is: true
  says: the token sale accepts this contract as an authorised sale (rc)
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  is: '0'
  says: this contract holds no ETH at the block
  for:
  - notes
- id: ended
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: ended()(bool)
  is: true
  says: ended() is true at the block
  for:
  - evidence-3
  - what
- id: endtime
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: endTime()(uint256)
  is: '1529704799'
  says: endTime() returns 1529704799, in June 2018
  for:
  - evidence-3
  - what
- id: remaining
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: remainingTokens()(uint256)
  is: '4963714571728807894827490'
  says: remainingTokens() is 4,963,714.571728807894827490 at the block
  for:
  - what
- id: sold
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: soldTokens()(uint256)
  is: '36285428271192105172510'
  says: 'soldTokens() is 36,285.428271192105172510: the signed path delivered tokens'
  for:
  - evidence-3
- id: minimum
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: etherMinimum()(uint256)
  is: '1000000000000000000'
  says: etherMinimum() is 1 ETH
  for:
  - what
- id: ts
  storage: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  slot: '0x2'
  is: '0x000000000000000000000000c1cf194c1449713bf811a93f4e1a6211c1713e34'
  says: storage slot 2 holds the TokenSale address 0xc1cf...3e34
  for:
  - admin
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
  - evidence-3
  - what
- id: set-owner
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: the token sale's owner can call setTime with a new end time
  for:
  - evidence-3
  - what
- id: set-other
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: a call to setTime from another account reverts
  for:
  - what
- id: signer1
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: 0xdd5e...0520 is a KYC signer at the block
  for:
  - evidence-2
- id: signer2
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: 0x4e31...ab86 is a KYC signer at the block
  for:
  - evidence-2
- id: zero
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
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
  says: signer 0xdd5e...0520 has no code at the block
  for:
  - evidence-2
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: signer 0x4e31...ab86 has no code at the block
  for:
  - evidence-2
- id: signer1-nonce
  nonce: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: 0
  says: signer 0xdd5e...0520 has never sent a transaction
  for:
  - notes
- id: signer2-nonce
  nonce: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: 0
  says: signer 0x4e31...ab86 has never sent a transaction
  for:
  - notes
- id: signer-send
  call: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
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
- id: no1271
  bytecode: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: gas-all
  bytecode: '0xc652219977dc5a8fc5534f5b8303a1605c6d0970'
  has: 6000865af11515610f23
  says: the ecrecover call forwards all remaining gas (GAS CALL) and jumps on failure
  for:
  - notes
- id: ts-rate
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rateContract()(address)
  is: '0xaf0e27602eaa73fdf4849806d75bdfc77fb95217'
  says: the token sale's rate contract is 0xaf0e...5217
  for:
  - notes
- id: rate-read
  call: '0xaf0e27602eaa73fdf4849806d75bdfc77fb95217'
  fn: readRate(string)(uint256)
  args:
  - usd
  is: '476993000000000000000'
  says: the rate contract answers readRate(usd) = 476,993e18
  for:
  - what
- id: ts-token
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: tokenContract()(address)
  is: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  says: the token sale's token is 0x7025...b29d
  for:
  - notes
- id: ts-tokens
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  is: '105022276963762644145076'
  says: the token sale holds 105,022.276963762644145076 tokens
  for:
  - what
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
- who: r-c6522199, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RC 0xc6522199 (MasterXriba XRA sale): buyTokens and buyTokensFor take an ECDSA KYC signature recovering
    to one of two signers set only in the KYCBase constructor (no setter); the sale is dormant at the block (endTime
    1529704799, ended() true) but the live TokenSale owner can call setTime to reopen it. Migration notice (PQ-17,
    INFORMATIONAL, impact liveness, unfixed third-party): if a signer''s account takes real code, buyers who submit
    its signature lose the purchase while the signer loses nothing. Fix: redeploy with a new KYC signer set, or
    have the owner keep the sale closed, before a signer''s account takes real code. Author and refuter agree; no
    correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: buyImplementation recovers ecrecover to the constructor-fixed KYC signer set, sale ended but owner setTime reopens it; buyers lose, third-party"
  claims: "3a6a0e118af00ba64d7f12f0cd5c3dcb52b7b1742c68c48884bb8d985e3f298d"
related: []
---

## What happens

Buyers call buyTokens with a KYC signer's signature, checked against signers fixed at deployment. The sale ended in 2018; the token sale owner can reopen it with setTime. Real code at a signer makes its signature fail: the buyer loses, not the signer, and cannot make the signer's account vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0xc652219977dc5a8fc5534f5b8303a1605c6d0970#code) hashes the buyer, buyerId and maxAmount, recovers the signer with ECDSA and reverts unless isKycSigner holds it.
- The constructor writes isKycSigner; [0xdd5e…0520](https://etherscan.io/address/0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520) and [0x4e31…ab86](https://etherscan.io/address/0x4e315e5de2abbf7b745d9628ee60e4355c0fab86) are signers and have no code at the block.
- The sale ended in June 2018 after 36,285 tokens were sold through this contract; the token sale's [owner](https://etherscan.io/address/0xa24c2da4ab12d8192db7a8277d23bad7360196d0) can call setTime for a new end time.

## Reviewer notes

### Mechanism

RC is the Eidoo ICO engine for the MasterXriba (XRA) sale, not a proxy or upgradeable. buyTokens (144-148) passes msg.sender as buyer; buyTokensFor (137-142) needs buyer == msg.sender (131-135). buyImplementation (150-165) hashes ("Eidoo icoengine authorization", address(0), buyerAddress, buyerId, maxAmount), recovers signer with ecrecover and reverts unless isKycSigner[signer]. isKycSigner (116) is written only in the KYCBase constructor (121-125) from kycSigners; no other assignment, no setter, no owner(), no upgrade path. releaseTokensTo (236-240) takes ETH via takeEther (283-312, needing now < endTime) and gives tokens via giveToken (314-325, needing pendingTokenUser > 0). At the block: endTime 1529704799, ended() true, remainingTokens 4,963,714.57, soldTokens 36,285.43 (only giveToken increments it: the signed path delivered tokens). Slot 2 is TokenSale 0xc1cf...3e34; its owner 0xa24c...96d0 (EOA, nonce 327) alone can call setTime (222-230), so the sale is dormant, not closed. Signers 0xdd5e...0520 and 0x4e31...ab86 are in isKycSigner, no code, nonce 0. Under the amended EIP-8151 ecrecover returns nothing for real code; Solidity 0.4.23 yields address(0), isKycSigner[0] is false, so it reverts. The buyer sends the call, nothing calls the signer's account, and the signer does not lose: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: only isKycSigner[ecrecover(...)] (153-157); no 1626ba7e selector.
- Ruled out: setter: isKycSigner is set only in the constructor (123); no other assignment, no proxy, no owner().
- Ruled out: closed for good: setTime (222-230) lets tokenSaleContract.owner() (0xa24c…96d0, EOA, nonce 327) set a new end time; the call succeeds from that address and reverts from another, so the path is dormant, not closed. Its rate contract answers and it holds tokens.
- Ruled out: direct path: the fallback (271-279) only records pending tokens; giveToken is reached only from the signed buyImplementation.
- Ruled out: PQ-15: the signature is checked in the same call that delivers tokens.
- Ruled out: fixed gas: ecrecover is called with GAS, not a constant (6000865af11515610f23).
- Ruled out: cap: alreadyPayed[buyerId] + msg.value <= maxAmount (159-161), signed; remainingTokens and etherMinimum (1 ETH) are the other guards.
- Ruled out: pending balances: giveToken needs pendingTokenUser[buyer] > 0 (set only by takeEther); remainingTokens + soldTokens equal the constructor's 5,000,000, so none is pending.
- Ruled out: copies: none listed; the deployed RC instance, not an implementation.
- Ruled out: activity: not established; no use leads.
- Ruled out: amended vouch: the buyer sends the call and nothing calls the signer's account, so its code cannot run first and no vouch is set; the signer does not lose.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
