---
id: cabalcoin-62ca69ac-signed-shortcut-lost
format: 2
title: Cabalcoin holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; it can send the call itself and vouch,
  and approve works.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62ca69ac5e15f472918729e628935304c81caba1'
  name: Cabalcoin
  project: tokenworks
  code: verified
  code_url: https://etherscan.io/address/0x62ca69ac5e15f472918729e628935304c81caba1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x019817ad02a31b990433542097be29d97613e8cb'
value:
  usd: 33
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell CABAL holders whose accounts take real code to call approve, or to send the permit call from the account
  so it vouches.
evidence_level: source
checks:
- id: team
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 19
  has: /// @author TokenWorks (https://token.works/)
  says: the verified source names TokenWorks as the author
  for:
  - project
- id: permit-def
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token inherits Solady's permit function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: approve-sel
  selector: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: approve(address,uint256)
  says: the runtime code has the direct approve function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: approve-call
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: approve called from an ordinary address returns true with no signature
  for:
  - evidence-2
- id: supply
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1 billion CABAL are in supply at the block
  for:
  - evidence-3
- id: symbol
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: symbol()(string)
  is: CABAL
  says: the token's symbol is CABAL
  for:
  - evidence-3
- id: game
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: gameState()(uint8)
  is: 2
  says: the plea game is Ended at the block
  for:
  - evidence-3
- id: game-start
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  lines:
  - 180
  - 184
  has: if (gameState != GameState.NotStarted) revert GameAlreadyStarted();
  says: loadLiquidity starts the game only from NotStarted
  for:
  - notes
- id: game-end
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 205
  has: gameState = GameState.Ended;
  says: endGame sets the game to Ended
  for:
  - notes
- id: game-gate
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 266
  has: if (gameState != GameState.Active) revert GameNotActive();
  says: useApprovedPlea requires the game to be Active
  for:
  - notes
- id: use-signer
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 289
  has: if (ecrecover(digest, v, r, s) != cabalsAddress) revert InvalidSignature();
  says: useApprovedPlea compares the recovered address with the immutable cabalsAddress
  for:
  - notes
- id: cabals
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: cabalsAddress()(address)
  is: '0x4aC8953AEe773B12e641A9b65E8e3199fc1BC4D8'
  says: the fixed signer of useApprovedPlea is 0x4aC8953A
  for:
  - notes
- id: cabals-immutable
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 55
  has: address public immutable cabalsAddress;
  says: the fixed signer is immutable
  for:
  - notes
- id: cabals-set
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  line: 135
  has: cabalsAddress = _cabalsAddress;
  says: the constructor sets the fixed signer
  for:
  - notes
