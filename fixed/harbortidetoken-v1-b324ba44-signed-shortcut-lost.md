---
id: harbortidetoken-v1-b324ba44-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb324ba448ac468015cb86039314ada42e198aa5c'
  name: HarborTideToken_v1
  code: verified
  code_url: https://etherscan.io/address/0x101aa02f402855027d9e6c1c0e088a6428a6dbf9#code
  proxy_of: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve once their accounts take real code, or upgrade permit to ask such accounts through
  ERC-1271.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xb324ba448ac468015cb86039314ada42e198aa5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  says: the proxy runs the HarborTideToken_v1 code
  for:
  - evidence-3
  - what
- id: initialized
  storage: '0xb324ba448ac468015cb86039314ada42e198aa5c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's initializer ran (version 1), so the permit domain is set
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb324ba448ac468015cb86039314ada42e198aa5c'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has supply at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xb324ba448ac468015cb86039314ada42e198aa5c'
  fn: owner()(address)
  args: []
  is: '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
  says: the owner, who can upgrade the code, is set at the block
  for:
  - action
  - evidence-3
- id: permit-inherit
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: src/token/HarborTideToken_v1.sol
  line: 50
  has: ERC20PermitUpgradeable,
  says: the token inherits OpenZeppelin's upgradeable permit
  for:
  - what
- id: permit-recover
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 60
  has: if (block.timestamp > deadline) {
  says: permit checks the signature's deadline and uses the holder's next nonce
  for:
  - evidence-3
  - what
- id: ecrecover
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  source: '0x101aa02f402855027d9e6c1c0e088a6428a6dbf9'
  file: src/token/HarborTideToken_v1.sol
  line: 104
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the token's code
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b324ba44, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HarborTideToken_v1 proxy, initialized (supply 1e27): permit ECDSA-only, approve the direct twin,
    live; the owner can upgrade. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the holder, approve direct; impl slot, initialized, supply and owner read; owner-only upgrade in source"
  claims: "c3031c9a52d25f08110c1d7ecc9b4977348fb1e698de3d48c66f7db976bdeea9"
related: []
---

## What happens

This upgradeable token lets a holder approve a spender with a signed permit, checked by ECDSA against the holder's address. A holder whose account takes real code loses permit; approve still works, and so does permit under an EIP-7702 delegation. Permit is live at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb324ba448ac468015cb86039314ada42e198aa5c#code) recovers the signer with ECDSA and reverts unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xb324ba448ac468015cb86039314ada42e198aa5c#code) sets the same allowance for the caller, with no signature.
- The [proxy](https://etherscan.io/address/0xb324ba448ac468015cb86039314ada42e198aa5c#code) is initialized and has supply; permit checks only its deadline and nonce, and the owner can upgrade the code.

## Reviewer notes

### Mechanism

The proxy delegates every call to the HarborTideToken_v1 code named in its implementation slot. permit (ERC20PermitUpgradeable, lines 47-70) reverts past the deadline, builds the EIP-712 hash with the holder's next nonce, recovers the signer with ECDSA.recover (which calls ecrecover), reverts unless it equals the holder, then sets the allowance. approve (ERC20Upgradeable, lines 143-147) sets the same allowance for the caller. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so its permit reverts; approve still works. _authorizeUpgrade is onlyOwner, so the owner can upgrade permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with the holder directly (lines 64-67); no isValidSignature or SignatureChecker appears in the source.
- Ruled out: PQ-17: the recovered address is compared with the holder named in the call, not a stored key, and approve is the direct twin.
- Ruled out: a pause or cap on permit: the only checks on the path are the deadline (line 56) and the nonce (line 60); the token's inheritance list (lines 47-58) has no pause.
- Ruled out: not in use: the proxy's implementation slot names this code and the proxy is initialized with supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
