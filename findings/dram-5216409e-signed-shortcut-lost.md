---
id: dram-5216409e-signed-shortcut-lost
format: 2
title: DRAM holders whose accounts take real code lose permit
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
  address: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  name: Dram
  code: verified
  code_url: https://etherscan.io/address/0x17b00548003683c423eecce4371b4ba56eed962b#code
  proxy_of: '0x17b00548003683c423eecce4371b4ba56eed962b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f598f96be88f0b93c11c5cdca44a1c30630745d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000017b00548003683c423eecce4371b4ba56eed962b'
  says: the EIP-1967 implementation slot names Dram 0x17b00548
  for:
  - evidence-3
- id: permit-fn
  selector: '0x17b00548003683c423eecce4371b4ba56eed962b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x17b00548003683c423eecce4371b4ba56eed962b'
  fn: approve(address,uint256)
  says: the running code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check
  for:
  - what
- id: ecrecover
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-refused
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 140
  has: if (signer == address(0)) {
  says: an empty recovery is rejected as an invalid signature
  for:
  - what
- id: approve-body
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 317
  has: _allowances[owner][spender] = amount;
  says: the allowance is written from the owner and spender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x17b00548003683c423eecce4371b4ba56eed962b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x17b00548003683c423eecce4371b4ba56eed962b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - 1
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit is callable here and reaches the signature check
  for:
  - notes
- id: approve-live
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  is: true
  says: a direct approve call from an account succeeds
  for:
  - evidence-2
- id: name
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: name()(string)
  is: DRAM
  says: the token at this address is named DRAM
  for:
  - evidence-3
- id: symbol
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: symbol()(string)
  is: DRAM
  says: the token's symbol is DRAM
  for:
  - evidence-3
- id: supply
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: totalSupply()(uint256)
  is: '2000001000000000000000000'
  says: the token has 2,000,001 DRAM outstanding at this address
  for:
  - evidence-3
- id: paused
  call: '0x5216409e5266cf520868545d6674d1f0046fdd9e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: impl-locked
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: contracts/Dram.sol
  lines:
  - 31
  - 33
  has: _disableInitializers();
  says: the implementation disables its own initializers
  for:
  - notes
- id: transfer-hook
  source: '0x17b00548003683c423eecce4371b4ba56eed962b'
  file: contracts/Dram.sol
  lines:
  - 173
  - 179
  has: whenNotPaused whenNotFreezed(from) whenNotFreezed(to)
  says: pause and freeze gate token transfers only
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
- who: r-5216409e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: initialized EIP-1967 proxy runs Dram implementation
    0x17b00548 (upgradeable via admin 0x4f598f96); permit recovers ECDSA and compares to owner with no ERC-1271
    path; direct approve sets the same allowance; holder whose account takes real code loses permit; EIP-7702 delegation
    still works; proxy holds 2,000,001 DRAM. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: the DRAM proxy is initialized and live with 2,000,001 DRAM, its Dram implementation's permit recovers ECDSA against owner with no ERC-1271 path, direct approve works, and the header proxy/admin facts hold; PQ-19 INFORMATIONAL notice is right."
  claims: "848d94da34cdcf33002592da6bda4bc89452e04f2ab30b9e6c68dbc81c4ef208"
related: []
---

## What happens

The DRAM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x17b00548003683c423eecce4371b4ba56eed962b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x17b00548003683c423eecce4371b4ba56eed962b#code) sets the caller's own allowance without a signature.
- [The proxy](https://etherscan.io/address/0x5216409e5266cf520868545d6674d1f0046fdd9e#code) runs the Dram implementation and is initialized as DRAM with 2,000,001 DRAM outstanding.

## Reviewer notes

### Mechanism

The proxy 0x5216409e... (EIP-1967) delegates to Dram 0x17b00548.... Dram inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, calls ECDSAUpgradeable.recover on line 71 (ecrecover at ECDSAUpgradeable.sol line 139), requires the recovered signer to equal owner on line 72 and sets the allowance with _approve(owner, spender, value) on line 74. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance through _approve (line 317) with no signature. Neither ERC-1271 selector is in the implementation code, so under EIP-8151 a holder whose account has real code cannot use permit; an EIP-7702 delegation still recovers. The recovery is a Solidity ecrecover call with all remaining gas, and no other function of Dram or its bases uses a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit only calls ECDSAUpgradeable.recover, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: another signed function: the Dram sources and their OpenZeppelin bases call ecrecover only in ERC20PermitUpgradeable.permit; the role, pause, freeze, mint and burn functions take no signature.
- Ruled out: a fixed gas amount: ECDSAUpgradeable calls ecrecover from Solidity with all remaining gas, so no recovery fails here with nobody migrating.
- Ruled out: a signature re-checked after others relied on it: permit checks the signature in the same call that sets the allowance, so this stays a migration notice.
- Ruled out: an unused proxy: name() and symbol() are DRAM and totalSupply() is 2,000,001 DRAM at the block, so the proxy is initialized and the token has a live supply.
- Ruled out: the implementation alone: its constructor disables its own initializers (Dram.sol lines 31-33), so it cannot be initialized or used alone; this proxy is the address in use.
- Ruled out: pause or freeze closing the direct call: paused() is false at the block, and pause and freeze only gate token transfers in _beforeTokenTransfer (Dram.sol lines 173-179), not approve or permit.
- Ruled out: a second copy: the dossier lists this address alone, and the study's tables carry no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
