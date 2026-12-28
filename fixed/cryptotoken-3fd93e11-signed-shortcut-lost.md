---
id: cryptotoken-3fd93e11-signed-shortcut-lost
format: 2
title: BONDAGANI permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  name: CryptoToken
  code: verified
  code_url: https://etherscan.io/address/0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x275d434f49e9431ae25a0928321aa9a544c58efa'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: inherits
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: contracts/CryptoToken.sol
  line: 14
  has: contract CryptoToken is ERC20, ERC20Burnable, ERC20Permit, Ownable {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: recover
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit approves the spender over the holder's own tokens
  for:
  - whose
- id: ecrecover
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4'
  fn: totalSupply()(uint256)
  is: '1071098121058116666666'
  says: 1,071.098 tokens are in circulation at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3fd93e11, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BONDAGANI (CryptoToken): permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit is ECDSA-only; approve sets the same allowance by a direct call: PQ-19, INFORMATIONAL."
  claims: "27e245a4f604906a839331d3286bb164630e0002a8e2786a1069a4bf89c92ba1"
related: []
---

## What happens

The BONDAGANI token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account moves to real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x3fd93e116c344a74c2cfe4e4e4692244f27c46f4#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

CryptoToken (line 14) inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 190), reverts unless the signer equals the holder (line 60), then calls _approve(owner, spender, value). approve (ERC20.sol lines 120-123) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it, while approve and transfer stay open. The token holds nothing itself; at the block 1,071.098 tokens are in circulation out of a 1.2 billion cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 59-62 compare the recovered address only).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 190).
- Ruled out: a rated issue: no other party holds a signature that the contract re-checks later; permit is used once and approves immediately.
- Ruled out: an unused address: totalSupply is 1,071.098 tokens at the block, so tokens were minted and are held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
