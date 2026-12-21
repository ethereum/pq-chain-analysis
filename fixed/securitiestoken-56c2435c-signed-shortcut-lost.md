---
id: securitiestoken-56c2435c-signed-shortcut-lost
format: 2
title: obb7 bond token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; increaseAllowance
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  name: SecuritiesToken
  code: bytecode
  code_url: https://etherscan.io/address/0x56c2435c1fd3192c640657bd86a029821dbbad79#code
  proxy_of: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  copies: 6
  family: 45e20271a9d96ebb89ea864a3784a31d
  upgradeable: 'yes'
  admin: '0x74575921da35834e4e9b610ee0df68fdc84eaa80'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct increaseAllowance call keeps
  working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: symbol()(string)
  is: obb7
  says: the token's symbol is obb7
  for:
  - what
- id: cname
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: contractName()(string)
  is: SecuritiesToken
  says: the contract names itself SecuritiesToken on chain
  for:
  - name
- id: permit-ok
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cfe382a3de1a35180f2dc99042a2653fae19994886721b065382075e2e30d62033b8a5a5f02cad4ee71282e59974a3df5ae52ee3be969f5a5da067f6071f00211'
  is: 0x
  says: a permit signed with ECDSA by a fresh key (private key 1, domain version 1) succeeds at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: ecdsa-msg
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code holds ERC20Permit's 'invalid signature' check of the recovered signer
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ia-ok
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: increaseAllowance(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder can raise an allowance by a direct call while OTC trading is off
  for:
  - action
  - justification
  - what
- id: approve-off
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: 'Token: approve failed'
  says: a direct approve reverts while OTC trading is off
  for:
  - evidence-2
- id: otc
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: otcEnabled()(bool)
  is: false
  says: OTC trading is off at the block
  for:
  - evidence-2
  - what
- id: otc-slot
  storage: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  slot: '0x265'
  is: 0
  says: the OTC flag's slot is zero
  for:
  - evidence-2
  - what
- id: tf-gate
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 5b5f610bcd5f5160206156e75f395f51905f526107f9612d32565b15610be557610bdd848484612d3b565b506001610c4b565b6102655460ff1615610c0357
  says: transferFrom moves tokens directly for a holder of the role at 0x56e7 (TRANSFER_ROLE), else requires the
    OTC flag
  for:
  - what
- id: tf-off
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - 0
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Token: transferFrom failed'
  says: transferFrom by a caller without the transfer role reverts while OTC trading is off
  for:
  - evidence-2
  - what
- id: transfer-role
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x8502233096d909befbda0999bb8ea2f3a6be3c138b9fbf003752a4c8bce86f6c'
  is: 2
  says: TRANSFER_ROLE has two members
  for:
  - what
- id: admin-role
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: 3
  says: ADMIN_ROLE has three members
  for:
  - evidence-3
  - what
- id: otc-dispatch
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 806330b0516414610520
  says: selector 0x30b05164 is dispatched in the code
  for:
  - what
- id: otc-setter
  bytecode: '0xc96bbd932f47d5635ac015d927a4669cd69d04b9'
  has: 5b5f5160206157d95f395f51905f52610c8d81612a4e565b610265805460ff1916831515908117909155
  says: the function behind 0x30b05164 checks the role at 0x57d9 (ADMIN_ROLE) and writes the OTC flag in slot 0x265
  for:
  - evidence-3
  - what
- id: otc-set-admin
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  data: '0x30b051640000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd3D18F511056E1EC61705AD94aBe249B41d6C5F0'
  is: 0x
  says: an admin-role account can turn OTC trading on at the block
  for:
  - evidence-3
  - what
- id: otc-set-rand
  call: '0x56c2435c1fd3192c640657bd86a029821dbbad79'
  data: '0x30b051640000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: an account without the admin role cannot turn OTC trading on
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56c2435c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: obb7 bond SecuritiesToken (unverified implementation): permit ECDSA-only; allowances dormant
    while OTC is off, admins can enable it; increaseAllowance is the direct fallback. PQ-19 INFORMATIONAL candidate.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: obb7 bond SecuritiesToken (unverified impl): permit ECDSA-only and succeeds; allowances dormant while OTC is off (admins can enable); increaseAllowance works. Calls back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "4f7ffe4095cdd1ae9e42004eba77b8eec39d8e3b18126afd4562177762962498"
related: []
---

## What happens

The obb7 token takes a holder's ECDSA-signed permit or a direct increaseAllowance call. Allowances are dormant: OTC trading is off, so only transfer-role accounts can use transferFrom; admins can turn it on. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0xc96bbd932f47d5635ac015d927a4669cd69d04b9#code) checks permit with ECDSA and has no ERC-1271 path; a fresh key's signed permit succeeds at this block.
- [otcEnabled](https://etherscan.io/address/0x56c2435c1fd3192c640657bd86a029821dbbad79#readProxyContract) is false; approve, and transferFrom by an account without the transfer role, revert.
- Three accounts hold the [admin role](https://etherscan.io/address/0x56c2435c1fd3192c640657bd86a029821dbbad79#readProxyContract) that can switch OTC trading on.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy; its implementation 0xc96bbd93 is unverified and was read from bytecode. permit (0xd505accf) is OpenZeppelin ERC20Permit: it builds the EIP-2612 Permit digest, recovers the signer through the ECDSA library (precompile called with all gas) and requires it to equal owner, then approves. It does not read the OTC flag. approve (0x095ea7b3) reverts 'Token: approve failed' unless the flag at slot 0x265 (otcEnabled) is set. transferFrom lets a TRANSFER_ROLE holder move tokens without allowance; any other caller needs the flag, else 'Token: transferFrom failed'. increaseAllowance is not gated. Selector 0x30b05164 checks ADMIN_ROLE and writes the flag. At the block the flag is false, ADMIN_ROLE has three members (one EOA, two contracts) and TRANSFER_ROLE two. An eth_call at the block of a permit signed by a fresh key returns successfully, and the same key's direct approve reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all remaining gas (GAS before STATICCALL at 0x44ad).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a relayer path: isTrustedForwarder answers true only for the zero address, so no forwarder can send for a holder.
- Ruled out: a second signed path: the only typed-data hash in the code beside the domain is Permit, and the code has one recovery.
- Ruled out: the five other addresses running this code were not read; this card is about this address only.

### Questions

- Who holds the 12 obb7 tokens in supply? Listing holders needs Transfer logs, which this review cannot read, so whose money a lost permit touches is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
