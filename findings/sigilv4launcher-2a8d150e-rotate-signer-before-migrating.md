---
id: sigilv4launcher-2a8d150e-rotate-signer-before-migrating
format: 2
title: Creators' X-routed fees lock if their coin's attestor takes real code
status: confirmed
severity: CRITICAL
justification: Claimers submit the attestor's signature and lose; a launched coin's attestor is fixed and only it
  can vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  name: SigilV4Launcher
  code: verified
  code_url: https://etherscan.io/address/0x2a8d150edf523b995e5a9cb592df2495eca0e8cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
value:
  usd: 90
  whose: mixed
  basis: held
activity:
  txs_90d: 181
impact: funds-locked
unfixed: third-party
action: Install a fresh attestor with setRuneRegistrar before the current key's account takes real code; launched
  coins keep the old one.
evidence_level: source
checks:
- id: recover
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  lines:
  - 409
  - 415
  has: if (ECDSA.recover(digest, sig) != c.attestor) revert BadAttestorSig();
  says: the signed claim recovers the signature with ECDSA and requires the coin's stored attestor
  for:
  - evidence-1
  - justification
  - what
- id: xguard
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  line: 412
  has: if (bytes(c.feeXHandle).length == 0) revert NoXRouting();
  says: the signed claim runs only for a coin launched with an X handle
  for:
  - evidence-1
  - what
