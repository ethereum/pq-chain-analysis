---
id: coincrowdreservedcontract-a41ed971-fixed-signer
format: 2
title: CoinCrowd buyers lose purchases if both fixed KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if both signers' accounts take real code; buyers cannot make them vouch and no function
  replaces the keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa41ed97158fd5274be009a247273d6e261878977'
  name: CoinCrowdReservedContract
  code: verified
  code_url: https://etherscan.io/address/0xa41ed97158fd5274be009a247273d6e261878977#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with replaceable KYC signer keys before both KYC signer accounts take real
  code.
evidence_level: source
checks:
- id: buy
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 56
  has: function buyTokens(bytes32 buyerId, uint maxAmount, uint8 v, bytes32 r, bytes32 s) public payable returns
    (bool) {
  says: a buyer submits the KYC signature with buyTokens
  for:
  - evidence-1
  - what
- id: buyer
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 57
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens passes the caller as the buyer
  for:
  - what
- id: hasher
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 62
  has: bytes32 hash = hasher ( _buyerAddress,  _buyerId,  _maxAmount );
  says: the signed hash covers the buyer, buyer id and max amount
  for:
  - evidence-1
- id: recover
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 63
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: the KYC signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 65
  has: require( isKycSigner[signer], "isKycSigner[signer]");
  says: the recovered address must be a stored KYC signer
  for:
  - evidence-1
  - justification
  - what
- id: signer1
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 49
  has: isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true;
  says: the constructor sets the first KYC signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer2
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 50
  has: isKycSigner[0x3b3f379e49cD95937121567EE696dB6657861FB0] = true;
  says: the constructor sets the second KYC signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: constructor
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  lines:
  - 48
  - 51
  has: constructor() internal {
  says: the constructor sets both signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setter
  selector: '0xa41ed97158fd5274be009a247273d6e261878977'
  fn: setKycSigner(address)
  absent: true
  says: the runtime code has no setKycSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0xa41ed97158fd5274be009a247273d6e261878977'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: kyc1
  call: '0xa41ed97158fd5274be009a247273d6e261878977'
  fn: isKycSigner(address)(bool)
  args:
  - '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: true
  says: the first constructor signer is an active KYC signer at the block
  for:
  - evidence-2
  - what
- id: kyc2
  call: '0xa41ed97158fd5274be009a247273d6e261878977'
  fn: isKycSigner(address)(bool)
  args:
  - '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: true
  says: the second constructor signer is an active KYC signer at the block
  for:
  - evidence-2
  - what
- id: kyc-zero
  call: '0xa41ed97158fd5274be009a247273d6e261878977'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero, which ecrecover returns when it recovers nothing, is not a KYC signer
  for:
  - what
- id: signer1-code
  code: '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: empty
  says: the first signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer2-code
  code: '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: empty
  says: the second signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer1-nonce
  nonce: '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: 0
  says: the first signer account has never sent a transaction
  for:
  - notes
- id: signer2-nonce
  nonce: '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: 0
  says: the second signer account has never sent a transaction
  for:
  - notes
- id: origin
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 95
  has: require ( msg.sender == tx.origin, "msg.sender == tx.orgin" );
  says: the buyer must be the transaction origin
  for:
  - what
- id: burn
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 100
  has: xcc.originBurn(xcc_amount);
  says: the contract burns the buyer's XCC through the token
  for:
  - evidence-3
  - what
- id: send
  source: '0xa41ed97158fd5274be009a247273d6e261878977'
  file: CoinCrowdReservedContract.sol
  line: 101
  has: tokenSaleContract.sendTokens(_buyer, xcc_amount);
  says: the contract sends tokens through the sale contract
  for:
  - evidence-3
  - what
- id: originburn
  source: '0x4d829f8c92a6691c56300d020c9e0db984cfe2ba'
  file: CoinCrowdToken.sol
  line: 426
  has: function originBurn(uint256 _value) onlyAuthorized public returns(bool) {
  says: the XCC token's originBurn requires an authorized caller
  for:
  - evidence-3
  - what
- id: onlyauth
  source: '0x4d829f8c92a6691c56300d020c9e0db984cfe2ba'
  file: CoinCrowdToken.sol
  lines:
  - 97
  - 98
  has: require(authorized[msg.sender]);
  says: the XCC token requires the caller to be authorized
  for:
  - evidence-3
  - what
- id: xcc-auth
  call: '0x4d829f8c92a6691c56300d020c9e0db984cfe2ba'
  fn: authorized(address)(bool)
  args:
  - '0xa41ed97158fd5274be009a247273d6e261878977'
  is: false
  says: this contract is not an authorized caller of the XCC token
  for:
  - evidence-3
  - what
- id: sendtokens
  source: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  file: TokedoDaico.sol
  line: 320
  has: function sendTokens(address _buyer, uint256 _amount) onlyRC public returns(bool) {
  says: the sale contract's sendTokens requires a registered RC caller
  for:
  - evidence-3
  - what
- id: onlyrc
  source: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  file: TokedoDaico.sol
  lines:
  - 310
  - 311
  has: require( rc[msg.sender], "rc[msg.sender]" );
  says: the sale contract requires the caller to be a registered RC
  for:
  - evidence-3
  - what
- id: sale-rc
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: rc(address)(bool)
  args:
  - '0xa41ed97158fd5274be009a247273d6e261878977'
  is: false
  says: this contract is not a registered RC of the sale contract
  for:
  - evidence-3
  - what
- id: xcc-owner
  call: '0x4d829f8c92a6691c56300d020c9e0db984cfe2ba'
  fn: owner()(address)
  is: '0x6863b16d476d1975e3f9c1aa494148678a1e13c1'
  says: the owner that can authorize this contract in the XCC token
  for:
  - evidence-3
- id: xcc-set
  selector: '0x4d829f8c92a6691c56300d020c9e0db984cfe2ba'
  fn: setAuthorized(address,bool)
  says: the XCC owner can authorize a caller with setAuthorized
  for:
  - evidence-3
- id: xcc-owner-nonce
  nonce: '0x6863b16d476d1975e3f9c1aa494148678a1e13c1'
  is: 675
  says: the XCC owner account is live, with 675 transactions
  for:
  - evidence-3
- id: xcc-owner-code
  code: '0x6863b16d476d1975e3f9c1aa494148678a1e13c1'
  is: delegation
  says: the XCC owner account carries an EIP-7702 delegation
  for:
  - notes
- id: sale-owner
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: owner()(address)
  is: '0x644a7ba576a1132765625133d311419b72570053'
  says: the owner that can register this contract in the sale
  for:
  - evidence-3
- id: sale-addrc
  selector: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: addRC(address)
  says: the sale owner can register a caller with addRC
  for:
  - evidence-3
- id: sale-owner-nonce
  nonce: '0x644a7ba576a1132765625133d311419b72570053'
  is: 65
  says: the sale owner account is live, with 65 transactions
  for:
  - evidence-3
- id: sale-owner-code
  code: '0x644a7ba576a1132765625133d311419b72570053'
  is: empty
  says: the sale owner account has no code at the block
  for:
  - notes
- id: impl-slot
  storage: '0xa41ed97158fd5274be009a247273d6e261878977'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: no EIP-1967 implementation slot is set
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa41ed97158fd5274be009a247273d6e261878977'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: code
  code: '0xa41ed97158fd5274be009a247273d6e261878977'
  is: contract
  bytes: 2550
  says: the address runs 2,550 bytes of code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa41ed971, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoinCrowdReservedContract sells XCC through buyTokens only when ecrecover recovers one of two KYC
    signer keys set in the constructor and isKycSigner[signer] is true. Kept as PQ-17 fixed-signer, INFORMATIONAL,
    impact liveness, unfixed third-party: buyers send the KYC signature and lose the purchase if both signer accounts
    take real code; the signers lose nothing and cannot vouch in the buyer''s call. isKycSigner is written only
    in the constructor and no function replaces the keys. The path is dormant at the block because authorized[this]
    on the XCC token and rc[this] on the sale are false, and both owners are live accounts that can set them. The
    refuter agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens recovers the KYC signer with ecrecover and requires isKycSigner[signer]; the two signer keys are set only in the constructor and no function replaces them, so once both take real code the buyer's purchase reverts while the signers lose nothing (unfixed third-party); the path is dormant but both owners are live with setAuthorized and addRC."
  claims: "c33a1cea17a29bc4802aa21385a65bdda709b98ca20af9a348ea5d37d4f2a685"
related: []
---

## What happens

buyTokens takes a KYC signature from two fixed keys. If both signers' accounts take real code, recovery returns nothing; purchases fail; the buyer loses, not the signer. Buyers send it, so the signer cannot vouch; warming only changes gas. It is dormant: the XCC token and sale reject it as caller.

## Evidence

- [Verified source](https://etherscan.io/address/0xa41ed97158fd5274be009a247273d6e261878977#code): buyTokens recovers the KYC signer with ecrecover and requires isKycSigner[signer].
- [Constructor](https://etherscan.io/address/0xa41ed97158fd5274be009a247273d6e261878977#code): the two KYC signer keys are set in the constructor; no function writes isKycSigner.
- [XCC token](https://etherscan.io/address/0x4d829f8c92a6691c56300d020c9e0db984cfe2ba#code) and [sale](https://etherscan.io/address/0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7#code) reject it as caller; their owners can change that.

## Reviewer notes

### Mechanism

buyTokens (CoinCrowdReservedContract.sol lines 56-58) calls buyImplementation with msg.sender as the buyer (line 57). buyImplementation hashes keccak256(abi.encodePacked("Atomax authorization:", address(this), buyer, buyerId, maxAmount)) (lines 62, 76-78), recovers the signer with ecrecover (line 63) and requires isKycSigner[signer] (line 65). isKycSigner is written only in the AtomaxKyc constructor (lines 48-51); the runtime code has one SSTORE, for alreadyPayed (line 69). It then records alreadyPayed[buyerId] and calls releaseTokensTo(msg.sender) (line 72), which requires msg.sender == tx.origin (line 95), burns the caller's XCC via xcc.originBurn (line 100) and calls tokenSaleContract.sendTokens (line 101). Under EIP-8151 ecrecover returns empty output for an account with real code; the output word is zeroed, so the address is address(0), isKycSigner[address(0)] is false, and line 65 reverts once a signer's account has real code (the other key still works). At block 26,438,999 both signers are EOAs with nonce 0; authorized[this] and rc[this] are false, so the purchase path is dormant until the XCC owner (0x6863...13c1, nonce 675) calls setAuthorized and the sale owner (0x644A...0053, nonce 65) calls addRC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ecrecover is called directly (line 63) and isKycSigner[signer] checked (line 65); no isValidSignature selector.
- Ruled out: a function that replaces a signer key: isKycSigner is written only in the constructor (lines 48-51); one SSTORE in the runtime code (alreadyPayed, line 69), no DELEGATECALL, no setKycSigner selector.
- Ruled out: a fixed gas amount: the runtime forwards all gas to the precompile (GAS then CALL), so nothing fails without migration.
- Ruled out: the signer can send the checking transaction itself: buyTokens passes msg.sender as the buyer (line 57) and releaseTokensTo requires msg.sender == tx.origin (line 95), so a signer sending it would buy for itself.
- Ruled out: a path closed for good: the XCC token and sale reject this contract (authorized and rc false), but the XCC owner can call setAuthorized and the sale owner addRC, both live (nonces 675, 65), so it is dormant, not closed.
- Ruled out: a direct purchase without the KYC signature: the sale has no buy function; sendTokens and forwardEther are onlyRC, withdrawTokens onlyOwner.
- Ruled out: a signature another party holds and the contract checks later: the signature is checked in the same call that burns the XCC and sends the tokens.
- Ruled out: copies: none (copies 1); the address is the deployed contract itself, not an implementation or clone: no DELEGATECALL, EIP-1967 implementation slot 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
