---
id: symmcoin-f06da2fa-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  name: SymmCoin
  code: verified
  code_url: https://etherscan.io/address/0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2#code
  copies: 2
  family: b7e85297bd9991231b6bae5b4f8a835c
  upgradeable: 'no'
  admin: '0x6d9e19c7b36044947ef1b92b9f6a150961965602'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  is: contract
  bytes: 8764
  says: the address runs its own 8,764 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x46Ae7cD01367327c75f2F73d4a3f0D4b320C7673'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x6946055eda6557445131571d84082c363762573b194f2000314d52c6eadc6db7'
  - '0x4a7ca813a8debf23320bca746f52dc5d47297984a306cc23adf62a7c1452e1e7'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x6946055eda6557445131571d84082c363762573b194f2000314d52c6eadc6db7'
  - '0x4a7ca813a8debf23320bca746f52dc5d47297984a306cc23adf62a7c1452e1e7'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply at this block
  for:
  - what
- id: name-src
  source: '0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2'
  file: /media/eagle/Data/Source/Symmetric/Symmetric.SymmCoin/contracts/symmcoin.sol
  line: 11
  has: contract SymmCoin is ERC20Snapshot, ERC20Burnable, AccessControl, Ownable, ERC20Permit {
  says: the verified source names the contract SymmCoin
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f06da2fa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SymmCoin has an EIP-2612 permit and a direct approve: a freshly signed permit is accepted from a
    third party and the same signature naming another owner reverts 0x08c379a0; approve writes the caller''s own
    allowance and returned true; the recovery forwards all gas, neither ERC-1271 selector is present, and the supply
    is zero. PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. The
    header names the contract SymmCoin from the verified source; its token name is Symmetric. The refuter (run by
    the reader after sub-agent timeouts) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code at 0xf06da2fa has the EIP-2612 permit and a direct approve; a fresh signature is accepted from a third party and the same one naming another owner reverts 0x08c379a0, approve returns true with no signature, neither ERC-1271 selector is present, the recovery forwards all gas, and totalSupply() is 0. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "90bd670bae6f58239c691127293e6dc00b6640471f12b6cf4356a6a71d3dbeca"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working. The supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xf06da2fa70af9f7ad56be04a5da243d5e41a3bf2#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with ERC20Permit: invalid signature; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
