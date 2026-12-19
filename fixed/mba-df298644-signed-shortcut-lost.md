---
id: mba-df298644-signed-shortcut-lost
format: 2
title: MBA token holders whose accounts take real code lose permit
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
  address: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  name: MBA
  code: verified
  code_url: https://etherscan.io/address/0x050b174994feadb8342abe5134afe48e9f25bc2b#code
  proxy_of: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf9eecf0f0e57e500a71f28996b68b68c75c5afaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: function permit(
  says: permit is defined here and sets the allowance after the check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must equal the holder named in the call
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x050b174994feadb8342abe5134afe48e9f25bc2b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-reverts
  call: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x70aa77b950c3de638cbac0a862c2f783dcc23593'
  - '0x70aa77b950c3de638cbac0a862c2f783dcc23593'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: permit runs at this address and rejects a signature that does not recover the holder
  for:
  - what
- id: approve-call
  call: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70aa77b950c3de638cbac0a862c2f783dcc23593'
  - 0
  from: '0x70aa77b950c3de638cbac0a862c2f783dcc23593'
  is: true
  says: a holder can call approve directly at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  fn: totalSupply()(uint256)
  is: 370516473518659787774388
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  fn: symbol()(string)
  is: MBA
  says: the token's symbol at this address is MBA
  for:
  - what
- id: domain
  call: '0xdf298644967f7b046c178ae37a3ec9d1614ffdc2'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x49ac561794713cd7a1f46e56fb526e7d74f5b4cf5bb525413de8ed6e36731ded'
  says: the permit domain separator is set at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-df298644, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: MBA proxy (EIP-1967 slot names implementation 0x050b1749) permit
    recovers with ECDSA and compares to holder with no ERC-1271, direct approve stays open; proxy in use with MBA
    supply'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; MBA proxy permit uses ECDSA.recover against holder with no ERC-1271 selector, approve is direct; proxy in use with non-zero supply and permit reverts on bad signature."
  claims: "3da6861d971ce6c85fbd59d9ffd540680aebc1ba2d1ed4fdc501366ae2417960"
related: []
---

## What happens

MBA is an ERC-20 token with a live supply. A holder can approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x050b174994feadb8342abe5134afe48e9f25bc2b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x050b174994feadb8342abe5134afe48e9f25bc2b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy at this address runs implementation 0x050b174994feadb8342abe5134afe48e9f25bc2b (MBA, verified). permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest from owner, spender, value, _useNonce(owner) and deadline, recovers the signer with ECDSA.recover (line 66) and reverts with ERC2612InvalidSigner unless it equals the owner named in the call (lines 67-69), then calls _approve(owner, spender, value) (line 71). ECDSA.recover calls the ecrecover precompile at ECDSA.sol line 142 with no fixed gas cap. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance via _approve(_msgSender(), spender, value) with no signature. Under EIP-8151 ecrecover returns nothing once the owner's account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code, and permit never calls the holder's account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation code, and permit never calls the holder's account.
- Ruled out: another signed function on the token: in the verified source the only signature recovery is permit; mint, burn, resetMinter and withdrawStuckToken take no signature.
- Ruled out: a fixed gas cap on the recovery: ECDSA.recover calls ecrecover directly (ECDSA.sol line 142) and forwards the remaining gas; the dossier lists no replay of a failing transaction.
- Ruled out: a signature another party relies on later: permit checks the signature in the same call that sets the allowance, so nothing is rechecked after others act on it.
- Ruled out: an address not in use: the proxy is initialized, with symbol MBA and a non-zero total supply; owner() and minter() answer at this address.
- Ruled out: other copies of the code: the dossier lists none; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
