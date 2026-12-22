---
id: cbz-staking-d1a53bfb-fixed-signer
format: 2
title: Stakers lose signed score boosts if the fixed Creator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the Creator takes real code; stakers then lose signed score boosts and no setter
  replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  name: CBZ_Staking
  code: verified
  code_url: https://etherscan.io/address/0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the Creator account an EOA or EIP-7702 delegation while scores are used, or deploy a new staking contract
  with a replaceable signer.
evidence_level: source
checks:
- id: harvest
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1852
  has: require(verifyScore(Creator, score, at, nonce, data), "Not allowed");
  says: harvestFlowers requires a signature by Creator for a nonzero score
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1850
  has: if(score != 0){
  says: the signature check runs only when the score is nonzero
  for:
  - what
- id: verify
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1219
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address is compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1162
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: digest
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  lines:
  - 1201
  - 1207
  has: return keccak256(abi.encodePacked(amount, at, _nonce));
  says: the signed message is the score, at and nonce, with no sender
  for:
  - notes
- id: window
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1216
  has: if(at + 86400 > block.timestamp){
  says: the signature is accepted only while at is within one day
  for:
  - notes
- id: growth
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1815
  has: actionreward * _score
  says: the score raises the staker's growth rate
  for:
  - what
- id: creator-var
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1480
  has: address internal Creator;
  says: Creator is a stored address in the contract
  for:
  - notes
- id: creator-set
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1670
  has: Creator = msg.sender;
  says: the constructor sets Creator to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setters
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  lines:
  - 1886
  - 1904
  has: function setMinimumHarvest(uint256 _newValue) public onlyCreator
  says: the settings functions are onlyCreator and change reward parameters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlycreator
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1643
  has: require(msg.sender == Creator, string.concat(cbzStaking,"Only Creator Function"));
  says: only Creator can call the onlyCreator settings functions
  for:
  - action
  - justification
- id: creator-slot
  storage: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  slot: 4
  is: '0x716683d3906e8673a98ce560e07312f69a7046a5'
  says: the stored Creator address is 0x716683d3906e8673a98ce560e07312f69a7046a5
  for:
  - action
- id: creator-code
  code: '0x716683d3906e8673a98ce560e07312f69a7046a5'
  is: empty
  bytes: 0
  says: the Creator account has no code at the block
  for:
  - notes
- id: creator-nonce
  nonce: '0x716683d3906e8673a98ce560e07312f69a7046a5'
  is: 140
  says: the Creator account has sent 140 transactions
  for:
  - notes
- id: stakers-len
  storage: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  slot: 1
  is: 22
  says: the staker array holds 22 entries
  for:
  - evidence-3
- id: staker0
  call: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  fn: stakers(address)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xdec111eca4e1d4f7382d9134b27cc88ddaf8b02c'
  is:
  - 1
  - 8
  - 2
  - 1676934935
  - 1696619123
  - 1743709523
  - 0
  - 0
  - 0
  - 55324
  - 100
  - 300
  says: the first staker record shows 2 Seeds staked and claimed Flowers
  for:
  - notes
- id: cornerboyz
  call: '0x85be9de7a369850a964616a2c04d79000d168dea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  is: 65
  says: the contract holds 65 CornerBoyz NFTs
  for:
  - evidence-3
- id: seeds
  call: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  is: 32
  says: the contract holds 32 Seeds NFTs
  for:
  - evidence-3
- id: lastnonce
  call: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  fn: lastNonce()(uint256)
  is: 30
  says: the highest score nonce recorded is 30
  for:
  - notes
- id: impl-slot
  storage: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo selector
  for:
  - notes
- id: params
  call: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  fn: staking_parameters()(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - false
  - false
  - 100000000000000
  - 2592000
  - 1
  - 420
  - 1
  - 420
  - 86400
  - 10
  - 0
  says: the reward parameters hold their initial values
  for:
  - notes
- id: caller
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1840
  has: Staker storage staker = stakers[msg.sender];
  says: harvestFlowers acts on the caller's own staker record
  for:
  - justification
  - what
- id: mint
  source: '0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816'
  file: CBZ_Staking.sol
  line: 1882
  has: Flowers.mint(msg.sender, seedrewards);
  says: harvestFlowers mints the harvest to the caller
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1a53bfb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern / unfixed: PQ-17 is marked Fixed by: vouch, but the card has no `unfixed`; its own sentences
    show the exception (stakers submit the fixed Creator key''s score signature in their own harvestFlowers call
    and lose the boost when Creator takes real code, while Creator does not lose and cannot vouch in the staker''s
    transaction), so the card must say `unfixed: third-party`.; what-1/what-2: What happens does not say that the
    staker, not the signer, sends harvestFlowers and submits Creator''s sign (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CBZ Staking 0xd1a53bfb: harvestFlowers takes a Creator-signed score (score, at, nonce), recovered
    with ecrecover and compared with Creator fixed in the constructor (no setter, no upgrade); a zero score skips
    the check. The path is live (22 stakers, 2 Seeds staked, lastNonce 30). Refuter objection accepted: harvestFlowers
    acts on stakers[msg.sender] and mints to msg.sender, so Creator sending it cannot make a staker''s harvest work;
    the staker submits Creator''s signature and loses while Creator loses nothing, so the card now carries unfixed:
    third-party and what-2/mechanism/ruled_out say so, with caller and mint source checks added. Migration notice
    (PQ-17, INFORMATIONAL, impact liveness). Fix: keep the Creator account an EOA or EIP-7702 delegation while scores
    are used, or deploy a new staking contract with a replaceable signer.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: harvestFlowers compares ecrecover to the constructor-fixed Creator and acts on stakers[msg.sender], so Creator cannot make a staker's harvest work; third-party"
  claims: "ff82d2ba9c94ffaa7dd1ce243a0ed80972d7e553f50e9c60173e8d4419b6a6ce"
related: []
---

## What happens

Stakers harvest Flower rewards with a Creator-signed score. harvestFlowers recovers the signer and requires it to equal Creator, fixed in the constructor. A staker submits Creator's score and loses it if Creator's account takes real code; it cannot make Creator vouch. Zero score skips the check.

## Evidence

- [Verified source](https://etherscan.io/address/0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816#code): harvestFlowers recovers the score signer with ecrecover and requires it to equal Creator.
- [Verified source](https://etherscan.io/address/0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816#code): Creator is set in the constructor, and the settings functions do not replace it.
- The [contract](https://etherscan.io/address/0xd1a53bfbff6e36b1e1436b2029582e6bc86e2816#code) holds 65 CornerBoyz and 32 Seeds NFTs and has 22 registered stakers.

## Reviewer notes

### Mechanism

harvestFlowers (1838-1884) is public and takes score, at, nonce and data. For a nonzero score it calls lognonce(nonce) and requires verifyScore(Creator, score, at, nonce, data) (1850-1853). verifyScore (1209-1224) accepts only while at + 86400 > block.timestamp, hashes keccak256(abi.encodePacked(score, at, nonce)) (1201-1207), prefixes the Ethereum signed message header (1140-1153), recovers with ecrecover (1162), and compares with Creator (1219). Creator (line 1480) is assigned msg.sender in the constructor (1669-1671); nothing else writes it, and the contract is not a proxy or upgradeable. At the block Creator is 0x716683d3906e8673a98ce560e07312f69a7046a5 (slot 4), an EOA with nonce 140 and no code. The path is live: harvestFlowers is public, no pause flag, 22 stakers registered, a staker record shows 2 Seeds staked, the contract holds 65 CornerBoyz and 32 Seeds NFTs, lastNonce is 30; the only setters (1886-1904) are onlyCreator and change reward parameters. Under EIP-8151 ecrecover returns nothing once Creator has real code, so verifyScore returns false and harvestFlowers reverts for a nonzero score; a zero score skips the check (1850). harvestFlowers acts on stakers[msg.sender] and mints to msg.sender (1840, 1882), so the Creator cannot make a staker's harvest work by sending it: the staker submits Creator's signature and loses while Creator loses nothing, unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifyScore only calls ecrecover and compares the recovered address to Creator (lines 1209-1224, 1155-1163); there is no contract-signature branch.
- Ruled out: Replacing Creator: the only assignment in the verified source is the constructor (line 1670); the settings functions (lines 1886-1904) change reward parameters; the EIP-1967 implementation slot is 0 and the upgradeTo selector is absent.
- Ruled out: Direct path: harvestFlowers skips the signature check only when score == 0 (line 1850); a nonzero score requires the Creator signature.
- Ruled out: Closed path: the verified source has no pause flag or closed state; 22 stakers are registered and the contract holds their 65 CornerBoyz and 32 Seeds NFTs; lastNonce is 30. The Creator's onlyCreator setters (lines 1886-1904) change reward parameters only, so the signed path is live at the block.
- Ruled out: Gas: ecrecover is called without a fixed gas limit (line 1162), so the change's gas price does not fail a call here.
- Ruled out: unfixed: the signed message does not bind msg.sender, but harvestFlowers acts on stakers[msg.sender] and mints to the caller (1840, 1882), so Creator sending it cannot make a staker's harvest work; the staker submits the signature and loses while Creator loses nothing: third-party (#3442, #3437; #4275).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
