---
id: usnupgradeablehyperlane-961e78b2-signed-shortcut-lost
format: 2
title: USNUpgradeableHyperlane permit stops for holders whose accounts take real code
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
  address: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  name: USNUpgradeableHyperlane
  code: verified
  code_url: https://etherscan.io/address/0x961e78b26f6984a2ddac42e4ce5b8014a311608e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e92400fa2c7d3847bbd09d275a502b7be29e8eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x961e78b26f6984a2ddac42e4ce5b8014a311608e'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero at this block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-961e78b2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USNUpgradeableHyperlane carries an EIP-2612 permit: permit (ERC20PermitUpgradeable.sol line 49) hashes
    the Permit struct with the owner nonce, recovers with ECDSA (line 66) and reverts ERC2612InvalidSigner unless
    the signer equals the owner (line 67), then writes the allowance (line 71); approve (ERC20Upgradeable.sol line
    150) writes the caller''s own allowance. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes
    real code loses permit, approve keeps working, so nothing is locked. The supply is zero at the block and the
    address is called (4 transactions in 90 days). The refuter agreed with no objection.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the permit hashes the EIP-2612 Permit struct with the owner nonce, recovers with ECDSA and requires the signer to equal the owner, then writes the allowance; approve sets the caller's own allowance with no signature. The row is a migration notice: a holder whose account takes real code loses permit, approve still works, so nothing is locked and INFORMATIONAL fits. Value 0 and the supply state do not change the rating; the address is in use."
  claims: "c1f4e42da8e570cbedd380e1596a2450357a2b37f8a82fea99297ca86d9b23a3"
related: []
---

## What happens

USNUpgradeableHyperlane sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ECDSA and requires it to equal the owner in the call. A holder whose account takes real code loses permit; approve keeps working. The supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0x961e78b26f6984a2ddac42e4ce5b8014a311608e#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x961e78b26f6984a2ddac42e4ce5b8014a311608e#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 49) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 66) and reverts ERC2612InvalidSigner unless it equals the owner (line 67), then writes the allowance (line 71). approve (@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol, line 150) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: The permit that runs is the OpenZeppelin 5.1 ERC20PermitUpgradeable body that USNUpgradeableHyperlane inherits (line 22 of contracts/USNUpgradeableHyperlane.sol).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
