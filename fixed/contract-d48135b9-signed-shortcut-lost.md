---
id: contract-d48135b9-signed-shortcut-lost
format: 2
title: USDT-ERC token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd48135b9473340683ae503556dbaee74cc12c460'
  code: bytecode
  code_url: https://etherscan.io/address/0xd48135b9473340683ae503556dbaee74cc12c460#code
  copies: 4
  family: 06b093c64724a8f6da4fd64a0bc29ec2
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Approve spenders with approve instead of permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd48135b9473340683ae503556dbaee74cc12c460'
  fn: name()(string)
  is: USDT-ERC
  says: the token's on-chain name is USDT-ERC
  for:
  - what
- id: permit
  selector: '0xd48135b9473340683ae503556dbaee74cc12c460'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0xd48135b9473340683ae503556dbaee74cc12c460'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xd48135b9473340683ae503556dbaee74cc12c460'
  has: 6020604051602081039080840390855afa
  says: the code STATICCALLs the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xd48135b9473340683ae503556dbaee74cc12c460'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error raised when the recovered address is not the owner
  for:
  - what
- id: no-1271
  bytecode: '0xd48135b9473340683ae503556dbaee74cc12c460'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xd48135b9473340683ae503556dbaee74cc12c460'
  has: 0b135d3f
  absent: true
  says: the code has no shifted form of the ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0xd48135b9473340683ae503556dbaee74cc12c460'
  fn: approve(address,uint256)
  says: holders can set an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: transfer
  selector: '0xd48135b9473340683ae503556dbaee74cc12c460'
  fn: transfer(address,uint256)
  says: the token is moved by its holders
  for:
  - whose
- id: balance
  call: '0xd48135b9473340683ae503556dbaee74cc12c460'
  fn: totalSupply()(uint256)
  is: '100000000000000'
  says: the token has a supply held by its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d48135b9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDT-ERC (unverified OpenZeppelin v5 permit token, no owner): permit recovers with ECDSA only (all
    gas forwarded), no ERC-1271 path; a holder whose account takes real code loses permit but can still approve
    directly. PQ-19, INFORMATIONAL, a candidate on bytecode evidence; no team named. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit, the EIP-2612 typehash, ecrecover with all gas and ERC2612InvalidSigner, no ERC-1271 bytes; a direct approve returned true at the block"
  claims: "5217bff1c1c690c9a6d6c6d6edd7f59a19a70197af1cad5a93157a984cb62460"
related: []
---

## What happens

This unverified token, named USDT-ERC, lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd48135b9473340683ae503556dbaee74cc12c460#code) has permit, recovers its signer with ECDSA and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The runtime code has the selectors of an OpenZeppelin v5 ERC20Permit token (permit 0xd505accf, nonces, DOMAIN_SEPARATOR, eip712Domain) and the EIP-2612 permit typehash. Its signature path checks s against the secp256k1 half order, then STATICCALLs address 1 with all remaining gas (PUSH0 PUSH1 0x01 ... DUP6 GAS STATICCALL), and the code holds the error selectors ERC2612ExpiredSignature (0x62791302) and ERC2612InvalidSigner (0x4b800e46), which OpenZeppelin's permit raises when the recovered address is not the owner. No ERC-1271 call is in the code, so a holder whose account has real code cannot permit; approve(address,uint256) needs no signature. No owner, mint, pause or upgrade function is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the code.
- Ruled out: a signature another party holds and relies on later: a permit is used once in the transaction that submits it, and the holder can revoke the allowance with approve.
- Ruled out: an owner or upgrade path: no owner(), transferOwnership, mint, pause, upgradeTo or upgradeToAndCall selector is in the code.
- Ruled out: the three other addresses running this code are not part of this card; each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
