---
id: xmpl-5458a294-signed-shortcut-lost
format: 2
title: stSyrup's permit stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  name: xMPL
  code: verified
  code_url: https://etherscan.io/address/0x5458a294a75c3f58984a6476df4bc300e0f78ab7#code
  copies: 2
  family: 689d4997042826ef4f02ddef1f9dbae9
  upgradeable: 'no'
  admin: '0xd6d4bcde6c816f17889f1dd3000af0261b03a196'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell integrators to approve directly instead of using permit for accounts that take real code.
evidence_level: source
checks:
- id: name
  call: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: name()(string)
  is: Staked Syrup
  says: the token's on-chain name at this address is Staked Syrup
  for:
  - what
- id: symbol
  call: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: symbol()(string)
  is: stSyrup
  says: the token's symbol at this address is stSyrup
  for:
  - what
- id: owner
  call: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: owner()(address)
  is: '0xd6d4bcde6c816f17889f1dd3000af0261b03a196'
  says: the vault's owner is set to 0xd6d4bcde6c816f17889f1dd3000af0261b03a196, not zero
  for:
  - notes
- id: permit-fn
  selector: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  file: xMPL.sol
  line: 525
  has: address recoveredAddress = ecrecover(digest, v_, r_, s_);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  file: xMPL.sol
  line: 527
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  file: xMPL.sol
  lines:
  - 504
  - 505
  has: require(deadline_ >= block.timestamp, "ERC20:P:EXPIRED");
  says: permit's first guard is the deadline, with no owner or pause check
  for:
  - notes
- id: no-pause
  selector: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: no-1271
  bytecode: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  file: xMPL.sol
  lines:
  - 489
  - 490
  has: function approve(address spender_, uint256 amount_) external override returns (bool success_) { _approve(msg.sender,
    spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has issued no shares at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  fn: asset()(address)
  is: '0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66'
  says: the vault's underlying asset is the SYRUP token
  for:
  - notes
- id: asset-symbol
  call: '0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66'
  fn: symbol()(string)
  is: SYRUP
  says: the asset's symbol is SYRUP
  for:
  - evidence-3
- id: held
  call: '0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  is: '0'
  says: the vault holds no SYRUP at the block
  for:
  - evidence-3
- id: deposit-open
  source: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  file: xMPL.sol
  lines:
  - 990
  - 991
  has: function deposit(uint256 assets_, address receiver_) external virtual override nonReentrant returns (uint256
    shares_) { _mint(shares_ = previewDeposit(assets_), assets_, receiver_, msg.sender);
  says: any caller can deposit and receive shares; no owner or pause gate
  for:
  - notes
- id: no-proxy
  storage: '0x5458a294a75c3f58984a6476df4bc300e0f78ab7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the code runs at this address
  for:
  - notes
- id: copy-code
  code: '0xc7e8b36e0766d9b04c93de68a9d47dd11f260b45'
  is: contract
  bytes: 9790
  says: the copy in use runs the same 9,790-byte code
  for:
  - notes
- id: copy-supply
  call: '0xc7e8b36e0766d9b04c93de68a9d47dd11f260b45'
  fn: totalSupply()(uint256)
  is: '137582105008023286926105318'
  says: the copy in use has issued the stSYRUP shares
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5458a294, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: stSyrup''s permit recovers the holder with a bare ecrecover (xMPL.sol 525,
    equality at 527) and never asks the account through ERC-1271, while approve sets the same allowance for the
    caller, so a holder whose account takes real code loses only the signed approval. The refuter agreed with no
    objection and settled the in-use question itself: the address is initialized (owner a live 4-of-7 Safe, nonce
    442), deposits are open (maxDeposit 2^256-1) and a permit by a fresh code-free key succeeds, so its empty supply
    and zero calls are dormancy, not a retired copy; the identical code at 0xc7E8b36E...0B45 carrying the supply
    does not make this an implementation. The header name stays xMPL, the verified source''s contract identifier,
    though the token is Staked Syrup; the card''s notes explain the naming.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder (xMPL.sol 525-527) while approve sets the same allowance directly, and the vault is initialized with deposits open, so the empty supply is dormancy, not disuse."
  claims: "ab3d1f817879dcb2c80071323b310dfe2e8193222e96f76de697acbb75b3e58c"
related: []
---

## What happens

stSyrup, with no shares issued, lets a holder approve a spender by permit or a direct approve call. Permit recovers the signer and requires it to equal the holder; the holder's account is never asked. A holder whose account takes real code loses permit, not approve; a 7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x5458a294a75c3f58984a6476df4bc300e0f78ab7#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5458a294a75c3f58984a6476df4bc300e0f78ab7#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0x5458a294a75c3f58984a6476df4bc300e0f78ab7#readContract) is 0 and the vault holds no SYRUP at the block.

## Reviewer notes

### Mechanism

permit (xMPL.sol, lines 504-531) checks the deadline (line 505) and the s range and v (lines 509-513), hashes the permit struct with the holder's nonce, recovers the signer with the ecrecover precompile (line 525) and requires the result to equal the owner_ argument (line 527), then sets the allowance with _approve (line 530). Nothing calls isValidSignature, and neither ERC-1271 selector is in the code, so an account with real code is never asked. approve (lines 489-492) sets the caller's own allowance by a direct call. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so permit reverts ERC20:P:INVALID_SIGNATURE for such a holder; a 7702 delegation still recovers. The allowance mapping is written only by _approve (line 565), called from approve, increaseAllowance, decreaseAllowance, permit and transferFrom, so the owner has no path to a holder's allowance. At the block totalSupply is 0 and the vault holds no SYRUP; deposit (line 990) is open to anyone, so a deposit would create the first holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 504-531), and neither isValidSignature selector is in the bytecode.
- Ruled out: a pause, owner gate or flag that turns permit off: the code has no pause function, permit's guards are the deadline, the s/v range and the recovered signer (lines 504-527), and the owner's functions (setPendingOwner, updateVestingSchedule, cancelMigration, performMigration, scheduleMigration) never touch an allowance.
- Ruled out: an implementation used only by proxies: this address is the contract itself, its EIP-1967 implementation slot is empty, and its own storage holds the name, the asset and the owner.
- Ruled out: another signed function left out: the source recovers a signature only in permit; depositWithPermit and mintWithPermit pass the holder's signature to the underlying SYRUP token's permit (lines 1004 and 1025), which is SYRUP's check, not this contract's.
- Ruled out: an unused or retired copy: 0xc7E8b36E0766D9B04c93De68A9D47dD11f260B45 runs the same 9,790-byte code and carries the whole stSYRUP supply; this address is not an implementation and no function retires it (owner set, asset set, deposit open to anyone), so it is filed as its own address.
- Ruled out: a rated issue under the change alone: the recovery is the plain ecrecover builtin, given all remaining gas, so no fixed amount is set, and no replay of this address is listed.
- Ruled out: the name: the verified source's contract is xMPL, the code both copies run; this deployment's token name is Staked Syrup, symbol stSyrup.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
