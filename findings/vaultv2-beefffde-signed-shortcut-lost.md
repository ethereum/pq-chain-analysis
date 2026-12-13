---
id: vaultv2-beefffde-signed-shortcut-lost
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
  address: '0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x4d7bd498bb24098ca281c05519629c605407f71d'
value:
  usd: 23859
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 888
  - 889
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39'
  file: lib/vault-v2/src/VaultV2.sol
  line: 891
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39'
  file: lib/vault-v2/src/VaultV2.sol
  line: 874
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39'
  fn: totalSupply()(uint256)
  is: '20224989265912081570'
  says: the vault has about 20.2e18 shares outstanding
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
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecovers against _owner (VaultV2.sol:888-891) with no ERC-1271 branch; approve (line 874) is the direct path; shares outstanding."
  claims: "ca88f5caf7f6149e701c79fd84cd963c9d6194329e8ca03449d82c844d531fe6"
related: []
---

## What happens

Share holders of this vault can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is live: it has shares outstanding.

## Evidence

- [permit](https://etherscan.io/address/0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xbeefffde1cabd3d8a3cd4fd5e04dba51b9d4ac39#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (Morpho Association code, named 'Steakhouse High Yield Turbo XAUT') has one signature check: permit (lines 878-892) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 872-876) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. Unlike the parent card's vault, this one has shares outstanding (totalSupply about 20.2e18 at the block).

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 878-892).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: an unused address: totalSupply is non-zero at the block.
- Ruled out: who holds the shares is not read, so whose money is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
