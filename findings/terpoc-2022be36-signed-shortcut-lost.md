---
id: terpoc-2022be36-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit has no ERC-1271 branch; the holder's direct approve call is a separate function.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2022be364c2c0b46bb693d154bfb8eb5476a877d'
  name: TERPOC
  code: verified
  code_url: https://etherscan.io/address/0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed#code
  proxy_of: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  copies: 2
  family: 8cdb7cf5410f3de0861c6cb63d0c5266
  upgradeable: 'yes'
  admin: '0x4383087d92794c17da3142e4fe55adff0306e4ae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly before moving their accounts to real code.
evidence_level: source
checks:
- id: name
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: contracts/TERPOC.sol
  line: 15
  has: contract TERPOC is
  says: the implementation's contract is TERPOC
  for:
  - name
- id: implslot
  storage: '0x2022be364c2c0b46bb693d154bfb8eb5476a877d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
- id: permit-head
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA and holds no isValidSignature call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the signer equals owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit ends with _approve
  for:
  - what
- id: ecrecover
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector 1626ba7e is absent from the implementation code
  for:
  - justification
  - what
- id: approve-head
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve function header
  for:
  - action
  - what
- id: approve-act
  source: '0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 157
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2022be364c2c0b46bb693d154bfb8eb5476a877d'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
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
- who: r-0x2022be36, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit has no ERC-1271 branch; the holder''s direct approve call is a separate
    function.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover, reverts unless signer == owner (line 67), ends in _approve; selector 1626ba7e absent; approve calls _approve; supply read 0."
  claims: "76e62d2cf8b3dbe9ca12b59455a561961e6cd4b452beb8178823a0baff4f2162"
related: []
---

## What happens

The permit function recovers the signer with ECDSA, requires it to equal the owner, and then calls _approve. The implementation code has no ERC-1271 selector. The holder's direct approve call also calls _approve. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xfdb6563b361bd602d9ba2a119eb9ec631ec97aed#code) recovers with ECDSA and compares the result with owner.

## Reviewer notes

### Mechanism

permit-body shows ECDSA.recover then the signer compared with owner; ecrecover shows the recovery in the library; permit-approve shows _approve; no1271 shows no ERC-1271 selector in the implementation; approve-head and approve-act show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: permit-body holds none and no1271 finds no selector in the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
