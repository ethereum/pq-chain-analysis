---
id: liquiditybondlockerv3-ff9ce80e-rotate-signer-before-migrating
format: 2
title: New bond locks stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner Safe can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  name: LiquidityBondLockerV3
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code
  proxy_of: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x242e28250e01c5440f3040009d432a41ec70b6e9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  line: 420
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: each lock approval is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  line: 422
  has: 'require(recoveredSigner == signer, "LiquidityBondLocker: Invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hashed
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 416
  - 418
  has: abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)
  says: the signed message binds the bond's base position, the amounts, this contract, the nonce and the caller
  for:
  - notes
- id: ecdsa-op
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature library recovers through the ecrecover opcode, which charges schedule gas and gives the precompile
    no fixed amount
  for:
  - what
- id: erc1271
  selector: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: setter
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 634
  - 641
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner replaces the stored key and needs the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: owner()(address)
  is: '0x60Ce6F9071462af38Ad20aA22D9934A528D97ec5'
  says: the owner that can call setSigner is the Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0x60ce6f9071462af38ad20aa22d9934a528d97ec5'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 of its owners
  for:
  - evidence-2
- id: signer
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: signer()(address)
  is: '0x300b46f9dD871D2acA4f36a833f02274B3989912'
  says: the stored signer key is set
  for:
  - notes
- id: signer-code
  code: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: nonce-now
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: nonce()(uint256)
  is: 10
  says: 10 signed lock approvals have been accepted in total
  for:
  - what
- id: nonce-last
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: nonce()(uint256)
  is: 10
  at: 24550000
  says: the nonce was already 10 at block 24,550,000, so no lock was accepted in the 1,888,999 blocks after it
  for:
  - what
- id: nonce-before
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: nonce()(uint256)
  is: 9
  at: 24525000
  says: the 10th lock was accepted between blocks 24,525,000 and 24,550,000
  for:
  - what
- id: paused
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: base-1
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: basePositions(uint256)(uint256)
  args:
  - '1'
  is: 7
  says: bond 1 has the base position its lock path requires
  for:
  - notes
- id: base-2
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: basePositions(uint256)(uint256)
  args:
  - '2'
  is: 5
  says: bond 2 has one too
  for:
  - notes
- id: bond-1
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: bonds(uint256)(uint256,address,address,address,uint256,uint256,int24,int24,uint256,uint256,uint256,uint256,uint256,bool,address,bool)
  args:
  - '1'
  is:
  - 1
  - '0xaf05a0f6cae12da1a1d5967938e6f44cf46e1099'
  - '0x044e874f23f9a7e5dad696554a116c4bb62fecb7'
  - '0x411099c0b413f4feddb10edf6a8be63bd321311c'
  - 50000000
  - 3000
  - -887220
  - 887220
  - 0
  - 0
  - 1
  - 2395699200
  - 10000
  - true
  - '0x3b5b6861b6bcbf898f7286bd330589059e7acdfb'
  - true
  says: bond 1 is active on this copy
  for:
  - notes
- id: bond-2
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: bonds(uint256)(uint256,address,address,address,uint256,uint256,int24,int24,uint256,uint256,uint256,uint256,uint256,bool,address,bool)
  args:
  - '2'
  is:
  - 2
  - '0x318161d4d892003479bcd8aec6319f6a5939fe98'
  - '0x044e874f23f9a7e5dad696554a116c4bb62fecb7'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 50000000
  - 3000
  - -887220
  - 887220
  - 0
  - 0
  - 1
  - 2395699200
  - 10000
  - true
  - '0x2d30c2b3e4168d8d46526f657717781aff61fd25'
  - true
  says: bond 2 is active too
  for:
  - notes
- id: unlock
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 312
  - 316
  has: 'require(lpBond.ownerOf(_lpBondTokenId) == _msgSender(), "LiquidityBondLocker: Not owner");'
  says: unlocking checks the caller owns the position's bond NFT
  for:
  - evidence-3
- id: unlock-body
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 312
  - 348
  has: emit PositionUnlocked(_lpBondTokenId, uniswapV3PositionId, bond.bondId, _msgSender());
  says: the whole unlock body, pinned from its first line to this last statement, never verifies a signature
  for:
  - evidence-3
- id: pull
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  line: 270
  has: curToken0.transferFrom(_msgSender(), address(this), _amount0 * numberOfBonds);
  says: a lock pulls the caller's own tokens through the contract
  for:
  - whose
- id: rewards
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  line: 340
  has: gmi.transfer(_msgSender(), rewards0);
  says: rewards are paid from the contract's GMI to the caller
  for:
  - whose
- id: gmi-token
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: gmi()(address)
  is: '0x044E874f23F9a7e5Dad696554A116C4Bb62fEcB7'
  says: the rewards token this copy pays is the GMI at 0x044e874f
  for:
  - notes
- id: gmi-balance
  call: '0x044e874f23f9a7e5dad696554a116c4bb62fecb7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  is: 886565421157917
  says: the copy holds 886,565,421,157,917 of GMI's smallest units, the pool rewards are paid from
  for:
  - whose
- id: gmi-decimals
  call: '0x044e874f23f9a7e5dad696554a116c4bb62fecb7'
  fn: decimals()(uint8)
  is: 18
  says: GMI has 18 decimals, so the balance is about 0.0009 GMI
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  is: 0
  says: the copy holds no ETH
  for:
  - notes
