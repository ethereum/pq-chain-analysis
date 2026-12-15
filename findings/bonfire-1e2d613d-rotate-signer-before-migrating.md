---
id: bonfire-1e2d613d-rotate-signer-before-migrating
format: 2
title: Bonfire signed burns stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the admin, a 2-of-6 Safe, can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  name: Bonfire
  code: verified
  code_url: https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the burn signer with setAllowedSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 245
  - 248
  has: _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(
  says: the burn request's signer is recovered with ECDSA from the EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  line: 214
  has: return _signer == allowedSigner;
  says: the recovered address must equal the stored allowedSigner
  for:
  - evidence-1
  - justification
  - what
- id: process
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 223
  - 226
  has: revert("Invalid req");
  says: a request whose signer does not match reverts
  for:
  - evidence-1
  - what
- id: mint
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 85
  - 122
  has: newWP.mintWithHouseTo(_req.to, House(_req.wpHouses[i]));
  says: after the signature check bonfireBurn burns the old NFTs and mints new ones with the signed houses
  for:
  - what
- id: setter
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 189
  - 196
  has: allowedSigner = _allowedSigner;
  says: setAllowedSigner, callable by DEFAULT_ADMIN_ROLE, replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x106a3e1b05ac5b8ef9cfd34fa02ffab11200ac0b'
  is: true
  says: the Safe 0x106a3e1b holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x106a3e1b05ac5b8ef9cfd34fa02ffab11200ac0b'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe that needs 2 owner approvals
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  fn: allowedSigner()(address)
  is: '0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: unpaused
  call: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  fn: paused()(bool)
  is: false
  says: signed burns are not paused
  for:
  - what
- id: minterdice
  call: '0x5407a892147f6ee615b569dc4a86b2006ee4a56e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  is: true
  says: Bonfire can still mint reforged Dice
  for:
  - what
- id: minterwp
  call: '0x34af8323051544628d5440aaedb505a477799787'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  is: true
  says: Bonfire can still mint reforged World Passes
  for:
  - what
- id: dicedirect
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 134
  - 160
  has: function burnDiceOnly(uint256[] calldata diceIds)
  says: a holder can burn and re-mint dice without a signature
  for:
  - what
- id: scarreddirect
  source: '0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1'
  file: contracts/Bonfire.sol
  lines:
  - 171
  - 184
  has: newWP.mintWithHouseTo(msg.sender, House.Scarred);
  says: a holder can burn World Passes for Scarred ones without a signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1e2d613d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the admin Safe
    can replace it with setAllowedSigner; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bonfireBurn accepts only ECDSA.recover == allowedSigner (Bonfire.sol:214,245-248); setAllowedSigner is admin-only and a 2-of-6 Safe holds the role; path live (unpaused, minter roles)"
  claims: "2a22d7e0a4fb04c11e0dbf8738ec9afeea0c56541244cf36a2ec59e75d55331b"
related: []
---

## What happens

Bonfire burns old Dice and World Pass NFTs and mints new ones when a request carries an ECDSA signature of one stored signer key. If that key's account takes real code, signed burns stop; a delegation keeps working, and dice-only and Scarred burns need no signature.

## Evidence

- [bonfireBurn](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) recovers the request's signer with ECDSA and accepts it only if it equals allowedSigner.
- [setAllowedSigner](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) lets the admin role, held by a 2-of-6 Safe, replace the signer key.

## Reviewer notes

### Mechanism

bonfireBurn (Bonfire.sol, lines 68-127) calls _processRequest (lines 218-238), which calls verify (lines 203-210): _recoverAddress (lines 241-249) recovers the EIP-712 BurnRequest digest with ECDSA.recover, and _canSignBurnRequest (lines 213-215) requires the recovered address to equal the stored allowedSigner. On success it burns the old World Passes and dice of req.to and mints new ones with the houses the request names. At the block allowedSigner is 0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2, an account with no code and nonce 498; the contract is not paused; Bonfire holds MINTER_ROLE on the reforged Dice (0x5407a892147f6ee615b569dc4a86b2006ee4a56e) and World Pass (0x34af8323051544628d5440aaedb505a477799787). setAllowedSigner (lines 189-196) is onlyRole(DEFAULT_ADMIN_ROLE); 0x106a3e1b05ac5b8ef9cfd34fa02ffab11200ac0b, a Safe 1.3.0 with threshold 2 and six owners, holds that role. burnDiceOnly (lines 134-164) and joinScarred (lines 171-187) re-mint dice and Scarred World Passes for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: _recoverAddress uses ECDSA.recover only (lines 241-249), and _canSignBurnRequest is a plain equality (line 214).
- Ruled out: A closed path: paused() is false, allowedSigner is set, and Bonfire still holds MINTER_ROLE on both reforged collections at the block.
- Ruled out: A break with nobody migrating: the recovery goes through the Solidity ecrecover call with all gas forwarded, no fixed gas amount (ECDSA.sol line 169).
- Ruled out: Funds held: the address holds 0 ETH and no priced tokens; it burns and mints NFTs but escrows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
