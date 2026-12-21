---
id: multiplestakev2-4bdd0d37-rotate-signer-before-migrating
format: 2
title: Staking stops if its oracle signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the oracle signer moves to real code, and the admins can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  name: MultipleStakeV2
  code: bytecode
  code_url: https://etherscan.io/address/0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8#code
  copies: 1
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle signer through the admins' signed role change before moving that account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a signer with code
  for:
  - evidence-1
- id: oracleslot
  bytecode: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  has: 59f33120d5cf0b43c9189916b0b2a9c5d3144a010273f7ec65ef38a66c81b2d2
  says: the code reads the member mapping of ORACLE_SIGNER_ROLE, keccak256(role, 1)
  for:
  - evidence-1
  - what
- id: oracle
  call: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a'
  - '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: true
  says: 0x752b33f8... holds the oracle signer role
  for:
  - justification
  - what
- id: oraclecode
  code: '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: empty
  says: the oracle signer has no code today, so its signatures still recover
  for:
  - justification
- id: refused
  call: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  data: '0xa011ec940000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f7d000000000000000000000000000000000000000000000000000000006afd0f91000000000000000000000000000000000000000000000000000000006afd0feb00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a claim signed by a key without the oracle signer role is refused with InvalidSignature() (0x8baa579f)
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  fn: approvalThreshold()(uint256)
  is: 3
  says: a signed admin action needs three admin signatures
  for:
  - action
  - evidence-2
  - what
- id: admins
  call: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  fn: adminCount()(uint256)
  is: 6
  says: the contract counts six admins
  for:
  - what
- id: rotatetx
  tx: '0xdb237f2a1bda7b04d11c3d30b699f4cbd267d7310ab8db442e6eafd6269ce212'
  to: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  ok: true
  says: a role was granted through the signed role change (selector 0x4f461a33) with three admin signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - MultipleStakeV2
  - '1'
  - 1
  - '0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it MultipleStakeV2
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bdd0d37, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultipleStakeV2 (unverified; panoramix decompilation): stakes and reward claims need an ECDSA
    signature from an oracle-role holder; 3 of 6 admins can replace the key through the signed role change. PQ-17,
    INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: oracle 0x752b33f8 holds ORACLE_SIGNER_ROLE with no code, an unsigned claim reverts 0x8baa579f, no 1271, and tx 0xdb237f2a granted a role via 0x4f461a33 with 3 sigs."
  claims: "79948bd3cc5b502507d4a4738d979ba339e878e50bc22f3c355f730d90c994dc"
related: []
---

## What happens

This staking contract takes stakes and pays reward claims when an account with its oracle signer role signs them with ECDSA. If that account moves to real code, stakes and claims stop until three of its six admins sign in a new key. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x4bdd0d37d1393ee36411c05aa4f2e7809e4865b8#code) recovers signers with ECDSA and refuses a claim signed by a key without the oracle signer role.
- [Three admin signatures](https://etherscan.io/tx/0xdb237f2a1bda7b04d11c3d30b699f4cbd267d7310ab8db442e6eafd6269ce212) granted a role through the contract's signed role change.

## Reviewer notes

### Mechanism

Unverified code; read from a decompilation. Stake (selector 0xa38f34d0, payable) and claim (0xa011ec94) build an EIP-712 digest (domain MultipleStakeV2, version 1), recover it with OpenZeppelin ECDSA (precompile called with all gas) and require hasRole(ORACLE_SIGNER_ROLE, signer); the role's member mapping slot keccak(role, 1) = 0x59f33120...81b2d2 is in the code. A claim signed by a key without the role reverts with InvalidSignature (0x8baa579f). Claim pays ETH to the user and referral parents read from the relationship contract. Role changes go through 0x4f461a33(uint8 action, bytes32, address, bytes[] sigs): at least approvalThreshold (3) signatures, sorted, each from an ADMIN_ROLE holder (slot 0x50efbde2...37694), and an adminNonce; action 1/2 add/remove an admin, 3/4 add/remove an oracle signer, 5/6 a manager role. The oracle signer at the block is 0x752b33f83dee829ab33fb8b7df7986639ab738e7, an account with no code and nonce 0; six EOAs hold ADMIN_ROLE. Stakes arrive through an EIP-1967 proxy router 0x951a59bd238583d8998e864c4f675e77d91236e1 that names the user. Activity: stake events in April 2026 from an admin and the deployer, none in the 90 days to the block; claimEnabled is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: the deployer 0x2df050b1... holding DEFAULT_ADMIN_ROLE: hasRole returns false at the block, so the standard grantRole is not the replacement path shown; whether anyone else holds DEFAULT_ADMIN_ROLE needs a full log read and does not change the card.
- Ruled out: a fault usable today: none seen; claim marks the stake as claimed and admin digests are recorded as executed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