- id: team
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  line: 25
  has: '@author Energi Core'
  says: the verified source names Energi Core as its author
  for:
  - project
- id: impl-owner
  call: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation alone is uninitialized
  for:
  - notes
- id: impl-signer
  call: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set on the implementation itself
  for:
  - notes
- id: impl-nonce
  call: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  fn: nonce()(uint256)
  is: 0
  says: the implementation itself has accepted no locks
  for:
  - notes
- id: impl-slot
  storage: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  says: the proxy's implementation slot points to LiquidityBondLockerV3
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ff9ce80e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Energi LiquidityBondLockerV3 copy 0xff9ce80e (PQ-17, INFORMATIONAL): a second transparent proxy
    of the verified implementation 0x314b6002 (the sibling 0xa656327c is separately carded) whose lockPositionChild
    is its only signature check - an ECDSA approval recovered and required to equal the stored signer 0x300b46f9
    (no ERC-1271 selector); setSigner is owner-guarded and the owner Safe 0x60ce6f90 (threshold 3) is alive, so
    the key can rotate before its account takes real code. The copy is dormant but open: 10 locks accepted in all,
    the nonce frozen at 10 since block 24,550,000 (2026-02-27), none in the 1,888,999 blocks to the pinned block,
    while the path is open (not paused, bond 1 active with its base position) and unlocks need no signature; it
    holds only about 0.0009 GMI and no ETH. The signed message binds address(this), so this card is this proxy alone.
    Row added in review from the sibling row''s author finding; refuter agreed with no objections (its own re-reads:
    single nonce increment, signer set and codeless, owner Safe alive at Safe nonce 8). Settled re-rated from LOW
    to INFORMATIONAL: a migration notice - the break needs the signer account itself to take code, and the owner
    can rotate the key first.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source pins the only signed path: lockPositionChild recovers and requires the stored signer (lines 420-422), setSigner is owner-only (634-641); the nonce is frozen at 10 since block 24,550,000."
  claims: "d547032700084e1231bb7796d87a4e53f50b49c4be8f8770cbc74623a74829c0"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the lock approval recovers to the stored signer, the owner Safe holds the setter, and the dormancy nonce chain holds."
  claims: "d5e15af5aedd77d339d7d770de4b260d14ce5db5f75ee79ebffe406f64e509a8"
related: []
---

## What happens

Users lock bond positions through an approval signed by the stored signer key. This contract accepted 10, none in the 1.88 million blocks before the finding's block. If that key's account takes real code, locking stops until the owner Safe sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) recovers each lock approval with ECDSA and requires it to match the stored signer.
- setSigner replaces the key; a [Safe that needs 3 owners](https://etherscan.io/address/0x60ce6f9071462af38ad20aa22d9934a528d97ec5) owns this contract.
- [The same code](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) lets a user unlock a position by owning its bond NFT; no signature is checked.

## Reviewer notes

### Mechanism

The proxy is a transparent upgradeable proxy whose slot reads LiquidityBondLockerV3 (0x314b6002). lockPositionChild (lines 212-305) is the only function that checks the stored key: it requires the signer to be set (line 223), the bond to be active with a base position, then increments nonce (line 236) and calls _verifySignature (lines 410-423). That hashes (basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender), wraps it as an Ethereum signed message and recovers it with OpenZeppelin ECDSA, which uses the ecrecover opcode (ECDSA.sol, line 148), and requires the result to equal the stored signer (line 422). Under EIP-8151 an account with real code recovers to the zero address and the call reverts; an EIP-7702 delegation still recovers. The signed message binds address(this), so a signature made for another proxy of this code does not pass here. setSigner (lines 634-641, onlyOwner) replaces the key; owner() is the Safe 0x60ce6f90, threshold 3. unlockPosition (lines 312-348) checks only NFT ownership and lock state; it never verifies a signature. At the block the signer 0x300b46f9 has no code and nonce is 10 (9 at 24,525,000, 10 by 24,550,000, 2026-02-27): the last signed lock was accepted by then, none since. The copy holds 886,565,421,157,917 of GMI's smallest units (18 decimals, about 0.0009 GMI), the pool rewards are paid from, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the check only recovers with ECDSA and compares with the stored signer (lines 410-423), and the final ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A gas amount fixed in the code that EIP-8151 alone breaks: the signature library recovers through the ecrecover opcode (ECDSA.sol, line 148), and the dossier lists no replays for this family.
- Ruled out: A closed path: the contract is not paused, bonds 1 and 2 are active with their base positions, and the stored signer is set with no code.
- Ruled out: The old note's parties, re-read at the block: signer 0x300b46f9 and owner 0x60ce6f90, a Safe that needs 3 owners; both match.
- Ruled out: The implementation 0x314b6002 runs only behind proxies: alone it is uninitialized (owner, signer and nonce all zero); this card is the proxy in use.
- Ruled out: The copy 0xa656327c runs the same implementation but is a separate row; the signed message binds address(this) (lines 416-418), so their approvals are not interchangeable.
- Ruled out: A lock path without a signature: lockPositionChild is the only lock function; the internal _lock helper is never called.
- Ruled out: A rated break with nobody migrating: none - the failure needs the signer's account to take real code first, and the owner can rotate the key before that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
