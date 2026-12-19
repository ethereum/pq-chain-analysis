---
id: liquiditypoolaavelongterm-52d0ee7a-rotate-signer-before-migrating
format: 2
title: Liquidity pool stops lending if its signing key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the MPC key's account takes real code; the admin role can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  name: LiquidityPoolAaveLongTerm
  code: verified
  code_url: https://etherscan.io/address/0x52d0ee7a870824fc683ea19c714c7bd110257788#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the MPC key with setMPCAddress (admin role) before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: contracts/LiquidityPool.sol
  line: 460
  has: address signer = digest.recover(signature);
  says: the borrow signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: contracts/LiquidityPool.sol
  line: 461
  has: require(signer == mpcAddress, InvalidSignature());
  says: the recovered address must equal the stored MPC address
  for:
  - evidence-1
  - justification
  - what
- id: borrow
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: contracts/LiquidityPool.sol
  line: 175
  has: _validateMPCSignatureWithCaller(borrowToken, amount, target, targetCallData, nonce, deadline, signature);
  says: borrow validates the MPC signature before lending
  for:
  - what
- id: ecrecover
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 149
  has: if (signer == address(0)) {
  says: an empty recovery result is an invalid signature, which recover turns into a revert
  for:
  - what
- id: setter
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: contracts/LiquidityPool.sol
  lines:
  - 320
  - 325
  has: function setMPCAddress(address mpcAddress_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setMPCAddress replaces the MPC address and is restricted to the admin role
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  file: contracts/LiquidityPool.sol
  lines:
  - 286
  - 291
  has: onlyRole(LIQUIDITY_ADMIN_ROLE)
  says: only the liquidity admin role can take deposited funds out
  for:
  - notes
- id: paused
  call: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - what
- id: borrow-paused
  call: '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  is: '0'
  says: the pool holds no USDC
  for:
  - what
- id: ausdc
  call: '0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52d0ee7a870824fc683ea19c714c7bd110257788'
  is: '0'
  says: the pool holds no Aave USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-52d0ee7a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Liquidity pool stops lending if its signing key takes real code. The pool lends only on an ECDSA
    signature from its stored MPC key. If that key''s account moves to real code, its signatures are refused and
    every signed borrow fails; an EIP-7702 delegation keeps working. At the block it is paused and holds no ETH,
    USDC or aUSDC. Replace the MPC key with setMPCAddress (admin role) before that key''s account moves to real
    code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

The pool lends only on an ECDSA signature from its stored MPC key. If that key's account moves to real code, its signatures are refused and every signed borrow fails; an EIP-7702 delegation keeps working. At the block it is paused and holds no ETH, USDC or aUSDC.

## Evidence

- [_validateSig](https://etherscan.io/address/0x52d0ee7a870824fc683ea19c714c7bd110257788#code) recovers the signer with ECDSA and requires it to equal the stored MPC address.
- [setMPCAddress](https://etherscan.io/address/0x52d0ee7a870824fc683ea19c714c7bd110257788#code) lets the admin role replace that key.

## Reviewer notes

### Mechanism

borrow, borrowMany, borrowAndSwap and borrowAndSwapMany call _validateMPCSignatureWithCaller, which ends in _validateSig (LiquidityPool.sol, lines 459-465): digest.recover(signature) with OpenZeppelin ECDSA, then require(signer == mpcAddress). ECDSA.tryRecover returns an error when ecrecover gives address(0), and recover reverts. Under EIP-8151, ecrecover gives nothing for an account with real code, so a signature of the MPC key is refused once that account holds real code. mpcAddress is replaced by setMPCAddress (lines 320-325), restricted to DEFAULT_ADMIN_ROLE. The key at the block is an account with no code and nonce 0, so it is presumed live. The pool is paused (paused and borrowPaused are true) and holds no ETH, USDC or aUSDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the MPC key: _validateSig has none (lines 459-465); isValidSignature (lines 567-576) checks signerAddress, a different key, which has code at the block and is asked through ISigner.
- Ruled out: a direct call that does the same act: borrowLongTerm (LiquidityPoolAaveLongTerm.sol, line 58) needs BORROW_LONG_TERM_ROLE and no signature, but it is not a borrow to a caller's target call, so it is not the same act.
- Ruled out: other copies: the dossier lists none.
- Ruled out: use: the one call in 90 days (tx 0x03a21ff5...) went to another contract (redeemDelegations) and the traced recoveries by this address are empty; not cited.
- Ruled out: who holds the admin role and the pauser role is not read here, so whether the key can be replaced, or the pool unpaused, is a question.

### Questions

- Who holds DEFAULT_ADMIN_ROLE (can call setMPCAddress and grant roles) and PAUSER_ROLE (can call unpause) at block 26,438,999? Only RoleGranted/RoleRevoked logs of this address show it; if nobody holds them, the pool stays paused and the key cannot be replaced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
