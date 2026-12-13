---
id: vaultv2-b576765f-signed-shortcut-lost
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
  address: '0xb576765fb15505433af24fee2c0325895c559fb2'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xe8c9c99ecad0686a14a00d8521c572281e938008'
value:
  usd: 31708612
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb576765fb15505433af24fee2c0325895c559fb2'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 898
  - 899
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xb576765fb15505433af24fee2c0325895c559fb2'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xb576765fb15505433af24fee2c0325895c559fb2'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 883
  - 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-now
  call: '0xb576765fb15505433af24fee2c0325895c559fb2'
  fn: totalSupply()(uint256)
  is: '170763709537656982149033592'
  says: the vault has about 1.7e26 shares at the block
  for:
  - what
- id: supply-before
  call: '0xb576765fb15505433af24fee2c0325895c559fb2'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '209855332593951697336385539'
  says: the share supply was different at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) requires ecrecover == _owner with no ERC-1271 branch; approve (883-884) stays open by a direct call, as PQ-19 describes."
  claims: "37d57a2da5f1a25a24f3f956ad39283457fa3b08ac6c86a916d818a1ac43f627"
related: []
---

## What happens

Share holders approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is live: its share supply changed between blocks 26,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 permit (lines 890-902) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 883-884) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call; transfer and transferFrom need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature; permit only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: unused address: supply is 1.7e26 shares at the block and differed at block 26,000,000, so the vault is in use; unlike the parent card's vault (all shares at the burn address), this one has a live supply.
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
