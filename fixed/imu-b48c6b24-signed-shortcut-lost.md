---
id: imu-b48c6b24-signed-shortcut-lost
format: 2
title: IMU holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  name: IMU
  code: verified
  code_url: https://etherscan.io/address/0x39eacef0ee562109df742c989e9d5227d4c17d2e#code
  proxy_of: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb91d57d8f7bd2898f1251239e5816d2de45db228'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: permit-fn
  selector: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x39eacef0ee562109df742c989e9d5227d4c17d2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 'the token has a supply at this address: holders use it here'
  for:
  - what
  - whose
- id: symbol
  call: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  fn: symbol()(string)
  is: IMU
  says: the token's symbol is IMU
  for:
  - what
- id: tname
  call: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  fn: name()(string)
  is: Immunefi
  says: the token's name is Immunefi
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
- who: r-b48c6b24, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Immunefi IMU token proxy (implementation 0x39eacef0 in the EIP-1967 slot): OpenZeppelin 5 permit
    is ECDSA-only, no ERC-1271 selector; direct approve still works, the pause blocks transfers only. Breaks only
    if a holder moves to real code. LOW to INFORMATIONAL, PQ-19 migration notice. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers with ECDSA and reverts unless signer==owner, no ERC-1271 path (ERC20PermitUpgradeable.sol:64-66); direct approve needs no signature (ERC20Upgradeable.sol:143-145)"
  claims: "c256429b4e0deff6479ea531783eee77f670f0e6a2442e72ca6c77b67bbc0dc0"
related: []
---

## What happens

The Immunefi (IMU) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x39eacef0ee562109df742c989e9d5227d4c17d2e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x39eacef0ee562109df742c989e9d5227d4c17d2e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs IMU, an OpenZeppelin 5 ERC20 with ERC20Permit. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 148), and reverts unless the recovered address equals the owner (lines 64-66) before setting the allowance. approve (ERC20Upgradeable, lines 143-145) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation's code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. The pause in IMU guards transfers (_update), not approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: IMU.sol adds only pause, unpause and mint, each role-gated; permit is the only recovery.
- Ruled out: an unused address: totalSupply() at this proxy is 1e28 base units and paused() is false at the block; the implementation itself has a zero supply and is not used alone.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery, no gas amount is fixed in IMU.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
