---
id: contract-09324452-signed-shortcut-lost
format: 2
title: DAOBT token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  code: bytecode
  code_url: https://etherscan.io/address/0x093244527d9834b614e2d7316b021ea1149ed33c#code
  proxy_of: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  copies: 6
  family: 4026f7bc3ac09561c39677ec0ad94135
  upgradeable: 'yes'
  admin: '0x8a7e2f5522a2b88c304b6e55012e4de998b9e13e'
value:
  usd: 4327
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell DAOBT holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: name()(string)
  is: DAOBT
  says: the token names itself DAOBT
  for:
  - what
- id: permit-sel
  selector: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  has: 840390855afa1580156126ff57
  says: the ecrecover staticcall is made with all remaining gas (GAS STATICCALL)
  for:
  - what
- id: invalid-sig
  bytecode: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert reason ERC20Permit: invalid signature'
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4b77017885d0252185ebf8d4f0ecc7316adda13789a8070a0b1f80a74d8e2461390a0310590eb08bd26c49f57ef2386bf6b66d976e2968c3ea393adc1a12a1f1'
  is: ''
  says: a permit that a test key signed for its own address succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature does not recover the named owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer with code through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: supply
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: totalSupply()(uint256)
  is: 39194100000000000000000
  says: 39,194.1 DAOBT are outstanding
  for:
  - whose
- id: owner
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: owner()(address)
  is: '0xa3ce148c6260816cf90619f76b446c174ba47b3c'
  says: the token's owner is this address
  for:
  - whose
- id: owner-bal
  call: '0x093244527d9834b614e2d7316b021ea1149ed33c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3ce148c6260816cf90619f76b446c174ba47b3c'
  is: 0
  says: the owner holds none of them
  for:
  - whose
- id: withdrew-event
  bytecode: '0x42fd9674a203ff37465d03a74b861b5836fb9d4a'
  has: 154b1cd4912f736fc284317c956d06d2f9322625918a8e46438da0a5c9505917
  says: 'the code emits MemberWithdrewFunds(address,uint256): members withdraw the ETH'
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x093244527d9834b614e2d7316b021ea1149ed33c'
  is: 2397673180454772125
  says: the proxy holds about 2.40 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09324452, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The DAOBT token behind
    this proxy checks a signature only in permit, comparing the recovered address with the owner named in the call,
    with no ERC-1271 path; approve works by direct call. The 2.40 ETH is members'' (they withdraw it pro rata).
    The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) recovers via ecrecover and reverts 'ERC20Permit: invalid signature' unless owner, no ERC-1271; a test permit succeeds and direct approve returns true"
  claims: "91d09198a208963b6a75d36dec3398d2b9fd6e88e27896c24e2118a4707203dd"
related: []
---

## What happens

The DAOBT token lets a holder approve a spender with a signed permit, which recovers the signer and requires it to be the named owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x093244527d9834b614e2d7316b021ea1149ed33c#code) has permit, which reverts with "ERC20Permit: invalid signature" when the recovered address is not the owner, and no ERC-1271 check.

## Reviewer notes

### Mechanism

The proxy is verified (an OpenZeppelin ERC1967Proxy); its implementation 0x42fd9674a203ff37465d03a74b861b5836fb9d4a is not. The implementation is an ERC-20 named DAOBT with OpenZeppelin ERC20Permit: permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with nonces(owner), calls the ecrecover precompile with all remaining gas (GAS STATICCALL at pc 0x26ed, the only call to the precompile), and reverts "ERC20Permit: invalid signature" unless the recovered address equals owner. A permit signed by a test key for its own address succeeds at the block; one with a signature that does not recover the named owner reverts with that reason. approve called directly returns true. From a decompiler's reading (a lead): members deposit ETH for tokens and withdraw burns tokens for a pro-rata share of the ETH (event MemberWithdrewFunds); the owner can also send ETH out. The proxy holds about 2.40 ETH; 39,194.1 DAOBT are outstanding and the owner holds none.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a closed path: a valid permit succeeds at the block.
- Ruled out: other copies: the family has 6 addresses; this card is about this address only.
- Ruled out: a key the team holds: the recovered address is the holder named in the call, so the action goes to holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
