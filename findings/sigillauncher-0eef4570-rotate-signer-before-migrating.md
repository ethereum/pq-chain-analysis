---
id: sigillauncher-0eef4570-rotate-signer-before-migrating
format: 2
title: X-routed creators' fees lock if their coin's attestor takes real code
status: confirmed
severity: CRITICAL
justification: Creators send the attestor's signature; only its own account can vouch, and a launched coin's attestor
  is fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  name: SigilLauncher
  code: verified
  code_url: https://etherscan.io/address/0x0eef457071f8cb0f7076878ba0ad75909a7e829b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
unfixed: third-party
action: Use setRuneRegistrar to install a fresh attestor before the current one's account takes real code; earlier
  coins keep the old one.
evidence_level: source
checks:
- id: recover
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 285
  has: if (ECDSA.recover(digest, sig) != c.attestor) revert BadAttestorSig();
  says: the fee claim recovers the signature with ECDSA and requires the coin's stored attestor
  for:
  - evidence-1
  - what
- id: xguard
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 283
  has: if (bytes(c.feeXHandle).length == 0) revert NoXRouting();
  says: the signed claim runs only for a coin launched with an X handle
  for:
  - evidence-1
  - what
- id: direct
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 273
  has: if (bytes(c.feeXHandle).length != 0) revert XRoutingActive();
  says: a coin with an X handle cannot pay its creator fees by the direct claim
  for:
  - what
- id: attestor
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 163
  has: c.attestor = runeRegistrar;
  says: a launch records the rune registrar of that moment as the coin's attestor
  for:
  - evidence-2
  - what
  - justification
  - action
