---
id: contract-bfc2bcc8-signed-shortcut-lost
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
  address: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  code: bytecode
  code_url: https://etherscan.io/address/0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  is: contract
  bytes: 5789
  says: the address runs its own 5,789 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8cFa5bC8c46B6086e8752EAf0a9f33dd1c352631'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x29c2656432b605ffe3ea6720215e4aa52153e590b1b747a1a9f7b5a45ee0889a'
  - '0x13cb06889f3dcb01b96baff8b3d9185d88c99812ab149f228cdc0dfcd0c74f79'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x29c2656432b605ffe3ea6720215e4aa52153e590b1b747a1a9f7b5a45ee0889a'
  - '0x13cb06889f3dcb01b96baff8b3d9185d88c99812ab149f228cdc0dfcd0c74f79'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: INVALID_SIGNER
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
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
  bytecode: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38'
  fn: totalSupply()(uint256)
  is: '999901999799366773813988643'
  says: the token's supply at this block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bfc2bcc8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token with an EIP-2612 permit and a direct approve: permit builds the standard digest, recovers
    with the precompile forwarding all gas, zeroes the output word and requires the recovered signer to equal the
    owner before writing the allowance; approve writes the caller''s own allowance. PQ-19, INFORMATIONAL: a holder
    whose account takes real code loses permit, approve keeps working, so nothing is locked. The refuter agreed
    with no objection and ran the permit calldata in a local EVM with the precompile stubbed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime code at 0xbfc2bcc8 has the EIP-2612 permit and a direct approve; the only external call is the STATICCALL to 0x01 with GAS, its result is required to be nonzero and equal to the owner argument before the allowance write, a third-party permit succeeds and the wrong owner reverts INVALID_SIGNER, approve returns true with no signature, and neither ERC-1271 selector is present. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "0b332c9f42463690e461d68578353bc3dd78975e8c0e07bb6b97c588242d42f2"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xbfc2bcc84c898c6cc6d34224821a24737c1c3d38#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with INVALID_SIGNER; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
