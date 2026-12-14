---
id: sscbonusdistributor-b49e2ca0-rotate-signer-before-migrating
format: 2
title: SSC bonus claims stop if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  name: SSCBonusDistributor
  code: verified
  code_url: https://etherscan.io/address/0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfa8b2ab7f379cf5d416ff29c27fe7b7ad0041bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before its account takes real code or the contract is funded.
evidence_level: source
checks:
- id: contract
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 12
  has: /// @notice Pays matching bonus computed off-chain. A user claims with a server-signed EIP-712
  says: the contract pays a bonus computed off chain against a server-signed voucher
  for:
  - what
- id: claimfn
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  lines:
  - 76
  - 77
  has: external nonReentrant whenNotPaused returns (uint256 amount)
  says: claim is the user's payout function
  for:
  - evidence-1
  - what
- id: digest
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 82
  has: keccak256(abi.encode(VOUCHER_TYPEHASH, msg.sender, cumulative, deadline))));
  says: the voucher names the caller, the cumulative bonus and a deadline
  for:
  - what
- id: recover
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 83
  has: ECDSA.tryRecover(digest, sig);
  says: the voucher is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 84
  has: if (err != ECDSA.RecoverError.NoError || rec != signer) revert BadSignature();
  says: claim reverts unless the recovery succeeds and equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 98
  has: sscToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays SSC to the caller
  for:
  - evidence-1
  - what
- id: funds
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 93
  has: if (sscToken.balanceOf(address(this)) < amount) revert InsufficientFunds();
  says: a claim above the contract's SSC balance reverts
  for:
  - what
- id: serverkey
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 32
  has: address public signer;                      // server voucher key; rotate with setSigner
  says: the signer is one stored server key
  for:
  - what
- id: ecrecover
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is returned as an invalid signature
  for:
  - what
- id: setter
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  lines:
  - 132
  - 135
  has: signer = newSigner;
  says: setSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: deposit
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  lines:
  - 119
  - 121
  has: sscToken.safeTransferFrom(msg.sender, address(this), amount);
  says: the owner can fund the contract with SSC
  for:
  - what
- id: signer
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: signer()(address)
  is: '0xfdc99adca9102224e428f73472539ecfc903abf9'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xfdc99adca9102224e428f73472539ecfc903abf9'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xfdc99adca9102224e428f73472539ecfc903abf9'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: owner
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: owner()(address)
  is: '0xdfa8b2ab7f379cf5d416ff29c27fe7b7ad0041bf'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xdfa8b2ab7f379cf5d416ff29c27fe7b7ad0041bf'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xdfa8b2ab7f379cf5d416ff29c27fe7b7ad0041bf'
  is: 38
  says: the owner is an account that has sent 38 transactions
  for:
  - action
  - justification
  - what
- id: token
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: sscToken()(address)
  is: '0xaf7d3b63fec3f95c3d52422043f56dc387e872d5'
  says: the token the contract pays
  for:
  - what
- id: ssc
  call: '0xaf7d3b63fec3f95c3d52422043f56dc387e872d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  is: '0'
  says: the contract holds no SSC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: paid
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: totalPaid()(uint256)
  is: '0'
  says: the contract has paid nothing
  for:
  - what
- id: paused
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - what
- id: life
  call: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  fn: maxVoucherLife()(uint256)
  is: '3600'
  says: a voucher lives at most one hour
  for:
  - notes
- id: renounce
  source: '0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e'
  file: contracts/SSCBonusDistributor.sol
  line: 162
  has: function renounceOwnership() public pure override { revert("renounce disabled"); }
  says: the owner cannot renounce ownership
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b49e2ca0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SSCBonusDistributor 0xb49e2ca0: claim recovers an EIP-712 voucher (caller, cumulative, deadline)
    with OZ 5.6 ECDSA.tryRecover and reverts unless it equals the stored signer 0xfdc9...abf9 (no code, nonce 0).
    A zero recovery counts as an invalid signature. There is no ERC-1271 path. Only the owner can change the signer,
    with setSigner. The owner 0xdfa8...41bf has no code and nonce 38, and renouncing ownership is disabled. At block
    26438999 the contract is dormant: not paused, 0 SSC, 0 ETH, totalPaid 0. The owner can fund it with deposit.
    A voucher lasts at most 3600 s, and one from a replaced signer pays the same amount, so this is PQ-17 rather
    than PQ-15. Rated INFORMATIONAL, liveness, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: claim's ECDSA gate and owner-only setSigner establish PQ-17; pinned checks confirm the disclosed unfunded, unpaused state and live owner, with no duplicate."
  claims: "c6dcc8bd833e721ebc0328be6c8e285d370acf4f65c40cf7a82497872102cf5c"
related: []
---

## What happens

This bonus distributor pays a user's SSC bonus only against a voucher signed by one stored server key. At this block it holds no SSC and has paid nothing; the owner can fund it. If the signer's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xb49e2ca03becbf7a4172b3a43c3ecbf6a69faa4e#code) pays only if ECDSA recovers the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

claim (SSCBonusDistributor.sol 76-100, whenNotPaused) builds an EIP-712 digest of (msg.sender, cumulative, deadline), recovers it with OpenZeppelin 5.6 ECDSA.tryRecover (ecrecover, ECDSA.sol 190) and reverts BadSignature unless the recovered address equals the stored signer (line 84). A zero recovery is returned as InvalidSignature (191-192), so under EIP-8151 a signer with real code makes every claim revert. It then pays cumulative minus claimed[msg.sender] in SSC, within maxPerClaim, dailyCap and the contract's SSC balance (93). setSigner (132-136, onlyOwner) replaces the key; the owner 0xdfa8...41bf has no code and has sent 38 transactions; renounceOwnership is disabled (162). At the block the signer is 0xfdc9...abf9 (no code, nonce 0), the contract is not paused, holds no ETH and no SSC, and totalPaid is 0; deposit (119-123, onlyOwner) funds it. The source names the signer the server voucher key (line 32).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 83-84), only ECDSA recovery.
- Ruled out: path closed for good: the contract holds no SSC and has paid nothing at the block, but the owner, an account that has sent transactions, can fund it with deposit, and it is not paused, so the path is dormant, not closed.
- Ruled out: a direct path for the signer: the voucher is the only gate of claim; the owner's withdraw sends SSC to an address the owner picks and is another act.
- Ruled out: a voucher another party already relies on: a voucher lives at most maxVoucherLife (one hour at the block) and pays the lifetime cumulative minus what the account already claimed, so a voucher from a replaced signer pays the same amount; the user gives nothing for the voucher.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the dossier lists no copies or dependents; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
