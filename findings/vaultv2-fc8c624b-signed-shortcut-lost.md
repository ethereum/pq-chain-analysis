---
id: vaultv2-fc8c624b-signed-shortcut-lost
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
  address: '0xfc8c624b6080a0a780583799f2a862de936f6e22'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xfc8c624b6080a0a780583799f2a862de936f6e22#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x3300f198988e4c9c63f75df86de36421f06af8c4'
value:
  usd: 464445588
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfc8c624b6080a0a780583799f2a862de936f6e22'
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
  source: '0xfc8c624b6080a0a780583799f2a862de936f6e22'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfc8c624b6080a0a780583799f2a862de936f6e22'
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
  call: '0xfc8c624b6080a0a780583799f2a862de936f6e22'
  fn: totalSupply()(uint256)
  is: '499898122950483657025220074'
  says: the vault has about 5e26 shares in all
  for:
  - evidence-3
- id: rlusd-balance
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc8c624b6080a0a780583799f2a862de936f6e22'
  is: '464471705422073054697138943'
  says: the vault holds 4.64e26 units of the token at 0x8292
  for:
  - what
- id: rlusd-symbol
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: that token is RLUSD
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:886-889) requires ecrecover == _owner with no ERC-1271 path, while approve (line 872) sets the caller's allowance directly; all checks ok, no duplicate."
  claims: "ac3468512b25e36a87ec0a0835478616e5d4c68d3a32373112c053193df1bf2b"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault holds about 464 million RLUSD.

## Evidence

- [permit](https://etherscan.io/address/0xfc8c624b6080a0a780583799f2a862de936f6e22#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xfc8c624b6080a0a780583799f2a862de936f6e22#code) sets the caller's own allowance without a signature.
- The vault's [share supply](https://etherscan.io/address/0xfc8c624b6080a0a780583799f2a862de936f6e22#readContract) is about 5e26 units, so it is in use.

## Reviewer notes

### Mechanism

permit (lib/vault-v2/src/VaultV2.sol lines 878-892) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 871-875) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a break with nobody migrating: ecrecover is called by the compiler's default, with no fixed gas amount.
- Ruled out: unused address: this vault holds RLUSD and has a large share supply at the block, unlike the parent card's vault where a burn address holds all shares.
- Ruled out: other copies of this code (808 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