- id: use-gate-call
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: useApprovedPlea(uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x00a30971'
  says: useApprovedPlea reverts with GameNotActive at the block
  for:
  - notes
- id: pleas
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: pleaCount()(uint256)
  is: 2449
  says: 2,449 pleas were submitted
  for:
  - notes
- id: approved
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: successfulPleas()(uint256)
  is: 190
  says: 190 pleas were approved
  for:
  - notes
- id: owner
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: owner()(address)
  is: '0x019817aD02a31B990433542097bE29D97613E8Cb'
  says: the contract's owner is 0x019817aD
  for:
  - whose
- id: owner-code
  code: '0x019817ad02a31b990433542097be29d97613e8cb'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: withdraw
  source: '0x62ca69ac5e15f472918729e628935304c81caba1'
  file: src/Cabalcoin.sol
  lines:
  - 224
  - 229
  has: external payable onlyOwner { SafeTransferLib.forceSafeTransferETH(_to, _amount); }
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x62ca69ac5e15f472918729e628935304c81caba1'
  is: '18066883603098670'
  says: the contract holds 0.0180668836 ETH at the block
  for:
  - whose
- id: permit-caller
  call: '0x62ca69ac5e15f472918729e628935304c81caba1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xddafbaef'
  says: permit from an ordinary address with another holder named reaches the signature check (InvalidPermit), so
    its caller is unrestricted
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
- who: r-62ca69ac, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is Fixed by vouch but the card has no unfixed: the holder signs the permit a spender
    submits, so the recovery runs where the signer is not the sender and its code cannot run first to vouch; under
    the lead''s ruling of 12-20 on #3673 it must say unfixed: no-vouch and stay in findings/.; what-1/what-2: the
    card should say the spender sends the permit and the holder''s account cannot vouch in that transaction, as
    unfixed: no-vouch requires. (the card was edited after this answer)'
- who: reader-194, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Cabalcoin (verified, not a proxy): the row''s fixed-signer path useApprovedPlea (Cabalcoin.sol
    289) compares ecrecover with the immutable cabalsAddress but requires gameState Active (line 266); at the block
    gameState is Ended (2), loadLiquidity only sets Active from NotStarted (lines 180-184) and no function writes
    Active again, so that path is closed for good. The live recovery is the inherited Solady permit: it recovers
    the holder with a staticcall to the ecrecover precompile using all gas (ERC20.sol line 448), requires the result
    to equal the holder named in the call (line 454), and has no ERC-1271 path; approve (line 186) sets the caller''s
    own allowance directly. Permit''s caller is unrestricted (permit-caller: a call from an ordinary address reaches
    the signature check and reverts InvalidPermit), so the holder can send the permit call itself and its account
    can vouch: PQ-19 signed-shortcut-lost, INFORMATIONAL, impact liveness, covered by the amended text, no unfixed;
    whose operator (0.018 ETH withdrawable only by owner 0x019817aD02a31B990433542097bE29D97613E8Cb). The token
    is live with 1,000,000,000 CABAL; the issue moved from fixed-signer to signed-shortcut-lost. Corrected after
    refuter r-62ca69ac objected that the spender sends the permit and the holder cannot vouch: permit has no caller
    restriction, so the holder can send the call itself and vouch; added the permit-caller check and the covered
    wording.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 card holds: Solady permit recovers via ecrecover and compares with the holder; permit's caller is unrestricted so the holder can send it and vouch; approve works; fixed-signer path closed."
  claims: "740d44ef7badad222334bdeb0980bec4d611f0fbd93bb13726e577975a56f5b6"
related: []
---

## What happens

Cabalcoin is an ERC-20 token with Solady's permit: a holder sets an allowance by ECDSA signature, or by approve. If a holder's account takes real code, permit stops recovering; approve keeps working, an EIP-7702 delegation keeps working, and the holder can send the permit call itself to vouch.

## Evidence

- The token's [verified code](https://etherscan.io/address/0x62ca69ac5e15f472918729e628935304c81caba1#code) inherits Solady's permit, which recovers the holder with ECDSA and reverts unless it matches.
- The same [code](https://etherscan.io/address/0x62ca69ac5e15f472918729e628935304c81caba1#code) has a direct approve that sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x62ca69ac5e15f472918729e628935304c81caba1#readContract) is live with 1 billion CABAL in supply, and its plea game has ended.

## Reviewer notes

### Mechanism

Cabalcoin inherits Solady's ERC20 and declares neither permit nor approve, so the Solady functions run. Solady permit (lib/solady/src/tokens/ERC20.sol lines 389-467) checks the deadline, builds the EIP-712 digest from the token name, chain id, contract address and the holder's nonce, recovers the signer with a staticcall to the ecrecover precompile using all gas (line 448), and reverts unless the result equals the holder named in the call (line 454); it then sets that holder's allowance. approve (line 186) sets the caller's own allowance. The runtime code carries the permit, nonces and approve selectors and neither ERC-1271 selector. The contract's other recovery, useApprovedPlea (src/Cabalcoin.sol line 289), compares ecrecover with the immutable cabalsAddress, but requires gameState Active (line 266). At the block gameState is Ended (2); loadLiquidity only sets Active when gameState is NotStarted (lines 180-184) and no function writes Active again, so that fixed-signer path is closed for good. Under EIP-8151 the permit recovery returns nothing for an account with real code, so its permits fail; a delegated account still recovers. Permit is not paused or gated by the game state, and its caller is unrestricted. Permit's caller is unrestricted (permit-caller), so the holder can send the permit call itself and vouch; covered, no unfixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the fixed-signer path in useApprovedPlea: gameState() is 2 (Ended); loadLiquidity (Cabalcoin.sol lines 180-184) only sets Active from NotStarted and no function writes Active again, so it is closed for good and the immutable cabalsAddress is never reached.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and Solady permit has no code check.
- Ruled out: an override of permit or approve in Cabalcoin: the contract declares neither, so the Solady ERC20 functions run.
- Ruled out: a guard on permit: not paused or gated by the game state, and its caller is unrestricted (permit-caller); guards are the deadline, nonce and fixed Permit2 allowance.
- Ruled out: the token not being in use: totalSupply is 1,000,000,000 CABAL and 2,449 pleas were submitted (190 approved); the token, approve and permit are live.
- Ruled out: a failure with nobody migrating: permit forwards all remaining gas (line 448), so no fixed gas amount is in the code; the dossier lists no replay.
- Ruled out: a second live recovery: the only other ecrecover is useApprovedPlea, closed as above.
- Ruled out: the refuter objected that the spender sends the permit: permit's caller is unrestricted (permit-caller), so the holder can send the call itself and vouch; stays PQ-19 with no unfixed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