- id: anyone-submits
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  lines:
  - 408
  - 409
  has: function claimCreatorFeesTo(address token, address to, bytes calldata sig) external nonReentrant {
  says: the claimer, not the attestor, submits the attestor's signature; anyone can send it
  for:
  - justification
  - what
- id: direct
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  line: 401
  has: if (bytes(c.feeXHandle).length != 0) revert XRoutingActive();
  says: a coin with an X handle cannot pay its creator fees by the direct claim
  for:
  - what
- id: attestor
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  line: 211
  has: c.attestor = runeRegistrar;
  says: a launch records the rune registrar of that moment as the coin's attestor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  lines:
  - 439
  - 441
  has: function setRuneRegistrar(address v) external onlyOwner {
  says: the owner replaces the registrar that coins launched afterwards record as their attestor
  for:
  - action
  - evidence-2
  - justification
- id: pay
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  lines:
  - 418
  - 423
  has: uint256 amt = c.creatorOwed;
  says: the claim functions pay the coin's recorded creator fees as WBTC and zero the record
  for:
  - what
- id: accrue
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilV4Launcher.sol
  line: 382
  has: c.creatorOwed += creatorPart;
  says: for a creator-mode coin the creator's share of each fee accrues to the launcher
  for:
  - what
  - whose
- id: builtin
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover built-in, not an assembly call with a fixed gas amount
  for:
  - notes
- id: runegate
  source: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  file: src/SigilCoinV4.sol
  line: 79
  has: if (msg.sender != runeRegistrar) revert OnlyRegistrar();
  says: the registrar's other job, recording a coin's Rune ID, is a direct call that code does not block
  for:
  - notes
- id: owner
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: owner()(address)
  is: '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  says: the owner who can replace the registrar is this address at the block
  for:
  - action
  - justification
- id: owncode
  code: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
  is: empty
  says: the owner key is a codeless account that can call the setter
  for:
  - action
  - justification
- id: ownnonce
  nonce: '0x4c758aeb9cb65ea7b1bc353e3bbcdf33e6c366c5'
  min: 1
  says: the owner key has sent transactions and is live
  for:
  - justification
- id: registrar
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: runeRegistrar()(address)
  is: '0xEb6080609fe79E66f4914dd311254697EEA7F8C1'
  says: the attestor key today is this account
  for:
  - notes
- id: regcode
  code: '0xeb6080609fe79e66f4914dd311254697eea7f8c1'
  is: empty
  says: the attestor key has no code today, so it still recovers
  for:
  - justification
- id: regnonce
  nonce: '0xeb6080609fe79e66f4914dd311254697eea7f8c1'
  min: 1
  says: the attestor key has signed on chain and is live
  for:
  - notes
- id: launches
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: launchCount()(uint256)
  is: '4'
  says: four coins are launched at the block
  for:
  - what
- id: coin0
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: coinInfo(address)(address,uint16,uint8,string,uint256,uint256)
  args:
  - '0xdeF2AAC769A175C73f97B2547ce269614480E48d'
  is:
  - '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  - 5000
  - 1
  - ''
  - 0
  - 139759
  says: 'the first coin: no X handle and nothing owed to its creator at the block'
  for:
  - what
- id: coin1
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: coinInfo(address)(address,uint16,uint8,string,uint256,uint256)
  args:
  - '0x6cf69B0b45ba4540F3fb9d7A42547efa213528d1'
  is:
  - '0xaa4B0c50e9A7CB68e70D8A795e2b1e2D234817B2'
  - 5000
  - 0
  - ''
  - 144
  - 289
  says: 'the second coin: no X handle and 144 sats of creator fees owed at the block'
  for:
  - what
  - whose
- id: coin2
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: coinInfo(address)(address,uint16,uint8,string,uint256,uint256)
  args:
  - '0x6b83FB0A0fEF0FA65515857652734d7439990A7d'
  is:
  - '0x4C758aEB9Cb65eA7b1BC353E3bbCDF33E6c366c5'
  - 5000
  - 1
  - ''
  - 0
  - 136072
  says: 'the third coin: no X handle and nothing owed to its creator at the block'
  for:
  - what
- id: coin3
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: coinInfo(address)(address,uint16,uint8,string,uint256,uint256)
  args:
  - '0x96C6A93fd1CFA326d2f5065984d7AaB762522284'
  is:
  - '0x4b08916a6d14EF89324C827c1fa26138a00470F2'
  - 5000
  - 0
  - ''
  - 727
  - 1454
  says: 'the fourth coin: no X handle and 727 sats of creator fees owed at the block'
  for:
  - what
  - whose
- id: att0
  storage: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  slot: '0x12f8745bb96860b931b9657083cb2b87bfce97d4addb9b0a067304ca05979b6c'
  is: '0x000000000000000000011388eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the first coin's attestor (low bytes) is the rune registrar, beside its share and fee mode
  for:
  - notes
- id: att1
  storage: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  slot: '0x5c62f05087f362f676636431d9ae108625547a951937fd15462c76aebf9f77e0'
  is: '0x000000000000000000001388eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the second coin's attestor (low bytes) is the rune registrar, beside its share and fee mode
  for:
  - notes
- id: att2
  storage: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  slot: '0x8510c479906bf2da93e7154ae67add4ce08164b8d5ebb541d6e046338fe8ab87'
  is: '0x000000000000000000011388eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the third coin's attestor (low bytes) is the rune registrar, beside its share and fee mode
  for:
  - notes
- id: att3
  storage: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  slot: '0x7db487f043ce94992563636d4af802e90f62fd709bdd8ec914f7f384bf1d8513'
  is: '0x000000000000000000001388eb6080609fe79e66f4914dd311254697eea7f8c1'
  says: the fourth coin's attestor (low bytes) is the rune registrar, beside its share and fee mode
  for:
  - notes
- id: platform
  call: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: platformAccrued()(uint256)
  is: '138837'
  says: 138,837 sats of platform fees held for the fee recipient, payable without a signature
  for:
  - whose
- id: balance
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  is: '139708'
  says: the launcher's whole WBTC balance is the accrued fee money
  for:
  - whose
- id: no1271
  selector: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the final ERC-1271 selector is absent: no path asks a code-holding attestor'
  for:
  - notes
- id: no1271b
  selector: '0x2a8d150edf523b995e5a9cb592df2495eca0e8cc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy signature-batch selector is absent too
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a8d150e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, confirmed INFORMATIONAL PQ-17. The refuter agreed after 23 checks of its own. Mechanism, read
    on verified source: a launch records the moment''s rune registrar as the coin''s attestor (line 211, all four
    coins'' storage confirms it), and only coins launched with an X handle pay creator fees through claimCreatorFeesTo,
    which hashes token, handle and recipient and recovers the signature with the ecrecover built-in (ECDSA.sol line
    148, no fixed gas), requiring the stored attestor (lines 409-415); the direct claim reverts for X-routed coins
    (line 401), so a migrated attestor leaves those fees unpayable. The rotation path is open: setRuneRegistrar
    (lines 439-441) is owner-only, the owner (0x4c758aeb...) is codeless and live with 27 transactions, the launcher
    is not upgradeable so a launched coin keeps its attestor, and the registrar''s other job (recording a Rune ID)
    is a msg.sender check that code does not block. Migration-notice condition stated through guards at the block:
    the attestor key is codeless and live (9 transactions), no coin uses the X route yet (all four handles empty,
    871 sats owed to creators, 138,837 sats platform fees payable without a signature), and no ERC-1271 path exists,
    so nothing breaks until the attestor''s account takes real code; an EIP-7702 delegation still recovers. verify_card
    accepted the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block, on verified source. The mechanism holds: claimCreatorFeesTo recovers with the ecrecover built-in (no fixed-gas assembly) and requires the coin's stored attestor (recover, builtin), the signed route runs only for coins launched with an X handle (xguard) while the direct claim reverts for them (direct), and a launch records the moment's rune registrar as the attestor (attestor, att0-att3 confirm all four coins store it). The rotation path is open: setRuneRegistrar is owner-only (rotate), the owner is codeless and live with 27 transactions (owner, owncode, ownnonce), and the launcher is not upgradeable, so a launched coin keeps its attestor. The migration-notice condition (step 6) is stated through these guards: the attestor key is codeless and live today (regcode, regnonce 9), no coin uses the X route yet (coin0-coin3, empty handles), no ERC-1271 path exists (no1271, no1271b), and nothing breaks until the attestor's account takes real code - a delegation still recovers."
  claims: "109e81c4784e6398a9c619313c9af947e97433783fd7bc69f8bc4f3fb1088acf"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimCreatorFeesTo recovers with the ECDSA library against the coin's stored attestor (recover, xguard), launched coins keep that attestor while only setRuneRegistrar affects later ones, both ERC-1271 selectors are absent, and the owner, registrar and accrued balances were re-read live at the block."
  claims: "109e81c4784e6398a9c619313c9af947e97433783fd7bc69f8bc4f3fb1088acf"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimCreatorFeesTo (SigilV4Launcher.sol:409-415) requires the attestor stored at launch (line 211), which no function changes; the card states that no coin has an X handle, so the path is dormant"
  claims: "24a01842eeef0fc89b967939347d5b967ce8fcee76f4af181c255e531d24a346"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "1bc6459b1db30bb9a78e41bce69a0cc65feff8377512e7ba869907e0afbb9e98"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and header facts re-ran ok, no other card covers this issue; setRuneRegistrar changes only later coins, so a launched coin's fees stay locked: CRITICAL by R3/R4."
  claims: "1bc6459b1db30bb9a78e41bce69a0cc65feff8377512e7ba869907e0afbb9e98"
related: []
---

## What happens

The launcher holds creators' WBTC fees. A coin launched with an X handle pays them only when someone submits a signature of the attestor fixed at its launch. If that account takes real code, the creator loses: a warm signer does not help, and only the attestor's own account can vouch.

## Evidence

- [claimCreatorFeesTo](https://etherscan.io/address/0x2a8d150edf523b995e5a9cb592df2495eca0e8cc#code) recovers the fee-claim signature with ECDSA and requires the coin's stored attestor.
- [launch](https://etherscan.io/address/0x2a8d150edf523b995e5a9cb592df2495eca0e8cc#code) records the current rune registrar as each coin's attestor, and the owner can set that registrar for later coins.

## Reviewer notes

### Mechanism

Anyone can call launch: it deploys the coin, records the caller's chosen X handle (line 215) and the rune registrar of that moment as the coin's attestor (line 211). On each swap the hook books the 1% WBTC fee (afterSwap, _book): a creator-mode coin's creator share accrues to c.creatorOwed in the launcher (line 382); holders mode sends it to the coin's reward distribution. Two functions pay c.creatorOwed, both through _payCreator (lines 418-423), which sends WBTC and zeroes the record: claimCreatorFees (lines 398-404) needs the creator's own call and reverts for a coin with an X handle (line 401); claimCreatorFeesTo (lines 409-415) needs a coin with an X handle (line 412), hashes token, handle and recipient, and recovers the signature with ECDSA, requiring the stored attestor (lines 413-414). setRuneRegistrar (lines 439-441) is owner-only and changes only what coins launched afterwards record; a launched coin keeps its attestor, and the launcher is not upgradeable. Under EIP-8151 an attestor account with real code stops recovering, so no signature passes and the fees of X-routed coins stay locked; an EIP-7702 delegation still recovers. At the block four coins are launched, none with an X handle, so the signed path pays nothing yet; the owner and the registrar are codeless, live keys (27 and 9 transactions). The launcher holds 139,708 satoshis of WBTC: 138,837 platform fees and 871 owed to two coins' creators.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an attestor with code: no isValidSignature selector is in the runtime code (no1271, no1271b).
- Ruled out: the owner as signer: the code compares the recovery with the coin's attestor, recorded at launch from the rune registrar; owner and registrar differ at the block (owner, registrar).
- Ruled out: A fixed gas amount for the precompile: the recovery is Solidity's ecrecover built-in, which forwards all remaining gas (builtin).
- Ruled out: A second contract checking the signature: the coin's Rune registration is a direct call gated by msg.sender, which code does not block (runegate).
- Ruled out: A closed path: launch is open to any caller, so a future coin with an X handle opens the signed claim for that coin; it pays nothing at the block (launches, coin0, coin1, coin2, coin3).
- Ruled out: An implementation nobody uses: the address runs its own verified code, is no proxy, and was called 181 times in 90 days, last at block 26,359,652.
- Ruled out: A sender gas limit: the study lists no replay for this contract, and each claim call carries a single recovery; the dossier's latest transactions are router swaps that recovered nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: rewritten from re-run checks.
- 2026-12-18: #3439: kept with unfixed: third-party: claimers submit a per-coin fixed attestor's signature.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
