---
id: gousd-f1f6b8cc-signed-shortcut-lost
format: 2
title: GoUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  name: GoUSD
  project: bitgo
  code: verified
  code_url: https://etherscan.io/address/0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed#code
  proxy_of: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7aa24c76e53a78a3bf655982a8289a172d59d59f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  says: the proxy runs the GoUSD implementation at the block
  for:
  - evidence-2
- id: init
  storage: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's own state is initialized
  for:
  - notes
- id: permit-fn
  selector: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: recover
  source: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
- id: approve-body
  source: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - justification
- id: approve-call
  call: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve from any address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-foreign
  call: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c52b3774c49bda26d458c0eed1e3fdb146c8c331c24bd508f6ce1effa20aec38158309bc5daaaa9ae7e6ac4087d3ae7972796ebfa6f5af696a1e1b105bab1dfa9'
  reverts_with: '0x4b800e46000000000000000000000000830bca564dbc514df748fec33e12af3da63fff1a0000000000000000000000001111111111111111111111111111111111111111'
  says: a permit signed by another key reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  fn: totalSupply()(uint256)
  is: '0'
  says: no GoUSD exists at the block
  for:
  - what
- id: symbol
  call: '0xf1f6b8cc3a0d544a40f1d29909396378370e6938'
  fn: symbol()(string)
  is: GoUSD
  says: the token's symbol is GoUSD
  for:
  - what
- id: team
  source: '0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed'
  file: contracts/GoUSD.sol
  line: 19
  has: security@bitgo.com
  says: the verified source names BitGo as the security contact of GoUSD
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f1f6b8ccb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GoUSD proxy (implementation 0x38fe9202, project bitgo), supply 0: permit is ECDSA only, approve stays
    open: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only (ERC20PermitUpgradeable.sol:66-68, no 1271 selector), a foreign permit reverts and a direct approve returns true at the block; supply 0 states the path is dormant"
  claims: "2ee0571d846454420c1f2a8b387d1402b056af84e88069225d09a4e9b5954323"
related: []
---

## What happens

The GoUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Its supply is zero at the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x38fe9202b2aac7c6e7ebcf63eb092b60b622cfed#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [The proxy](https://etherscan.io/address/0xf1f6b8cc3a0d544a40f1d29909396378370e6938#code) at the block: a permit signed by another key reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names GoUSD (0x38fe9202) at the block; it is initialized. permit (ERC20PermitUpgradeable, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 142) and reverts with ERC2612InvalidSigner unless it equals the holder, then sets the allowance. approve (ERC20Upgradeable, lines 155-159) sets the caller's own allowance with no signature, and pause does not block it (paused() is false anyway). Neither isValidSignature selector is in the implementation code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Supply is 0 at the block, so no holder exists yet; the default admin 0x7aa24c76 with a 2-day delay and the supply controller role can mint later, and the upgrader role can replace the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the implementation's code, and permit has no such branch (lines 49-72).
- Ruled out: another signed function: GoUSD.sol and Blacklistable.sol call no recovery; only permit in ERC20PermitUpgradeable recovers a signature.
- Ruled out: an unused implementation: this address is the initialized proxy (initializer slot reads 1); the copies table lists it as the only runner of 0x38fe9202 at the block.
- Ruled out: a rated issue under EIP-8151 alone: ECDSA.recover forwards all gas to ecrecover, and no holder migrates by the change itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
