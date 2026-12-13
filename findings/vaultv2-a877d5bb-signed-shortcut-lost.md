---
id: vaultv2-a877d5bb-signed-shortcut-lost
format: 2
title: KPK EURC vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xa877d5bb0274dccba8556154a30e1ca4021a275f#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 886
  - 887
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 871
  - 872
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  fn: totalSupply()(uint256)
  is: '103245282751997685002449'
  says: the vault has about 103,245 shares (18 decimals) in all
  for:
  - evidence-3
  - what
  - whose
- id: dead-balance
  call: '0xa877d5bb0274dccba8556154a30e1ca4021a275f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000000000000'
  says: the burn address holds only 1 of those shares
  for:
  - evidence-3
  - what
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == _owner (VaultV2.sol:886-889) with no ERC-1271 path; approve (871-872) is the direct twin; supply 103k vs 1 share at burn address."
  claims: "0f755928c4d514b449e7fdeac8e51f8db01b9672d3b8a9e2e7456fbd4c561730"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Shares are held beyond the burn address.

## Evidence

- [permit](https://etherscan.io/address/0xa877d5bb0274dccba8556154a30e1ca4021a275f#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xa877d5bb0274dccba8556154a30e1ca4021a275f#code) sets the caller's own allowance without a signature.
- The vault has more shares in all than the [burn address](https://etherscan.io/address/0xa877d5bb0274dccba8556154a30e1ca4021a275f#readContract) holds.

## Reviewer notes

### Mechanism

VaultV2 permit (lib/vault-v2/src/VaultV2.sol lines 878-889) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 871-872) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call. Unlike the parent card's vault (all shares at the burn address), this one is named KPK EURC Yield, asset EURC, and has shares beyond the burn address.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 878-889).
- Ruled out: a fixed gas amount: Solidity ecrecover forwards all available gas.
- Ruled out: an unused address: the vault has a supply above the burn balance at the block.
- Ruled out: other copies of this code are not described here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
