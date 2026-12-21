---
id: erc20fixedsupply-9cb7a4ef-signed-shortcut-lost
format: 2
title: OFC permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose only the signed permit; approve stays open and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  name: ERC20FixedSupply
  label: 'deployed by Animoca: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x9cb7a4ef0cae65b07362bc679a0b874041e3da53#code
  copies: 2
  family: 10a3e4a514da425a8752f6041cb06d77
  upgradeable: 'no'
  admin: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1395
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 47
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 48
  has: 'require(signer == owner, "ERC20: invalid permit");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 50
  has: ERC20Storage.layout().approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
  - whose
- id: allowance
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/token/ERC20/libraries/ERC20Storage.sol
  line: 77
  has: s.allowances[owner][spender] = value;
  says: the allowance is over the holder's own tokens
  for:
  - whose
- id: approve
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/token/ERC20/base/ERC20Base.sol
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
  source: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  file: contracts/metatx/base/ForwarderRegistryContextBase.sol
  lines:
  - 28
  - 32
  has: return msg.sender;
  says: a caller that is not an approved forwarder is itself the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: registry-code
  code: '0x3f547f87251710f70109ae0409d461b270709693'
  is: contract
  says: the forwarder registry that approve asks for callers with code has code at the block
  for:
  - action
- id: registry-const
  bytecode: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  has: 3f547f87251710f70109ae0409d461b270709693
  says: the forwarder registry address is fixed in the token's code
  for:
  - notes
- id: no-proxy
  storage: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: owner
  call: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  fn: owner()(address)
  is: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
  is: 1231
  says: the owner has a nonce of 1231
  for:
  - notes
- id: name
  call: '0x9cb7a4ef0cae65b07362bc679a0b874041e3da53'
  fn: name()(string)
  is: OFC
  says: the token's name is OFC
  for:
  - what
- id: replay-8151
  replay: '0x09c28593a63d7056a091acccb579d90d5e37c0a7a0f1c4160b71a04abb9cfcd7'
  run: eip8151
  ok: true
  says: a real transaction that recovers a holder here still succeeds under EIP-8151 alone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9cb7a4ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Animoca OFC token: permit ECDSA only (ERC20PermitStorage), approve stays; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Animoca OFC token: permit ECDSA only (ERC20PermitStorage), approve stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "0517071a7efe5c626007ab996cab9a16f987ba53584da572da079e2d9d8066cd"
related: []
---

## What happens

The OFC token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit, and approve still works; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9cb7a4ef0cae65b07362bc679a0b874041e3da53#code) recovers the signer with ecrecover and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x9cb7a4ef0cae65b07362bc679a0b874041e3da53#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitBase line 16) calls ERC20PermitStorage.permit (lines 41-51): it requires owner != 0 and block.timestamp <= deadline, builds the EIP-712 hash with the owner's nonce, recovers with Solidity's built-in ecrecover (line 47, all gas forwarded, no fixed amount) and requires the result to equal owner (line 48), then sets the owner's allowance (line 50). The checker is Animoca's own library, not OpenZeppelin or Solady: plain ECDSA, no ERC-1271 call, no code check. Guards: owner != 0, deadline and the per-owner nonce; none has a setter and there is no pause, so the path is live for every holder. approve (ERC20Base lines 16-19) sets the allowance of _msgSender(), which is msg.sender for a direct call (ForwarderRegistryContextBase lines 21-32); for a caller with code it first asks the forwarder registry 0x3f54...9693 (an immutable in the code, which has code at the block) whether that caller is an approved forwarder, and returns msg.sender otherwise. The contract is not a proxy and has no upgrade function. owner() is 0x80b1...7dc8, an account with no code and a nonce of 1231; its functions (transferOwnership, recoverETH, recoverERC20s, recoverERC721s) do not touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: permit uses Solidity's built-in ecrecover (line 47), which forwards all gas.
- Ruled out: breaking with nobody migrating: the study's replay of tx 0x09c28593...cfd7 under EIP-8151 alone succeeds.
- Ruled out: the replay with code placed at the signer is not cited: that transaction also goes through Permit2 and a Uniswap v4 swap for the same signer, so other steps check that signer too.
- Ruled out: an ERC-1271 path: permit (lines 41-51) has none.
- Ruled out: other copies: the study counts 2 addresses with this code; this card covers this address only, which has 1,395 transactions in the 90 days to the block in the study's data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
