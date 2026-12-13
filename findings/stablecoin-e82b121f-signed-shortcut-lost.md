---
id: stablecoin-e82b121f-signed-shortcut-lost
format: 2
title: RUD Alliance token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe82b121fb9071ded66fcfbb062d92d9e8a8c708e'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f#code
  proxy_of: '0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: the recovered signer must be the owner named in the call, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance over the owner's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: name
  call: '0xe82b121fb9071ded66fcfbb062d92d9e8a8c708e'
  fn: name()(string)
  is: RUD Alliance
  says: the token at this address is named RUD Alliance
  for:
  - what
- id: supply
  call: '0xe82b121fb9071ded66fcfbb062d92d9e8a8c708e'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: holders own 1,000,000 tokens of this token at the block
  for:
  - whose
- id: paused
  call: '0xe82b121fb9071ded66fcfbb062d92d9e8a8c708e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: init
  storage: '0xe82b121fb9071ded66fcfbb062d92d9e8a8c708e'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e82b121f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RUD Alliance Stablecoin proxy: permit accepts only an ECDSA signer matching the owner (lines
    64-67), no ERC-1271 path; approve works directly. Initialized, not paused, supply 1,000,000. A migration notice:
    re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed by the permit line and supply. Refuter
    agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6092589b6e1084fccfbda87fdd9d67ff54b78755734a2e313d718f1423d7c407"
related: []
---

## What happens

The RUD Alliance token lets a holder approve a spender by a direct call or by a permit signed with ECDSA. Once a holder's account takes real code, its permit stops counting; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x9e4e346f28041609c1db5572ef4ee87b7fbf5f7f#code) recovers the signer with ECDSA and requires it to be the named owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running Stablecoin (OpenZeppelin upgradeable ERC20, ERC20Permit, ERC1363, Pausable, AccessControl, UUPS). permit in ERC20PermitUpgradeable (lines 47-70) builds the EIP-712 hash with the owner's nonce, recovers it with OpenZeppelin ECDSA.recover(hash, v, r, s), which calls the ecrecover precompile with all gas (ECDSA.sol line 190), requires the result to equal owner (line 65) and then approves (line 69). There is no ERC-1271 branch. approve in ERC20Upgradeable (lines 143-147) approves for msg.sender without a signature, so an owner with real code keeps the same act by a direct call. The proxy is initialized (Initializable slot = 1), named RUD Alliance with 1,000,000 tokens supplied, and not paused at the block; pause only gates transfers (_update), not approvals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 64-66).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas (ECDSA.sol line 190).
- Ruled out: an unused address: the proxy is initialized, holds a supply of 1,000,000 tokens and is not paused at block 26,438,999; its verified implementation's comment calls it a mock for tests, which does not change what runs here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
