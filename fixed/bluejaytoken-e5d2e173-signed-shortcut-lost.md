---
id: bluejaytoken-e5d2e173-signed-shortcut-lost
format: 2
title: BluejayToken permit stops for holders whose accounts take real code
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
  address: '0xe5d2e173b120341face9e9970889c9fe64081ffd'
  name: BluejayToken
  code: verified
  code_url: https://etherscan.io/address/0x8a86226f383c830e0fd91b88d5ea7fbba3de876d#code
  proxy_of: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  copies: 1
  upgradeable: 'yes'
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
  code: '0xe5d2e173b120341face9e9970889c9fe64081ffd'
  is: contract
  bytes: 811
  says: the address runs an EIP-1967 proxy
  for:
  - notes
- id: permit-fn
  selector: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 48
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 64
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - what
- id: approve-body
  source: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 138
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8a86226f383c830e0fd91b88d5ea7fbba3de876d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xe5d2e173b120341face9e9970889c9fe64081ffd'
  fn: totalSupply()(uint256)
  is: '549288280645321183812559'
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
- who: r3-e5d2e173, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BluejayToken runs behind an EIP-1967 proxy: permit recovers with ECDSAUpgradeable.recover and requires
    the recovered address to equal the owner named in the call, then writes the allowance; approve writes the caller''s
    own allowance. PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working,
    so nothing is locked. The refuter (run by the reader after two sub-agent timeouts) agreed: a freshly signed
    permit was accepted from a third party, the same signature naming another owner reverted ERC20Permit: invalid
    signature, approve returned true, neither ERC-1271 selector is present, and the recovery forwards all gas.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy 0xe5d2e173 delegates to BluejayToken 0x8a86226f at block 26,438,999: permit recovers with ECDSAUpgradeable.recover and requires signer == owner before writing the allowance, a fresh signature is accepted from a third party and the same one naming another owner reverts ERC20Permit: invalid signature, approve returns true with no signature, neither ERC-1271 selector is present, and the recovery forwards all gas. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "b6d2ded154c7659eace13c43097e82900f8ea55dc5d69ff3e19b15e822e5e8e4"
related: []
---

## What happens

BluejayToken sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ECDSA and requires it to equal the owner in the call. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8a86226f383c830e0fd91b88d5ea7fbba3de876d#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x8a86226f383c830e0fd91b88d5ea7fbba3de876d#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol line 48) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSAUpgradeable.recover (line 63) and reverts unless it equals the owner (line 64), then writes the allowance (line 66). approve (ERC20Upgradeable.sol line 138) sets the caller's own allowance with no signature.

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