- id: open
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 281
  has: function claimCreatorFeesTo(address token, address to, bytes calldata sig) external nonReentrant {
  says: the signed claim has no caller check, so the creator sends the attestor's signature in its own transaction
  for:
  - justification
  - what
- id: handle
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 166
  has: c.feeXHandle = xHandle;
  says: a launch records the X handle its caller chose for the coin
  for:
  - notes
- id: rotate
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  lines:
  - 316
  - 319
  has: function setRuneRegistrar(address v) external onlyOwner {
  says: the owner replaces the registrar that later coins record as their attestor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: launchsig
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  line: 150
  has: external payable nonReentrant returns (address token, address pool)
  says: launch is external with no owner modifier, so any caller can launch a coin
  for:
  - evidence-3
- id: pay
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  lines:
  - 289
  - 296
  has: if (wbtcAmt > 0) IERC20(wbtc).safeTransfer(to, wbtcAmt);
  says: a claim pays the coin's recorded creator fees and zeroes the record
  for:
  - what
- id: accrue
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilLauncher.sol
  lines:
  - 259
  - 264
  has: c.owedWbtc += creatorWbtc;
  says: a creator-mode coin's share of each fee accrues in the launcher
  for:
  - notes
- id: builtin
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover built-in, not a call with a fixed gas amount
  for:
  - notes
- id: runegate
  source: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  file: src/SigilCoin.sol
  line: 48
  has: if (msg.sender != runeRegistrar) revert OnlyRegistrar();
  says: the registrar's other job, recording a coin's Rune ID, is a msg.sender check
  for:
  - notes
- id: owner
  call: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: owner()(address)
  is: '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  says: the owner who can replace the registrar is this address at the block
  for:
  - action
  - evidence-2
- id: owncode
  code: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
  is: empty
  says: the owner is a codeless account that can call the setter
  for:
  - action
  - justification
- id: ownnonce
  nonce: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
  is: 27
  says: the owner key has sent 27 transactions and is live
  for:
  - action
  - justification
- id: registrar
  call: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: runeRegistrar()(address)
  is: '0xEb6080609fe79E66f4914dd311254697EEA7F8C1'
  says: the registrar whose account must rotate before it takes real code is this account
  for:
  - notes
- id: regcode
  code: '0xeb6080609fe79e66f4914dd311254697eea7f8c1'
  is: empty
  says: the attestor account has no code today, so its signature still recovers
  for:
  - justification
  - what
- id: regnonce
  nonce: '0xeb6080609fe79e66f4914dd311254697eea7f8c1'
  is: 9
  says: the attestor key has signed 9 transactions and is live
  for:
  - notes
- id: launches
  call: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: launchCount()(uint256)
  is: 2
  says: two coins are launched at the block
  for:
  - notes
- id: coin0
  call: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: coinInfo(address)(uint256,address,uint16,uint8,string,uint256,uint256)
  args:
  - '0x458Bae2054149d7d6AE97092B3A2620765f298f3'
  is:
  - 1390607
  - '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  - 2000
  - 0
  - ''
  - 0
  - 0
  says: the first coin has no X handle, is creator-mode and owes its creator nothing at the block
  for:
  - evidence-3
  - justification
  - what
- id: coin1
  call: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: coinInfo(address)(uint256,address,uint16,uint8,string,uint256,uint256)
  args:
  - '0x9fBDb7178753d3A8Caf294b74DeDCa23a8702F8e'
  is:
  - 1390614
  - '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  - 2000
  - 0
  - ''
  - 0
  - 0
  says: the second coin has no X handle, is creator-mode and owes its creator nothing at the block
  for:
  - evidence-3
  - justification
  - what
- id: att0
  storage: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  slot: '0xb210c5854301e71b7c629005b3fe5a3b411af3714ac095c662fcfddea7b47cd7'
  is: '0x0000000000000000000007d0eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the first coin's attestor (low bytes) is the rune registrar, beside its share
  for:
  - notes
- id: att1
  storage: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  slot: '0xf19ea6f780d6819061d2d7be56e3fc0abd34042f668efdb420fe5047204a7d34'
  is: '0x0000000000000000000007d0eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the second coin's attestor (low bytes) is the rune registrar, beside its share
  for:
  - notes
- id: no1271
  selector: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the final ERC-1271 selector is absent: no path asks a code-holding attestor'
  for:
  - notes
- id: no1271b
  selector: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy signature-batch selector is absent too
  for:
  - notes
- id: code
  code: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  is: contract
  bytes: 13175
  says: this address runs 13,175 bytes of its own code, not a delegation
  for:
  - notes
- id: wbtcbal
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  is: 0
  says: the launcher holds no WBTC at the block
  for:
  - notes
- id: txlaunch
  tx: '0x5da1ab0b045964367cbb93d5a679ddeb84100848b9a54cb558bd48d7bd5be584'
  to: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  ok: true
  says: a launch of a coin through this launcher succeeded
  for:
  - notes
- id: txset
  tx: '0x0fd98f67ce4ea786819b0892368ea5258224ec561a24d773ed806581c1c7315a'
  to: '0x0eef457071f8cb0f7076878ba0ad75909a7e829b'
  ok: true
  says: the owner's last call, setting the creator share, succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eef4570, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The launcher pays an X-routed coin''s creator fees only on a signature from the coin''s attestor,
    which is copied at launch from the rune registrar; setRuneRegistrar only changes what later launches read, so
    an already X-routed coin cannot be repaired. INFORMATIONAL, PQ-17: nothing fails unless the attestor''s account
    takes real code, and the registrar can be replaced first for new coins. The creator''s direct claim reverts
    XRoutingActive for an X-routed coin, so it is not PQ-19. Dormant, not closed: launch has no owner check, so
    anyone can open the route with a new coin. Neither of the two coins has an X handle at the block. Refuter agreed,
    re-running the XRoutingActive revert with the handle set.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source recovers the claim signature with ECDSA and requires the coin's stored attestor, which launch copies from the rune registrar; setRuneRegistrar is owner-only and applies to later coins. launch has no owner check, so the route can open, and the two coins launched so far have no X handle. PQ-17 and INFORMATIONAL fit a notice; the creator's direct claim reverts XRoutingActive, so it is not PQ-19."
  claims: "ba277817c975e88c19f00de88986f9d259753500c406439e6e667358b81afae6"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, attestor, rotate, direct and xguard settle it: an X-routed coin pays only on its launch-fixed attestor's signature; setRuneRegistrar affects later coins only"
  claims: "c85cfb8c30b93f799111216087206b05c1d5d72896363a8e51ee2cba48b99a15"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "0508880125c64347e53d6ceff9de27efe3531c3451a7d1a3d7f38ab655c984f5"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and header facts re-ran ok, no other card covers this issue; setRuneRegistrar changes only later coins, so a launched coin's fees stay locked: CRITICAL by R3/R4."
  claims: "0508880125c64347e53d6ceff9de27efe3531c3451a7d1a3d7f38ab655c984f5"
related: []
---

## What happens

A coin launched with an X handle pays its creator fees only on a signature from the attestor fixed at launch; anyone may send the claim, so creators do. If that account takes real code, claims fail: a warm signer does not help, and only the attestor's own account can vouch. No coin uses this yet.

## Evidence

- [claimCreatorFeesTo](https://etherscan.io/address/0x0eef457071f8cb0f7076878ba0ad75909a7e829b#code) recovers the claim signature with ECDSA and requires the coin's stored attestor.
- [launch](https://etherscan.io/address/0x0eef457071f8cb0f7076878ba0ad75909a7e829b#code) records the rune registrar of that moment as the coin's attestor, and setRuneRegistrar, owner-only, applies to later coins.
- [launch](https://etherscan.io/address/0x0eef457071f8cb0f7076878ba0ad75909a7e829b#code) is external with no owner check; the two coins launched so far have no X handle and owe their creators nothing.

## Reviewer notes

### Mechanism

claimCreatorFeesTo (src/SigilLauncher.sol lines 281-287) is the contract's only recovery: it hashes token, the coin's X handle and the recipient (line 284), recovers with OpenZeppelin's ECDSA and requires the coin's stored attestor (line 285), then pays the coin's accrued creator share (line 286, _payCreator 289-296). launch copies runeRegistrar into the coin's attestor (line 163) and the caller's X handle into the coin (line 166); the signed claim reverts for a coin without a handle (line 283) and the direct claim reverts for a coin with one (line 273), so an X-routed coin's fees leave only by the attestor's signature. setRuneRegistrar (lines 316-319) is owner-only and writes runeRegistrar, so it changes what later launches record; no function rewrites a launched coin's attestor and the launcher is not upgradeable. At the block two coins are launched (launchCount), both with empty handles and nothing owed (coin0, coin1), and both attestor slots hold the registrar (att0, att1); launch takes no owner modifier (line 150), so any caller can open the signed route with a new coin. Owner and registrar are codeless accounts with nonces 27 and 9; the launcher holds no WBTC (wbtcbal).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an attestor with code: neither isValidSignature selector is in the runtime code (no1271, no1271b).
- Ruled out: the owner as signer: the comparison is with the coin's attestor, copied at launch from runeRegistrar, another account (recover, attestor, registrar, owner).
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover built-in in OpenZeppelin's ECDSA, which forwards the gas it is given (builtin).
- Ruled out: A direct claim for an X-routed coin: claimCreatorFees reverts when the handle is set (direct), so the signed claim is that coin's only payout.
- Ruled out: A closed signed path: launch takes no owner modifier (launchsig) and a launch succeeded (txlaunch), so a later coin with an X handle opens the claim; no coin uses it at the block (coin0, coin1).
- Ruled out: Implementation-only code: this address runs its own code, is no proxy, and was called 4 times in 90 days (code, txset, txlaunch).
- Ruled out: A signature another party relied on before a later check: the claim recovers and pays in the same call (recover, pay).
- Ruled out: The registrar's other job, recording a Rune ID, is a msg.sender check in the coin contract that code does not block (runegate); only the fee claim uses the recovery.
- Ruled out: A sender gas limit: the study lists no replay for this contract, and its latest calls are owner settings and a launch (txset, txlaunch).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: rewritten from re-run checks.
- 2026-12-18: #3445: kept with unfixed: third-party: creators send the fixed attestor's signature; only it could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
