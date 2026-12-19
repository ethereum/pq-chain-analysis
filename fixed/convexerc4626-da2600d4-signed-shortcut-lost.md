---
id: convexerc4626-da2600d4-signed-shortcut-lost
format: 2
title: 'Unissued steCRVCVX: permit fails for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; nothing is held
  at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  name: ConvexERC4626
  code: verified
  code_url: https://etherscan.io/address/0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc#code
  copies: 2
  family: 0c19f0add2ce89c6c8dad165e07bac23
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell depositors, when any appear, that permit stops once their account takes real code; a direct approve
  keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  file: ConvexERC4626.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: approve-body
  source: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  file: ConvexERC4626.sol
  line: 68
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is defined here; it takes the owner from the caller
  for:
  - evidence-2
  - what
- id: recover
  source: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  file: ConvexERC4626.sol
  line: 149
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  file: ConvexERC4626.sol
  line: 151
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-fn
  selector: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
- id: supply
  call: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the token has no supply at the block: nobody holds shares'
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  fn: symbol()(string)
  is: steCRVCVX
  says: the vault shares' symbol is steCRVCVX
  for:
  - what
- id: empty-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - justification
  - what
- id: empty-asset
  call: '0x06325440d014e39736583c165c2963ba99faf14e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  is: 0
  says: the vault holds none of its underlying token at the block
  for:
  - justification
  - what
- id: staked
  call: '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault's staked position in its Convex pool is zero at the block
  for:
  - justification
  - what
- id: empty-cvx
  call: '0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc'
  is: 0
  says: the vault holds no CVX at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-da2600d4-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ConvexERC4626, the vault whose shares are the steCRVCVX LP token: permit recovers the signer with
    the ecrecover precompile and requires it to equal the owner argument, with no ERC-1271 selector in the 8,193-byte
    runtime code, so a holder whose account takes real code loses permit while approve keeps working by direct call.
    PQ-19 INFORMATIONAL, impact liveness: at the block the token has no supply and the vault holds nothing (no ETH,
    no underlying steCRV, zero staked position, no CVX), so nobody holds shares yet; the deployment is standalone,
    not a proxy, with no upgrade path, so the signed path is live but unused, not closed. Action: tell depositors,
    when any appear, to approve directly once their account takes real code. Corrections: the access wording in
    the notes and the ruled-out entry made neutral per the owner''s wording rule (the card says only that no deposit
    has happened); author and both refuters agreed unchanged; verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit recovers with the ecrecover precompile and requires the recovered address to equal the owner argument (recover, match), approve sets the caller's allowance by direct call (approve-body, approve-fn), and both ERC-1271 selectors are absent from the 8,193-byte runtime code (no-1271, no-1271-legacy). The dormant state holds at the block: totalSupply 0 (supply), no ETH, no underlying steCRV, a zero staked position and no CVX (empty-eth, empty-asset, staked, empty-cvx), so nobody holds shares yet; the standalone deployment means the signed path is live but unused, not closed, now stated without any access claim. INFORMATIONAL PQ-19 with impact liveness fits: nothing fails unless a holder itself moves its account to real code."
  claims: "8406433dfa4ebaf3e1c9b4c7954b51fd36b0f3c877a7f4ddc311b6adf07f0f7a"
related: []
---

## What happens

The token lets a holder set a spender's allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block the token has no supply and the vault holds nothing: nobody holds shares yet.

## Evidence

- [permit](https://etherscan.io/address/0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xda2600d4da3360e689bf2bc655fa01d3acd1c0bc#code) sets the same allowance by a direct call; the supply is zero at the block, so nobody holds any yet.

## Reviewer notes

### Mechanism

permit (ConvexERC4626.sol, line 116) checks the deadline, hashes the typed data with the token's EIP-712 domain and recovers the signer with ecrecover (line 149); the recovered address must equal the owner argument (line 151) before the allowance is set. It never asks an owner whose account has code through ERC-1271, and no other function in the verified source recovers a signature. Under EIP-8151 ecrecover returns no address when the recovered account holds real code, so an owner whose account takes real code cannot pass permit; an EIP-7702 delegation still recovers. approve (ConvexERC4626.sol, line 68) sets the caller's own allowance, so the holder keeps that act without a signature. The vault is the token: deposits mint these shares, and deposit, withdraw, redeem and the reward sweep move funds by direct call alone. State at block 26,438,999: the constructor set the name and symbol (steCRVCVX) but totalSupply is zero, and the vault holds no ETH, no underlying steCRV, no staked position in its Convex pool and no CVX, so nobody holds shares. The deployment is standalone: not a proxy, no upgrade path, no admin; no deposit has happened, so the signed path is live code with no holder yet, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-test path for an owner with code: neither isValidSignature selector is in the runtime code, and the source of permit has no such branch.
- Ruled out: Another signed function left out of this card: permit is the only function in the verified source that recovers a signature.
- Ruled out: A loss of funds: deposit, withdraw, redeem and the reward sweep move funds without a signature, and the vault holds nothing at the block.
- Ruled out: The signed path closed for good: it is not. The vault is immutable and no deposit has happened, so the permit waits for its first depositor; only holders are missing.
- Ruled out: An implementation or clone whose state serves holders elsewhere: the code has no delegatecall and the tool read no proxy pointing here; the card reads this address's own state.
- Ruled out: Use today: the supply is zero, the vault holds nothing, and the row's 90-day read shows no transaction calling it; the notice waits for depositors.
- Ruled out: Other copies of this code: the header counts 2 addresses on it; each copy in use is its own row, and this card reads only this address's supply and holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
