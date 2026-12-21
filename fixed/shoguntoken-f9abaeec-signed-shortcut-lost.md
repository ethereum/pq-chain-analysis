---
id: shoguntoken-f9abaeec-signed-shortcut-lost
format: 2
title: ShogunToken permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9abaeec0334fd30804446db7423abe0c02ef47d'
  name: ShogunToken
  code: verified
  code_url: https://etherscan.io/address/0x8949dad04f5f78425df67720849668c5a10fb10f#code
  proxy_of: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ce5459653371dd9551b3e8f675f341dda476197'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0xf9abaeec0334fd30804446db7423abe0c02ef47d'
  is: contract
  bytes: 1554
  says: the address runs an EIP-1967 proxy
  for:
  - notes
- id: permit-fn
  selector: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - what
- id: approve-body
  source: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 137
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8949dad04f5f78425df67720849668c5a10fb10f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xf9abaeec0334fd30804446db7423abe0c02ef47d'
  fn: totalSupply()(uint256)
  is: '4318892925412835367252068'
  says: the token has a supply through the proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9abaeec, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShogunToken runs behind an EIP-1967 proxy: a freshly signed permit is accepted from a third party
    and the same signature naming another owner reverts 0x08c379a0; approve writes the caller''s own allowance and
    returned true; the recovery forwards all gas, neither ERC-1271 selector is present. PQ-19, INFORMATIONAL: a
    holder whose account takes real code loses permit, approve keeps working. The refuter (run by the reader after
    sub-agent timeouts) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy 0xf9abaeec delegates to ShogunToken 0x8949dad0: a fresh permit signature is accepted from a third party and the same one naming another owner reverts 0x08c379a0, approve returns true with no signature, neither ERC-1271 selector is present, and the recovery forwards all gas. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "0b627d8eb6b4b85d71e2684737b79eb45188df04b43516cdb68d588bd3f9621f"
related: []
---

## What happens

ShogunToken sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ECDSA and requires it to equal the owner in the call. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8949dad04f5f78425df67720849668c5a10fb10f#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x8949dad04f5f78425df67720849668c5a10fb10f#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol line 47) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSAUpgradeable.recover (line 62) and reverts unless it equals the owner (line 63), then writes the allowance (line 65). approve (ERC20Upgradeable.sol line 137) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the implementation holds neither the current nor the legacy isValidSignature selector.
- Ruled out: The permit that runs is draft-ERC20PermitUpgradeable.sol, which the token inherits; the interface file in the bundle is not the deployed body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
