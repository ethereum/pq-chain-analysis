---
id: revvracingcatalyst-e33a010e-signed-shortcut-lost
format: 2
title: REVV Racing Catalyst permit stops for holders whose accounts take real code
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
  address: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  name: REVVRacingCatalyst
  label: REVV Racing Catalyst (CATA)
  code: verified
  code_url: https://etherscan.io/address/0xe33a010e8ed8093ae496bb26449533d6b18e3283#code
  copies: 3
  family: cf07fc1d8a3e20fe38f84b1e412553a5
  upgradeable: 'no'
  admin: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: If the token is minted, tell holders to approve spenders by a direct call, not permit, once their account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20PermitStorage.sol
  line: 47
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20PermitStorage.sol
  line: 48
  has: 'require(signer == owner, "ERC20: invalid permit");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20PermitStorage.sol
  line: 50
  has: ERC20Storage.layout().approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - whose
- id: allowance
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20Storage.sol
  line: 69
  has: s.allowances[owner][spender] = value;
  says: the allowance is over the holder's own tokens
  for:
  - whose
- id: approve
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20Base.sol
  lines:
  - 16
  - 19
  has: ERC20Storage.layout().approve(_msgSender(), spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ForwarderRegistryContextBase.sol
  lines:
  - 28
  - 32
  has: return msg.sender;
  says: a caller that is not an approved forwarder is itself the sender
  for:
  - evidence-2
- id: permit-fn
  selector: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-proxy
  storage: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: name
  call: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: name()(string)
  is: REVV Racing Catalyst
  says: the token's name is REVV Racing Catalyst
  for:
  - what
- id: supply
  call: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - action
  - what
- id: mint
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: ERC20MintableBase.sol
  lines:
  - 21
  - 24
  has: AccessControlStorage.layout().enforceHasRole(MINTER_ROLE, _msgSender());
  says: mint needs the minter role
  for:
  - action
  - what
- id: grant
  source: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  file: AccessControlBase.sol
  lines:
  - 32
  - 35
  has: ContractOwnershipStorage.layout().enforceIsContractOwner(operator);
  says: grantRole is the contract owner's alone
  for:
  - what
- id: owner
  call: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  fn: owner()(address)
  is: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  is: 1231
  says: the owner has a nonce of 1231
  for:
  - what
- id: registry-code
  code: '0x3f547f87251710f70109ae0409d461b270709693'
  is: contract
  says: the forwarder registry approve asks for callers with code has code at the block
  for:
  - notes
- id: registry-const
  bytecode: '0xe33a010e8ed8093ae496bb26449533d6b18e3283'
  has: 3f547f87251710f70109ae0409d461b270709693
  says: the forwarder registry address is fixed in the token's code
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
- who: r-0xe33a010e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Revv Racing Catalyst token (CATA): its permit recovers the signature with plain ecrecover
    and requires the result to equal the owner named in the call, with no ERC-1271 or legacy selector and no second
    signature path, so a holder whose account takes real code loses permit while direct approve keeps working; an
    EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration
    notice. Dormant, not closed: totalSupply reads 0 at the block, so nobody is affected today, and the owner, a
    live EOA (nonce 1231), can grant the minter role and mint, so the path can come back. The address is the token
    itself, no proxy or upgrade. Author and refuter agree; the row''s 90-day activity figure stays a reviewer note
    the card does not claim, since it could not be re-checked without logs; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover (line 47) requires signer==owner with no ERC-1271 path anywhere, approve still grants the allowance by direct call, and every check matches the source and brief."
  claims: "0e7afd93dbfb5d3f87864e5c6b4cfdd7eb06429a4630679f101ce9be88bb2012"
related: []
---

## What happens

The token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Nothing is minted, so nobody is affected today; the owner can grant the minter role and mint.

## Evidence

- [permit](https://etherscan.io/address/0xe33a010e8ed8093ae496bb26449533d6b18e3283#code) recovers the signer with ecrecover and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xe33a010e8ed8093ae496bb26449533d6b18e3283#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitBase line 16) calls ERC20PermitStorage.permit (lines 41-51): it requires owner != 0 and block.timestamp <= deadline, builds the EIP-712 hash with the owner's nonce, recovers with Solidity's built-in ecrecover (line 47, all gas forwarded, no fixed gas amount) and requires the result to equal owner (line 48), then sets the owner's allowance (line 50), stored at ERC20Storage line 69. The checker is Animoca's library, not OpenZeppelin or Solady: plain ECDSA, no ERC-1271 call, no code check; the only ecrecover in the token's source is this one. approve (ERC20Base lines 16-19) sets the allowance of _msgSender(), which is msg.sender for a direct call (ForwarderRegistryContextBase lines 21-32); for a caller with code it first asks the forwarder registry 0x3f54...9693 (an immutable in the code, which has code at the block) whether the caller is an approved forwarder, and returns msg.sender otherwise. mint (ERC20MintableBase lines 21-24) needs the minter role; grantRole (AccessControlBase lines 32-35) is owner-only, and owner() is 0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8, an account with no code and a nonce of 1231. The token is not a proxy and has no upgrade function, so the permit code is fixed; the owner can mint by granting the minter role first.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit (lines 41-51) has no such branch.
- Ruled out: a fixed gas amount: permit uses Solidity's built-in ecrecover (line 47), which forwards all gas.
- Ruled out: breaking with nobody migrating: the token holds no supply and the dossier lists no replay for it, so nothing here fails under the change without a holder moving its account to code.
- Ruled out: closed for good: supply is zero, but the owner is a live account that can grant the minter role, so the token is dormant, not closed.
- Ruled out: another signed function: the only ecrecover in the token's source is permit's (line 47); no ERC-1271 selector is in the deployed code.
- Ruled out: other copies: the study counts 2 more addresses running this code; this card covers this address only, which the study's data shows with no calls in the 90 days to the block.
- Ruled out: a wrong address: the card's source is the verified source of this address, and the permit selector is in its deployed code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
