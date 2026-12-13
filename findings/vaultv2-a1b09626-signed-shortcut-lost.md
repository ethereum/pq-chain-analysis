---
id: vaultv2-a1b09626-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xa1b096268d200d0ecfd57015700f6a0da9c494e2#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x1280e86cd7787ffa55d37759c0342f8cd3c7594a'
value:
  usd: 12897
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  file: lib/vault-v2/src/VaultV2.sol
  line: 899
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  file: lib/vault-v2/src/VaultV2.sol
  line: 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  fn: totalSupply()(uint256)
  is: '12666276041115041831343'
  says: the vault has about 12,666 shares in all at the block
  for:
  - what
- id: supply-before
  call: '0xa1b096268d200d0ecfd57015700f6a0da9c494e2'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '12666276041115041831343'
  says: the supply was the same at block 26,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:899) uses ecrecover only with no ERC-1271 path; approve (884) is the direct twin, matching PQ-19; no other card for this address."
  claims: "d6ca901d097ce0331d0382846ae8dc5577f3320705c764b8f2c7808482c8820a"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The share supply has not moved since block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xa1b096268d200d0ecfd57015700f6a0da9c494e2#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xa1b096268d200d0ecfd57015700f6a0da9c494e2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 890-904) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-887) sets allowance[msg.sender][spender] directly, so the same act stays open to the holder. This deployment is 'YieldNest RWA' over USDC with live shares: 1e18 sit at the burn address and the rest of the supply is held by other addresses.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: an unused implementation: name, asset and supply are set and the vault holds USDC.
- Ruled out: other copies of this code (808 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
