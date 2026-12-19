---
id: ethereumscaled18xbtcpendlesy-9d81e5d6-signed-shortcut-lost
format: 2
title: Permit recovers an ECDSA signer; approve is a direct call
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ECDSA.recover; approve is a separate direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d81e5d6117f27275f560c44881e895f31336142'
  name: EthereumScaled18XBTCPendleSY
  code: verified
  code_url: https://etherscan.io/address/0x9d81e5d6117f27275f560c44881e895f31336142#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/EthereumScaled18XBTCPendleSY.sol
  has: contract EthereumScaled18XBTCPendleSY is SYBase {
  says: the contract's declaration line
  line: 9
  for:
  - name
- id: permit-hdr
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20Permit.sol
  has: function permit(
  says: the permit function header
  line: 34
  for:
  - what
- id: permit-body
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with ECDSA.recover
  lines:
  - 34
  - 53
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20Permit.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal owner
  line: 50
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit then calls _approve
  line: 52
  for:
  - what
- id: ecdsa-lib
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's whole tryRecover function calls ecrecover
  lines:
  - 124
  - 145
  for:
  - justification
  - what
- id: approve-hdr
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20.sol
  has: function approve(address spender, uint256 amount)
  says: the direct approve function header
  line: 129
  for:
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20.sol
  line: 130
  has: address owner = _msgSender();
  says: approve sets owner to the caller
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x9d81e5d6117f27275f560c44881e895f31336142'
  file: src/lib/PendleERC20.sol
  has: _approve(owner, spender, amount);
  says: approve calls _approve for the caller
  line: 131
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x9d81e5d6117f27275f560c44881e895f31336142'
  has: 1626ba7e
  absent: true
  says: the runtime code has no isValidSignature selector
  for:
  - what
- id: supply
  call: '0x9d81e5d6117f27275f560c44881e895f31336142'
  fn: totalSupply()(uint256)
  is: 20000000000000000
  says: total supply reads 20000000000000000
  for:
  - what
- id: paused
  call: '0x9d81e5d6117f27275f560c44881e895f31336142'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: permit-valid
  call: '0x9d81e5d6117f27275f560c44881e895f31336142'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBeaab7729c40E7867095995d4beb35a2DcfbE6A7'
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  - 2000000000
  - 27
  - '0x14c977a9b4168b10b212c5ba5939358ffab6538612fcaa480c6a07fe77416d3e'
  - '0x28ebd896760379a17449a7b9083874527266e6f9ba3dd860360ceff964b38964'
  is: ''
  says: a permit signed by a throwaway key returns
  for:
  - what
- id: permit-bad
  call: '0x9d81e5d6117f27275f560c44881e895f31336142'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBeaab7729c40E7867095995d4beb35a2DcfbE6A7'
  - '0x00000000000000000000000000000000000000b1'
  - 1001
  - 2000000000
  - 27
  - '0x14c977a9b4168b10b212c5ba5939358ffab6538612fcaa480c6a07fe77416d3e'
  - '0x28ebd896760379a17449a7b9083874527266e6f9ba3dd860360ceff964b38964'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts with the invalid-signature message
  for:
  - what
- id: approve-call
  call: '0x9d81e5d6117f27275f560c44881e895f31336142'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  from: '0xBeaab7729c40E7867095995d4beb35a2DcfbE6A7'
  is: true
  says: a direct approve call from the throwaway address returns true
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
- who: r-0x9d81e5d6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ECDSA.recover; approve is a separate direct
    call.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:34-53) recovers via ECDSA.recover, requires signer==owner, _approve; approve (PendleERC20.sol:129-131) is the direct twin; permit live on node"
  claims: "3a30704d28c1a8f34de0bf4e44f425670195986240c4f5f477ae5b9d91298932"
related: []
---

## What happens

permit recovers an ECDSA signer, requires it to equal owner, then approves the spender. approve calls the same internal approval for the caller. The code has no isValidSignature selector. totalSupply() reads 20000000000000000, paused() false; a valid permit returns; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0x9d81e5d6117f27275f560c44881e895f31336142#code) recovers the signer with ECDSA.recover and requires it to equal owner.
- [approve](https://etherscan.io/address/0x9d81e5d6117f27275f560c44881e895f31336142#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit-body and ecdsa-lib show the recovery; permit-cmp the comparison with owner; permit-act the approval; approve-act the direct twin; no-1271 the absent selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-valid and permit-bad: the signature is checked as the same call with one changed value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
