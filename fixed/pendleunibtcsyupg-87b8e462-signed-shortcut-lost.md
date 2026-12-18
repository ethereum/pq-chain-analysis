---
id: pendleunibtcsyupg-87b8e462-signed-shortcut-lost
format: 2
title: PendleUniBTCSYUpg permit stops for holders whose accounts take real code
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
  address: '0x87b8e462080fa443a06d2bb119adb3828c407d78'
  name: PendleUniBTCSYUpg
  code: verified
  code_url: https://etherscan.io/address/0xd5f568cc0200b0c035d66b33082e0748fad6701f#code
  proxy_of: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  copies: 2
  family: cc2d9f952fb02a82f984e696cceaac40
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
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
  selector: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - what
- id: approve-body
  source: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 144
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd5f568cc0200b0c035d66b33082e0748fad6701f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x87b8e462080fa443a06d2bb119adb3828c407d78'
  fn: totalSupply()(uint256)
  is: '9179719'
  says: the SY token has a supply at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87b8e462, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PendleUniBTCSYUpg (proxy 0x87b8e462 to 0xd5f5...701f): permit (PendleERC20PermitUpg.sol lines 36-56)
    hashes the EIP-2612 Permit struct with the owner nonce, recovers with ECDSA (line 51) and requires the signer
    to equal the owner (line 52), then writes the allowance (line 54); approve (PendleERC20Upg.sol line 144) writes
    the caller''s own allowance with no signature. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account
    takes real code loses permit, approve keeps working, so nothing is locked. The refuter agreed with no objection
    and added its own probe: a valid permit executed at the proxy and the same signature under another owner reverted.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the permit hashes the EIP-2612 Permit struct with the owner nonce, recovers with ECDSA and requires the signer to equal the owner, then writes the allowance; approve sets the caller's own allowance with no signature. The row is a migration notice: a holder whose account takes real code loses permit, approve still works, so nothing is locked and INFORMATIONAL fits. Value 0 and the supply state do not change the rating; the address is in use."
  claims: "7016f920b61994e0dedf40834bff861524f9ded2d01b6340cd86019fce267753"
related: []
---

## What happens

PendleUniBTCSYUpg lets a holder set a spender allowance by signing a permit or by calling approve directly. The permit recovers the signature, requires it to equal the owner in the call, and writes the allowance. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5f568cc0200b0c035d66b33082e0748fad6701f#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xd5f568cc0200b0c035d66b33082e0748fad6701f#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol, line 36) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 51) and requires it to equal the owner argument (line 52), then writes the allowance (line 54). approve (contracts/sy/contracts/core/erc20/PendleERC20Upg.sol, line 144) sets the caller's own allowance with no signature. The code has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the implementation holds neither the current nor the legacy isValidSignature selector.
- Ruled out: The permit that runs is PendleERC20PermitUpg.sol, which SYBaseUpg inherits; the OpenZeppelin ERC20Permit template in the bundle is not the deployed body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
