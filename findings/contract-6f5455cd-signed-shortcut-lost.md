---
id: contract-6f5455cd-signed-shortcut-lost
format: 2
title: PSL token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only gasless approvals stop for a holder who moves to real code; approve from the account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f5455cd439f706976e23bf05f8246c117046ea9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve from the account still
  works.
evidence_level: bytecode
checks:
- id: name
  call: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  fn: name()(string)
  is: PaperStocksLeverage
  says: the token's name on chain is PaperStocksLeverage
  for:
  - what
- id: permit-sel
  selector: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0c647061c86932338ffff5f65d3193b1348b880a3f01ea834b5ddbb322a464c01a4ba73ad0373d43f872f62d09de8e02a8471a8f9a9a7b68f1ec5dc3f42f1074'
  is: 0x
  says: a permit the owner's own key signed with ECDSA succeeds at the block, so the signed path is open
  for:
  - evidence-1
  - what
  - whose
- id: permit-wrong-owner
  call: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0c647061c86932338ffff5f65d3193b1348b880a3f01ea834b5ddbb322a464c01a4ba73ad0373d43f872f62d09de8e02a8471a8f9a9a7b68f1ec5dc3f42f1074'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve-direct
  call: '0x6f5455cd439f706976e23bf05f8246c117046ea9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder sets the same allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f5455cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PSL token (unverified code, bytecode evidence): permit is ECDSA-only and live; approve needs
    no signature. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PSL token (unverified): permit ECDSA-only via one ecrecover with all gas, no 1271; live; approve works without signature. Bytecode and call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "cdd2b58ac3520c060ed3712e54a5a47743b45a1603cd309186dfd48e3d876f3e"
related: []
---

## What happens

The PaperStocksLeverage (PSL) token sets an allowance from a holder's ECDSA permit signature, or from approve sent by the holder. Permit is open at this block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- In the [contract](https://etherscan.io/address/0x6f5455cd439f706976e23bf05f8246c117046ea9#code), permit with a valid signature succeeds, and reverts when the recovered address is not the owner named.
- The [code](https://etherscan.io/address/0x6f5455cd439f706976e23bf05f8246c117046ea9#code) has no ERC-1271 call, and approve sent by the holder succeeds.

## Reviewer notes

### Mechanism

Unverified code (4,026 bytes), read from a decompilation and calls at the block. permit(owner, spender, value, deadline, v, r, s) reverts with ERC2612ExpiredSignature after the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) unless they match; then it sets the allowance. A permit signed by the key of 0x7e5f...5bdf for itself succeeds at the block; the same signature for another owner reverts with ERC2612InvalidSigner. approve(spender, amount) sets the caller's allowance with no signature. No pause or flag guards permit in the decompiled code. The only privileged function (selector 0xbaffc15c, callable by 0xdb289b4b...c19a) sets the underwriter and market addresses and the trading-open time; it does not touch permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so EIP-8151 breaks nothing here with nobody migrating; the dossier lists no replays.
- Ruled out: a closed path: a correctly signed permit succeeds in a call at block 26,438,999.
- Ruled out: an upgrade or proxy: the scaffold reads no proxy and upgradeable no; nobody but the holder can replace the holder's key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
