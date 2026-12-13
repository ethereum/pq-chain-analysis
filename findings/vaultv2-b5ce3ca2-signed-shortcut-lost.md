---
id: vaultv2-b5ce3ca2-signed-shortcut-lost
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
  address: '0xb5ce3ca2c774b72955c25875022fdd91f7a7b938'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xb5ce3ca2c774b72955c25875022fdd91f7a7b938#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb5ce3ca2c774b72955c25875022fdd91f7a7b938'
  file: lib/vault-v2/src/VaultV2.sol
  line: 887
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xb5ce3ca2c774b72955c25875022fdd91f7a7b938'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xb5ce3ca2c774b72955c25875022fdd91f7a7b938'
  file: lib/vault-v2/src/VaultV2.sol
  line: 872
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb5ce3ca2c774b72955c25875022fdd91f7a7b938'
  fn: totalSupply()(uint256)
  is: '9839657542770529062774120571'
  says: the vault has about 9.84e27 shares in all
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (VaultV2.sol:887) with no ERC-1271 path; approve (line 872) sets allowance[msg.sender] directly, matching PQ-19."
  claims: "3058ef81e2e55aa6a7fd697a8808c62e2372c7bad9ba212ee34e240db6e4323f"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault has live shares at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb5ce3ca2c774b72955c25875022fdd91f7a7b938#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xb5ce3ca2c774b72955c25875022fdd91f7a7b938#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/vault-v2/src/VaultV2.sol lines 878-892) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 871) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call. Unlike the parent card's vault (seed deposit only), this deployment is named KPK wARS Yield and has 9.8e27 shares in supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
