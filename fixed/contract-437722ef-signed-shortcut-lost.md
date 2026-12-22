---
id: contract-437722ef-signed-shortcut-lost
format: 2
title: Test token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  code: bytecode
  code_url: https://etherscan.io/address/0x437722efd455ce470cd7dd2c213ea62f0ed3993f#code
  copies: 7
  family: 2fc99940c1c5678da87e9a0f8bc2c5bd
  upgradeable: 'no'
  admin: '0x8095df663127b92448727fe0876a5a3128a82ef0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: name
  call: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
- id: typehash
  bytecode: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the EIP-2612 Permit struct hash
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  from: '0x8095df663127b92448727fe0876a5a3128a82ef0'
  data: '0xd505accf0000000000000000000000008095df663127b92448727fe0876a5a3128a82ef0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000e353ad4d9d6ef8e381ac215cbd9f986b3f0a0e7e0000000000000000000000008095df663127b92448727fe0876a5a3128a82ef0'
  says: permit recovers a signer and reverts with ERC2612InvalidSigner(recovered, holder) when it is not the holder
    named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-all-gas
  bytecode: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas (GAS)
  for:
  - what
- id: approve
  call: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  from: '0x8095df663127b92448727fe0876a5a3128a82ef0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  is: true
  says: a holder calling approve itself sets an allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x437722efd455ce470cd7dd2c213ea62f0ed3993f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-437722ef, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Test/TEST token: permit accepts only an ECDSA signature from the named holder (ERC2612InvalidSigner
    otherwise), no ERC-1271 selector; approve works directly, even from an address with code. In use: almost all
    supply sits in the Uniswap v4 PoolManager. A migration notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose open. Six copies not read.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b2dd55c191b2189c47f14f217656974bc231068f6b65bcdd6beb43e034472164"
related: []
---

## What happens

This TEST token lets a holder set an allowance by signed permit or by approve. Permit needs an ECDSA signature that recovers the holder and never asks the holder's account via ERC-1271. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both.

## Evidence

- [permit](https://etherscan.io/address/0x437722efd455ce470cd7dd2c213ea62f0ed3993f#code) reverts with an invalid-signer error when the recovered address is not the holder named in the call.
- [approve](https://etherscan.io/address/0x437722efd455ce470cd7dd2c213ea62f0ed3993f#code) called by a holder sets its allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and from calls at the block. permit (selector 0xd505accf) checks the deadline (error 0x62791302), builds the EIP-2612 Permit struct hash (typehash 0x6e71edae...) over the holder's nonce, hashes it with the EIP-712 domain (name Test, version 1, this address), recovers the signer with the ecrecover precompile, forwarding all remaining gas, and compares it with the owner argument; a mismatch reverts with ERC2612InvalidSigner(signer, owner) (0x4b800e46). A call with a well-formed but foreign signature returns exactly that error naming the holder. On a match it sets the allowance as approve does. approve, called by the holder itself, returns true with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount: the only STATICCALL to the precompile forwards GAS, so the new price breaks nothing by itself.
- Ruled out: a fault for the token as a whole: only holders who move their own accounts to real code lose permit, and the owner is a live account (nonce 51) that does not take part in permit.
- Ruled out: other copies: the dossier lists six more addresses with this code; this card covers this address alone.

### Questions

- Who holds the 1,000,000,000 TEST supply? The owner holds 3,556 wei of it and no Uniswap V2 WETH pair exists; the holders need the token's Transfer logs, so whose money the allowances concern is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
