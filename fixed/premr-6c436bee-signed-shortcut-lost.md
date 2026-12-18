---
id: premr-6c436bee-signed-shortcut-lost
format: 2
title: PREMR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  name: PREMR
  code: verified
  code_url: https://etherscan.io/address/0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd#code
  proxy_of: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 19
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  says: the EIP-1967 implementation slot points at the PREMR code
  for:
  - notes
- id: admin-slot
  storage: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 admin slot is empty: upgrades go through the implementation''s own UUPS check'
  for:
  - notes
- id: init-slot
  storage: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized
  for:
  - notes
- id: upgrade-auth
  source: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  file: contracts/PREMR.sol
  line: 125
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: an upgrade needs UPGRADER_ROLE
  for:
  - notes
- id: not-yet
  code: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  is: empty
  at: 24533970
  says: 'the proxy had no code one block before 24,533,971: that block deployed it'
  for:
  - notes
- id: init-roles
  logs: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24533971
  to: 24533971
  count: 5
  says: the deployment block granted five roles, all to 0xcb2a7e49
  for:
  - notes
- id: upgrader-moved
  call: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xcb2a7e49fee28075f73e03ab40a73fcf4845aed4'
  is: 'false'
  says: the first upgrader no longer holds UPGRADER_ROLE at the block
  for:
  - notes
- id: name
  call: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  fn: name()(string)
  is: The Premier Art Token
  says: the token's name
  for:
  - what
- id: supply
  call: '0x6c436bee5f335e62110a8200f95a19d2096eff40'
  fn: totalSupply()(uint256)
  is: '317521000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-cmp
  source: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: the recovered address must equal the holder before the allowance is set
  for:
  - evidence-1
- id: approve-body
  source: '0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r46-6c436bee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PREMR proxy (copy in use of 0x1b71c3a2): permit is ECDSA-only, approve direct. PQ-19, INFORMATIONAL
    from LOW; role holders and team open, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and compares with the holder, no 1271 selectors; approve is direct; proxy of 0x1b71c3a2 with supply"
  claims: "060bbd274347d722d61a09978b5231b13d0a3e64102208ecf4e27bf56a5bb1da"
related: []
---

## What happens

The Premier Art Token (PREMR) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1b71c3a2ceb4f8db7b91ec03bdcda80b924e3ebd#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x1b71c3a2 (PREMR). permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 and reverts on line 65 unless it equals the owner, then sets the allowance. approve (ERC20Upgradeable.sol, lines 143-145) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation's code, so no ERC-1271 path exists. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Pausing does not touch approve or permit: the pause hook is in _update, which only moves balances. Upgrades go through UUPS: _authorizeUpgrade (PREMR.sol, line 125) requires UPGRADER_ROLE; the EIP-1967 admin slot is empty. All five roles were granted to 0xcb2a7e49 in the deployment block, and that address holds neither UPGRADER_ROLE nor the default admin role at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused copy: the proxy is initialized (initializer slot 1) and its totalSupply is 317,521,000,000,000 base units at the block; the implementation 0x1b71c3a2 alone is not in use.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: another signed function: no function in the source recovers a signature except permit through the ECDSA library.
- Ruled out: a fixed gas amount: the ECDSA library calls ecrecover through Solidity, which forwards all available gas.
- Ruled out: other copies: the dossier lists none.

### Questions

- Who holds UPGRADER_ROLE (0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3) and DEFAULT_ADMIN_ROLE at block 26,438,999? The deployment block's RoleGranted logs name 0xcb2a7e49fee28075f73e03ab40a73fcf4845aed4 for all five roles, but hasRole is false for it at the block; the later RoleGranted and RoleRevoked logs of this address (from block 24,533,971) name the current holders, so contract.admin is left empty.
- Which team runs the token? contractURI points at metadata hosted by chintai.io whose external_link is premier.art; neither is a source line or a team page that names who must act, so contract.project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
