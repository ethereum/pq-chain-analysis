---
id: invarcoin-125b1f77-signed-shortcut-lost
format: 2
title: InvarCoin holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  name: InvarCoin
  code: verified
  code_url: https://etherscan.io/address/0x125b1f77ef927eff08edd362c00bf059ffd9d3e6#code
  copies: 2
  family: 2078416e161d32d9d7cb725e48b55721
  upgradeable: 'no'
  admin: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell InvarCoin holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: inherits
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: src/InvarCoin.sol
  line: 89
  has: contract InvarCoin is ERC20, ERC20Permit, Ownable2Step, Pausable, ReentrancyGuard {
  says: InvarCoin is an ERC-20 with OpenZeppelin's permit
  for:
  - what
- id: recover
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: ERC20Permit.sol
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: permit-sel
  selector: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
- id: no-1271
  selector: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: deposit-mint
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: src/InvarCoin.sol
  lines:
  - 427
  - 429
  has: _mint(receiver, glUsdMinted);
  says: deposit takes the user's USDC and mints INVAR shares for it
  for:
  - what
  - whose
- id: withdraw-pay
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: src/InvarCoin.sol
  lines:
  - 487
  - 513
  has: USDC.safeTransfer(receiver, usdcOut);
  says: withdraw burns the user's shares and pays USDC back
  for:
  - whose
- id: code
  code: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  is: contract
  bytes: 22007
  says: the address runs the 22,007-byte InvarCoin code itself, not a proxy
  for:
  - notes
- id: supply
  call: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: totalSupply()(uint256)
  is: '136701000000000000'
  says: INVAR shares in supply at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: paused()(bool)
  is: false
  says: whether deposits and withdrawals are paused at the block (permit and approve are not gated)
  for:
  - evidence-3
  - what
- id: owner
  call: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: owner()(address)
  is: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
  says: the owner who can pause and run the owner-only functions
  for:
  - notes
- id: pending-owner
  call: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: a pending owner, if any
  for:
  - notes
- id: owner-code
  code: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
  is: empty
  says: whether the owner's account has code
  for:
  - notes
- id: owner-nonce
  nonce: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
  is: 619
  says: the owner's account has sent transactions
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  is: '136701'
  says: USDC the vault holds for its depositors
  for:
  - evidence-3
  - whose
- id: bear-held
  call: '0xede56a22771c7fda8b80cc1a1fa2b54420cd4a5d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  is: '0'
  says: BEAR tokens the vault holds
  for:
  - notes
- id: stale-nav
  call: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  fn: totalAssets()(uint256)
  reverts_with: '0xd37242ff'
  says: 'totalAssets reverts at the block: the basket price feed is stale'
  for:
  - what
- id: deposit-oracle
  source: '0x125b1f77ef927eff08edd362c00bf059ffd9d3e6'
  file: src/InvarCoin.sol
  lines:
  - 414
  - 415
  has: OracleLib.getValidatedPrice(BASKET_ORACLE
  says: deposit reads the basket price before minting, so it reverts while the price is stale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-125b1f77, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''not paused'' presents the vault as live, but the basket oracle is stale (totalAssets
    reverts PythAdapter__StalePrice) so deposit and lpDeposit revert, with 0 transactions in 90 days; the card should
    state the vault is dormant (deposits blocked by a stale price feed, restartable by a price update) as the dormancy
    rule requires (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. InvarCoin, verified source. Refuter objection (what-3 presented
    the vault as live) resolved: the card now says deposits revert at the block on a stale basket price, with the
    refuter''s totalAssets revert and source checks; the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit lines 59-64 require the ECDSA signer to be the owner, approve lines 120-124 is direct; totalAssets reverts, so deposits are dormant as stated"
  claims: "84d26d6e3e240086e60ad68429ea7606274a42dbd3cec32be9357a257c53a66b"
related: []
---

## What happens

InvarCoin, a USDC vault share, sets an allowance by approve, or by permit when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but keeps approve. About 0.14 INVAR exist; deposits revert at the block because its basket price is stale.

## Evidence

- [permit](https://etherscan.io/address/0x125b1f77ef927eff08edd362c00bf059ffd9d3e6#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x125b1f77ef927eff08edd362c00bf059ffd9d3e6#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x125b1f77ef927eff08edd362c00bf059ffd9d3e6#readContract) has 0.136701 INVAR in supply, holds 0.136701 USDC and is not paused.

## Reviewer notes

### Mechanism

InvarCoin (src/InvarCoin.sol line 89) inherits OpenZeppelin v5.5 ERC20Permit and overrides neither permit, approve nor _update. permit (ERC20Permit.sol, lines 42-65) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 190; runtime code PUSH1 0x01 GAS STATICCALL), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch and neither isValidSignature selector is in the runtime code. approve (ERC20.sol, lines 120-124) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. Pausing does not gate permit or approve (only deposit, withdraw, lpDeposit, harvest, donateUsdc, deployToCurve and replenishBuffer carry whenNotPaused). Users deposit USDC for INVAR shares (deposit, lines 405-430) and burn shares for USDC (withdraw, lines 473-520), so what the vault holds is depositors' money. At block 26,438,999 the owner is 0x5a71...0d6b, an account without code that has sent 619 transactions, with no pending owner; the vault holds 0.136701 USDC and no BEAR against 0.136701 INVAR. At the block the vault is dormant: totalAssets reverts with a stale-price error and deposit reads the same basket price (lines 414-415), so new deposits revert until the price is updated; permit and approve are not gated by it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65) and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a failure with nobody migrating: the only recovery calls ecrecover with all remaining gas (PUSH1 0x01 GAS STATICCALL), no fixed gas amount.
- Ruled out: a second signed path in this contract: the source has no other recovery; depositWithPermit (lines 443-463) passes the signature to USDC's own permit, which USDC checks, not this contract, and on failure falls back to an existing USDC allowance, so deposit stays open by approve plus a direct deposit call.
- Ruled out: implementation code unused on its own: not a proxy, no delegatecall in the code, and the address runs the InvarCoin code itself (code check).
- Ruled out: the other address running this code (the family has 2) is not this card's: it is not named in the dossier and is left to its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
