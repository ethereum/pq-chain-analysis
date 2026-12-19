---
id: mytoken-07b71e8c-signed-shortcut-lost
format: 2
title: MyToken (Community Aid Coin) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x07b71e8c22bfab36a58695aecc05df184991bcbb#code
  copies: 2
  family: 048df20268ca744c63d90d457094e44a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  is: contract
  bytes: 7649
  says: this address runs its own 7,649-byte token code
  for:
  - notes
- id: name
  call: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: name()(string)
  is: Community Aid Coin
  says: the token's on-chain name is Community Aid Coin
  for:
  - what
- id: symbol
  call: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: symbol()(string)
  is: NPAID
  says: the token's on-chain symbol is NPAID
  for:
  - what
- id: supply
  call: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: impl-slot
  storage: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: permit-fn
  selector: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20Permit.sol
  lines:
  - 42
  - 65
  has: function permit(
  says: permit is the EIP-2612 signed approval entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-fn
  selector: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-write
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ERC20.sol
  line: 280
  has: _allowances[owner][spender] = value;
  says: approve writes the allowance for the caller and spender
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - what
- id: empty-recovery
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ECDSA.sol
  lines:
  - 190
  - 193
  has: if (signer == address(0)) {
  says: an empty recovery answer is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  file: ECDSA.sol
  line: 277
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes the call revert
  for:
  - what
- id: no-1271
  bytecode: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07b71e8c22bfab36a58695aecc05df184991bcbb'
  has: 20c13b0b
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - evidence-3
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
- who: r-07b71e8c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Community Aid Coin (MyToken) permit uses ECDSA.recover against holder
    with no ERC-1271 path, direct approve stays open; total supply is 0 at the block, no owner/pause'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover against holder with no ERC-1271 path, approve is direct; token is direct deployment with zero supply at the block."
  claims: "6d178725364f6314ed88a470630e936108422c360f890c048b36be7b0871229d"
related: []
---

## What happens

Community Aid Coin (NPAID) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. The token has no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x07b71e8c22bfab36a58695aecc05df184991bcbb#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x07b71e8c22bfab36a58695aecc05df184991bcbb#code) sets the caller's own allowance without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing from ecrecover for an account with real code; a delegation still recovers.

## Reviewer notes

### Mechanism

MyToken (contracts/MyToken.sol lines 8-13) is an OpenZeppelin ERC20 + ERC20Permit token. permit (ERC20Permit.sol lines 42-65) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer through ECDSA.recover (line 59), requires it to equal the owner argument (line 60) and calls _approve (line 64). ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 190); an empty answer is an invalid signature (lines 191-193) and reverts (line 277). Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature, written at line 280. Nothing asks the holder's account: neither ERC-1271 selector is present in the bytecode. This is a direct token deployment (not a proxy), name Community Aid Coin, symbol NPAID, total supply 0 at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and permit (ERC20Permit.sol lines 42-65) calls no account.
- Ruled out: Another signed function: the only recovery in the verified source is ECDSA.recover in permit (ERC20Permit.sol line 59); approve, transfer and transferFrom take no signature.
- Ruled out: A fixed gas amount or a rated issue: the recovery is Solidity's ecrecover builtin inside OpenZeppelin ECDSA (ECDSA.sol line 190), not a call with a set gas amount, and permit checks the signature in the same call that sets the allowance.
- Ruled out: An unused implementation: this address is a direct token deployment, not a proxy or an implementation behind proxies; its constructor state is set (name Community Aid Coin, symbol NPAID), its EIP-1967 implementation and admin slots are empty, and approve executes at the block.
- Ruled out: A closed path: permit reads no supply or pause state, and the contract has no owner or pause function, so the zero supply at the block does not close permit.
- Ruled out: A funds-locking impact: the same act stays open by a direct approve call from the holder, and an EIP-7702 delegation keeps the signed path working.
- Ruled out: Copies: the header lists 2 addresses running this code; this card states this address's own state and use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
