---
id: liquiditybondlockerv3-a656327c-rotate-signer-before-migrating
format: 2
title: New bond locks stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner Safe can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  name: LiquidityBondLockerV3
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code
  proxy_of: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad7a6f5bfacbbca970c5ec683221aeedff86b2d8'
value:
  usd: 1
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
  - notes
- id: erc1271
  selector: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code, so a signer with code is never asked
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
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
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
  - what
- id: signer
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: signer()(address)
  is: '0x300b46f9dD871D2acA4f36a833f02274B3989912'
  says: the stored signer key is set
  for:
  - what
- id: signer-code
  code: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: nonce-now
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: nonce()(uint256)
  is: 69
  says: 69 signed locks have been accepted
  for:
  - what
- id: nonce-before
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: nonce()(uint256)
  is: 62
  at: 26300000
  says: 7 more locks were accepted in the 139,000 blocks before the finding's block
  for:
  - what
- id: paused
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: base-1
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: basePositions(uint256)(uint256)
  args:
  - '1'
  is: 1042311
  says: bond 1 has the base position its lock path requires
  for:
  - notes
- id: base-2
  call: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  fn: basePositions(uint256)(uint256)
  args:
  - '2'
  is: 1056244
  says: bond 2 has one too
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
  - what
- id: unlock-body
  source: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 312
  - 348
  has: emit PositionUnlocked(_lpBondTokenId, uniswapV3PositionId, bond.bondId, _msgSender());
  says: the whole unlock body, pinned from its first line to this last statement, never verifies a signature
  for:
  - what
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
- id: gmi-balance
  call: '0x044e874f23f9a7e5dad696554a116c4bb62fecb7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  is: 2463095386899557
  says: the contract holds about 0.00246310 GMI, the rewards users draw on
  for:
  - whose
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
- id: copy-impl
  storage: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  says: the copy runs the same implementation
  for:
  - notes
- id: copy-nonce
  call: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  fn: nonce()(uint256)
  is: 10
  says: the copy has accepted 10 locks of its own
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
- who: r-0xa656327c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Energi LiquidityBondLockerV3 proxy 0xa656327c (PQ-17, INFORMATIONAL): a live bond locker (nonce
    62 to 69 between blocks 26,300,000 and 26,438,999) whose new locks need an approval signed by the stored signer
    key 0x300b46f9 (ECDSA recovery against the stored signer, no ERC-1271 selector); if that account takes real
    code, locking stops until the owner Safe 0x60ce6f90 (3-of-3... threshold 3) rotates the key with setSigner.
    Unlocks need no signature, and the signed message binds address(this), so the same-key copy 0xff9ce80e (nonce
    10, its own locks) is unaffected by a signature made for this proxy and gets its own row and card. Refuter agreed,
    no corrections. Settled re-rated from LOW to INFORMATIONAL: a migration notice - the break needs the signer
    account itself to take code, an act the key holder chooses, and the owner can rotate before it.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: locks need an ECDSA approval matching the stored signer, nonce rose 62 to 69 so locks are live, owner Safe can setSigner."
  claims: "2c0c53eb1b9983386fb5da57166978571e89090e38f9f138bcdbbf90a5f546b6"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the lock approval recovers to the stored signer, setSigner is owner-guarded with the owner Safe alive, and the GMI dust holding now reads correctly at 18 decimals."
  claims: "52661c64d2ce9894698a56b7e2fe202e2c4e0ae488cfe2ae9ebf0aefd67291cd"
related: []
---

## What happens

Users lock new bond positions through an approval signed by the stored signer key; 69 locks were accepted, the latest within 139,000 blocks. If that key's account takes real code, locking stops until the owner Safe sets a new key; an EIP-7702 delegation keeps working, and unlocks need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) recovers each lock approval with ECDSA and requires it to match the stored signer.
- setSigner replaces the key; a [Safe that needs 3 owners](https://etherscan.io/address/0x60ce6f9071462af38ad20aa22d9934a528d97ec5) owns this contract.

## Reviewer notes

### Mechanism

The proxy runs LiquidityBondLockerV3 (implementation 0x314b6002). lockPositionChild (lines 212-305) is the only function that checks the stored key: it requires the signer to be set (line 223), the bond to exist and be active, and the bond's base position to exist, then increments nonce (line 236) and calls _verifySignature (lines 410-423). That hashes (basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender), wraps it as an Ethereum signed message and recovers it with OpenZeppelin ECDSA, which uses the ecrecover opcode (ECDSA.sol, line 148), and requires the result to equal the stored signer (line 422). Under EIP-8151 an account with real code recovers to the zero address and the call reverts; an EIP-7702 delegation still recovers. The opcode charges schedule gas, so no fixed gas amount is at stake. On success the lock pulls the caller's tokens or ETH (lines 258-270) and mints Uniswap V3 positions to multiSig. setSigner (lines 634-641, onlyOwner) replaces the key; owner() is the Safe 0x60ce6f90, threshold 3. At the block the signer 0x300b46f9 has no code, and nonce is 69 (62 at block 26,300,000), so locks are live. The signed message binds address(this), so a signature for the copy 0xff9ce80e does not pass here. unlockPosition (lines 312-348) checks only NFT ownership and lock state; it never verifies a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: _verifySignature only recovers with ECDSA and compares with the stored signer (lines 410-423), and the final ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A gas amount fixed in the code that EIP-8151 alone breaks: the signature library recovers through the ecrecover opcode (ECDSA.sol, line 148), and the dossier lists no replays for this family.
- Ruled out: The old note's parties, re-read at the block: signer 0x300b46f9 and owner 0x60ce6f90; the signer's account has no code and the owner is a Safe that needs 3 owners.
- Ruled out: A closed path: the contract is not paused, bonds 1 and 2 have their base positions, and nonce rose from 62 to 69 between blocks 26,300,000 and 26,438,999.
- Ruled out: The implementation 0x314b6002 runs only behind proxies: alone it is uninitialized (owner, signer and nonce all zero), which is why its own row was removed; this card is the proxy in use.
- Ruled out: The copy 0xff9ce80e runs the same implementation with the same signer and owner but its own state (nonce 10); it is a separate row, and this card is 0xa656327c alone.
- Ruled out: A rated break with nobody migrating: none - the failure needs the signer's account to take real code first, and the owner can rotate the key before that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
