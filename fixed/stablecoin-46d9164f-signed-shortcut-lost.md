---
id: stablecoin-46d9164f-signed-shortcut-lost
format: 2
title: RUBA holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46d9164f7aee81811513ed9a8f14d643d38af721'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x5b7717d110a6b331203f212335477713438968aa#code
  proxy_of: '0x5b7717d110a6b331203f212335477713438968aa'
  copies: 2
  family: 44007f7cd5dfb1fd1d03d30671938f41
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Before moving an account to real code, approve spenders with a direct approve call instead of permit.
evidence_level: source
checks:
- id: impl
  storage: '0x46d9164f7aee81811513ed9a8f14d643d38af721'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005b7717d110a6b331203f212335477713438968aa'
  says: the proxy runs the Stablecoin implementation at 0x5b77...68aa
  for:
  - notes
- id: name
  call: '0x46d9164f7aee81811513ed9a8f14d643d38af721'
  fn: name()(string)
  is: RUB Alliance
  says: the token's name is RUB Alliance
  for:
  - what
- id: supply
  call: '0x46d9164f7aee81811513ed9a8f14d643d38af721'
  fn: totalSupply()(uint256)
  is: '699000000000000000000000'
  says: 699,000 tokens are held by their holders at the block
  for:
  - whose
- id: unpaused
  call: '0x46d9164f7aee81811513ed9a8f14d643d38af721'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: inherits
  source: '0x5b7717d110a6b331203f212335477713438968aa'
  file: contracts/ruba/Stablecoin.sol
  line: 20
  has: ERC20PermitUpgradeable,
  says: the Stablecoin implementation inherits OpenZeppelin's permit
  for:
  - what
- id: permit-sel
  selector: '0x5b7717d110a6b331203f212335477713438968aa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - what
- id: recover
  source: '0x5b7717d110a6b331203f212335477713438968aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x5b7717d110a6b331203f212335477713438968aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder whose allowance is set
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: set
  source: '0x5b7717d110a6b331203f212335477713438968aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve
  source: '0x5b7717d110a6b331203f212335477713438968aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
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
- who: r-46d9164f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RUB Alliance (RUBA) proxy over OZ v5 ERC20PermitUpgradeable: permit accepts only the holder''s ECDSA
    signature, approve stays open; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ v5 ERC20PermitUpgradeable permit recovers with ECDSA and requires the holder; approve sets the caller's allowance with no signature; proxy runs Stablecoin 0x5b77"
  claims: "ecff2d7037390e4aabc9234d120542e3ea552615113070ee31a0b8a2662b729c"
related: []
---

## What happens

RUB Alliance (RUBA) is a token whose holders can approve a spender by calling approve or by signing a permit. Permit is checked with ECDSA only, so a holder whose account takes real code loses it; approve keeps working, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x5b7717d110a6b331203f212335477713438968aa#code) recovers the signer with ECDSA and requires it to be the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x5b7717d110a6b331203f212335477713438968aa#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the Stablecoin implementation, which inherits ERC20PermitUpgradeable (OpenZeppelin v5). permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 64, which calls ecrecover), reverts unless it equals owner (line 65), then calls _approve(owner, spender, value) (line 69). There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 143-145) calls the same _approve for msg.sender. _approve does not go through _update, so the pause and blocklist in Stablecoin._update do not gate either path. At the block the token is not paused and its supply is 699,000 RUBA.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable.sol lines 47-70).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a lost right: approve (ERC20Upgradeable.sol lines 143-145) sets the same allowance without a signature, so nothing is locked.
- Ruled out: an unused address: the proxy points at the implementation at the block, reports supply 699,000 RUBA, and the dossier counts 130 transactions to it in the 90 days to the block.
- Ruled out: pause: the token is not paused at the block, and _approve does not pass through the pause check in _update.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
