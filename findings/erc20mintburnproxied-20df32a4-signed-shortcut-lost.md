---
id: erc20mintburnproxied-20df32a4-signed-shortcut-lost
format: 2
title: 'Unstarted token: permit would stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds this token today; if it is started, holders who move to real code lose only permit and
  keep approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20df32a483f68e145a392906890d256315eadcd1'
  name: ERC20MintBurnProxied
  code: verified
  code_url: https://etherscan.io/address/0x20df32a483f68e145a392906890d256315eadcd1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If this token is ever started, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 47
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the built-in ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 48
  has: if (signer != owner) revert ERC20PermitInvalidSignature();
  says: permit reverts with ERC20PermitInvalidSignature unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/token/ERC20/base/ERC20Base.sol
  lines:
  - 16
  - 19
  has: ERC20Storage.layout().approve(_msgSender(), spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/metatx/base/ForwarderRegistryContextBase.sol
  lines:
  - 21
  - 23
  has: return msg.sender;
  says: a direct call from the transaction's sender acts for that sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/token/ERC20/preset/proxied/ERC20MintBurnProxied.sol
  lines:
  - 47
  - 48
  has: ContractOwnershipStorage.layout().proxyInit(_msgSender());
  says: init has no caller check and passes its caller to proxyInit as the owner
  for:
  - evidence-2
  - what
- id: owner-set
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/access/libraries/ContractOwnershipStorage.sol
  lines:
  - 29
  - 31
  has: s.contractOwner = initialOwner;
  says: proxyInit makes that caller the owner
  for:
  - what
- id: phase
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/proxy/libraries/ProxyInitialization.sol
  line: 16
  has: if (currentPhase >= phase) revert InitializationPhaseAlreadyReached(currentPhase, phase);
  says: init runs only while the stored phase is below 1
  for:
  - evidence-2
  - what
- id: phase-slot
  storage: '0x20df32a483f68e145a392906890d256315eadcd1'
  slot: '0x5b388d90dc1312ba799f321972f13311234fa1163bcabec7cf66101c4876eb83'
  is: 0
  says: 'the proxy-init phase slot (animoca.core.access.ContractOwnership.phase minus 1) is 0: init never ran'
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x20df32a483f68e145a392906890d256315eadcd1'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner
  for:
  - evidence-2
  - what
- id: supply
  call: '0x20df32a483f68e145a392906890d256315eadcd1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/access/base/AccessControlBase.sol
  lines:
  - 21
  - 24
  has: ContractOwnershipStorage.layout().enforceIsContractOwner(operator);
  says: the owner grants roles
  for:
  - what
- id: mint
  source: '0x20df32a483f68e145a392906890d256315eadcd1'
  file: contracts/token/ERC20/base/ERC20MintableBase.sol
  lines:
  - 21
  - 23
  has: AccessControlStorage.layout().enforceHasRole(MINTER_ROLE, _msgSender());
  says: a holder of the minter role mints
  for:
  - what
- id: deploy-before
  code: '0x20df32a483f68e145a392906890d256315eadcd1'
  at: 22120778
  is: empty
  says: no code at the address at block 22,120,778
  for:
  - what
- id: deploy-at
  code: '0x20df32a483f68e145a392906890d256315eadcd1'
  at: 22120779
  is: contract
  says: the code is there from block 22,120,779
  for:
  - what
- id: no-proxy
  storage: '0x20df32a483f68e145a392906890d256315eadcd1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x20df32a483f68e145a392906890d256315eadcd1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20MintBurnProxied (Animoca deployer, CREATE2 run at block 22,120,779): permit is plain ecrecover
    against the owner, and a zero recovery reverts ERC20PermitInvalidSignature; approve stays open; no ERC-1271.
    Dormant: never started (phase slot 0, owner zero, supply 0), and init is open, so it can be started at this
    address. No proxy found (the scan''s implementation_of is empty; none of the creator''s later CREATE2 deployments
    has an EIP-1967 slot naming it); the later build 0x2fd23909 is also unstarted, so it is not a retired build:
    lane ruling 1, a dormant card. LOW -> INFORMATIONAL PQ-19, liveness. The refuter was unsure only because a chain-wide
    proxy search was out of reach; every card part held. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned phase, owner and supply reads support the stated dormant state, and unrestricted init allows activation; no duplicate exists."
  claims: "452caf96ed00af377b38c2f2db3692ccaf6427bf97a204039baf7ff6c32f396d"
related: []
---

## What happens

This token was deployed at block 22,120,779 and never started: it has no owner and no supply, so nobody holds it. Anyone can still start it with init and mint; holders whose accounts take real code then lose permit and keep approve. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x20df32a483f68e145a392906890d256315eadcd1#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [init](https://etherscan.io/address/0x20df32a483f68e145a392906890d256315eadcd1#code) has no access check and has never run here: the owner is zero and the supply is 0.

## Reviewer notes

### Mechanism

permit (ERC20PermitBase) calls ERC20PermitStorage.permit (lines 41-51): it requires owner != 0 and block.timestamp <= deadline, builds the EIP-712 digest with the owner's nonce, recovers with the built-in ecrecover (line 47, all gas forwarded) and reverts with ERC20PermitInvalidSignature unless the result equals owner (line 48), then sets the allowance (line 50). Under EIP-8151 ecrecover returns zero for an owner with real code, so line 48 reverts with ERC20PermitInvalidSignature. There is no ERC-1271 branch. approve (ERC20Base lines 16-19) sets the allowance of _msgSender(), which is msg.sender for a direct call (ForwarderRegistryContextBase lines 21-23). State at the block: the proxy-init phase slot is 0, owner() is zero and totalSupply is 0, so init never ran since deployment at block 22,120,779 and no holder exists; the signed path is dormant. init (ERC20MintBurnProxied lines 47-57) has no caller check: proxyInit sets the phase to 1 once (ProxyInitialization line 16) and makes the caller owner (ContractOwnershipStorage lines 29-31). That owner can grantRole the minter role (AccessControlBase lines 21-24) and mint (ERC20MintableBase lines 21-23), which reopens the path. The code is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20PermitStorage lines 41-51).
- Ruled out: a rated issue: the recovery forwards all gas, and no other party holds a permit that the token checks later.
- Ruled out: a removal as an unused implementation: no proxy found running this code. The creator 0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8 sent nonces 1,152 to 1,230 after deploying it (nonce 1,231 at the block); all 68 CREATE2 deployments among them, and the 7 just before, have an empty EIP-1967 implementation slot, and its other transactions were token transfers, configuration calls and one plain deployment (slot empty). The open init can still start it at this address, so it is a dormant card.
- Ruled out: a closed path: init is still open, and its caller becomes owner and can mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
