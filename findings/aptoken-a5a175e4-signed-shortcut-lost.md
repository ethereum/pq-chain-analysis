---
id: aptoken-a5a175e4-signed-shortcut-lost
format: 2
title: Attribute Point holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  name: APToken
  code: bytecode
  code_url: https://etherscan.io/address/0xa5a175e44828fe9d7eb1e4346ab4b75354c74268#code
  proxy_of: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: name()(string)
  is: Attribute Point
  says: the token's name on chain is Attribute Point
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry
  for:
  - action
  - evidence-1
  - what
- id: approve-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: approve(address,uint256)
  says: the implementation has a direct approve entry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: transfer(address,uint256)
  says: the implementation has the ERC-20 transfer entry
  for:
  - what
- id: balanceof-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: balanceOf(address)
  says: the implementation has the ERC-20 balanceOf entry
  for:
  - what
- id: impl-slot
  storage: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000026dff85900f72c6de3cdca738b4538104e2b4f60'
  says: the EIP-1967 implementation slot names 0x26dff85900f72c6de3cdca738b4538104e2b4f60
  for:
  - evidence-1
- id: initialized
  storage: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  slot: '0x0'
  is: 1
  says: the proxy's token storage is initialized (slot 0 is 1)
  for:
  - notes
- id: admin
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: admin()(address)
  from: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
  is: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
  says: the proxy admin is the account 0x3df461f2936eede49ead072ea40dccb5d4ee7b73
  for:
  - notes
- id: upgrade
  source: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  file: TransparentUpgradeableProxy.sol
  line: 95
  has: function upgradeTo(address newImplementation) external ifAdmin
  says: the proxy admin can upgrade the implementation with upgradeTo
  for:
  - notes
- id: aptoken
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 4150546f6b656e3a206e6f7420612076616c696420757365722e
  says: the implementation's own revert string names the token APToken
  for:
  - name
- id: typehash
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the secp256k1 half-order bound used by ECDSA recovery
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 60019060a0016020604051602081039080840390855afa
  says: the permit recovery calls the ecrecover precompile at 0x01 and forwards all remaining gas (GAS before STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code holds the ERC20Permit invalid-signature revert string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: owner-delegated
  code: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the holder used in the permit call has an EIP-7702 delegation at the block
  for:
  - what
- id: permit-ok
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0xa82cd118a893d069dc88b62f869202cd00b6a6701b3dc1eb30249a9e1d629166'
  - '0x78480e7967bdca127c3881f786bc5534f6a7941f9da4a4b625396ea443f22d4f'
  is: 0x
  says: a valid permit signature for its holder passes at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0xa82cd118a893d069dc88b62f869202cd00b6a6701b3dc1eb30249a9e1d629166'
  - '0x78480e7967bdca127c3881f786bc5534f6a7941f9da4a4b625396ea443f22d4f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature under another holder is refused with ERC20Permit: invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: a holder approves a spender by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: allowance(address,address)
  says: the implementation has the ERC-20 allowance entry
  for:
  - what
- id: transferfrom-fn
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: transferFrom(address,address,uint256)
  says: the implementation has the ERC-20 transferFrom entry
  for:
  - what
- id: approval-event
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the code holds the ERC-20 Approval event topic
  for:
  - evidence-2
- id: impl-code
  code: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  is: contract
  bytes: 8270
  says: the implementation at 0x26dff85900f72c6de3cdca738b4538104e2b4f60 holds 8,270 bytes of runtime code
  for:
  - evidence-1
- id: admin-slot
  storage: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000003df461f2936eede49ead072ea40dccb5d4ee7b73'
  says: the EIP-1967 admin slot names 0x3df461f2936eede49ead072ea40dccb5d4ee7b73
  for:
  - notes
- id: admin-code
  code: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
  is: empty
  says: the proxy admin has no code, so it is an account that can call upgradeTo
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a5a175e4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Attribute Point (APToken) proxy at 0xa5a175e44828fe9d7eb1e4346ab4b75354c74268 (EIP-1967 implementation
    0x26dff85900f72c6de3cdca738b4538104e2b4f60, unverified bytecode) has an ECDSA-only EIP-2612 permit with no ERC-1271
    path, beside a direct approve call. A holder whose account takes real code loses only the signed path, so this
    is INFORMATIONAL PQ-19 (liveness), candidate with bytecode evidence. Total supply is zero at the block; the
    proxy admin 0x3df461f2936eede49ead072ea40dccb5d4ee7b73 is a live EOA that can upgrade the proxy. Refuter agreed
    with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires the holder, approve is the direct path, no ERC-1271 selector exists, and totalSupply is 0; the candidate PQ-19 notice from bytecode follows."
  claims: "2e9b20c05d9162c09c2deba3125208bf9cb4ca7d3e866e932646b5bf89e42f09"
related: []
---

## What happens

Attribute Point is an ERC-20 token with EIP-2612 permit. A holder approves a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; direct approve still works, and an EIP-7702 delegation keeps working. Its total supply is zero at the block.

## Evidence

- The [code behind this proxy](https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#code) has permit, an ECDSA recovery compared with the holder, and no ERC-1271 path.
- [approve](https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#code) is a direct call by the holder with no signature; a direct approve call succeeds at the block.
- The [token](https://etherscan.io/address/0xa5a175e44828fe9d7eb1e4346ab4b75354c74268#readContract) has zero total supply at the block.

## Reviewer notes

### Mechanism

Address 0xa5a175e44828fe9d7eb1e4346ab4b75354c74268 is a transparent proxy: the EIP-1967 implementation slot names 0x26dff85900f72c6de3cdca738b4538104e2b4f60 (8,270 bytes of unverified runtime code) and the admin slot names 0x3df461f2936eede49ead072ea40dccb5d4ee7b73, which can call upgradeTo. The implementation's 19 dispatcher entries are an ERC-20 (name Attribute Point, 18 decimals) with EIP-2612 permit. permit (0xd505accf) checks the deadline, reads and increments nonces[owner], builds the EIP-2612 digest with the Permit type hash, calls the ecrecover precompile at 0x01 with all remaining gas (GAS before STATICCALL), and reverts 'ERC20Permit: invalid signature' unless the recovered address equals the owner; on success it writes allowance[owner][spender]. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is present. The only reference to the ECDSA recovery routine is in permit; the other entries, including the two mint functions gated by the external DB_CONTRACT and USER_INFO, do not recover a signature. totalSupply() is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit compares only the recovered address with the owner.
- Ruled out: a fixed or capped gas amount on the recovery: the single ecrecover call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: another signed function left out of the card: the only reference to the ECDSA recovery routine is in permit; the other 18 dispatcher entries, including the two mint functions, BLACK_HOLE, DB_CONTRACT and __APToken_init, do not recover a signature.
- Ruled out: the signature being checked later, after another party relied on it: permit uses the recovered address in the same call to set the allowance, so this is a notice, not a check of a signature someone already acted on.
- Ruled out: a closed path: a valid permit signature passes at the block, and permit has no pause or owner check; the proxy admin can upgrade the implementation, but the permit entry is open now.
- Ruled out: an unused address: this is an initialized proxy (slot 0 is 1, name() returns Attribute Point) running the implementation, not an implementation used alone; its total supply is zero at the block, so no holder exists yet, and permit is live.
- Ruled out: a sender's gas limit under the change: the dossier holds no replay of a transaction of this token, so no transaction is shown to fail on its sender's limit.
- Ruled out: other copies: the dossier lists no copies; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
