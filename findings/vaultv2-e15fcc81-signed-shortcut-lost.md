---
id: vaultv2-e15fcc81-signed-shortcut-lost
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
  address: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xe15fcc81118895b67b6647bbd393182df44e11e0#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x3f32bc09d41ee699844f8296e806417d6bf61bba'
value:
  usd: 18971565
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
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
  source: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  file: lib/vault-v2/src/VaultV2.sol
  line: 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usds-held
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  is: '18971889238353629763442739'
  says: the vault holds about 18.97 million USDS
  for:
  - what
- id: supply-now
  call: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  fn: totalSupply()(uint256)
  is: '24992117824141809604484762'
  says: the share supply at the pinned block
  for:
  - what
- id: supply-before
  call: '0xe15fcc81118895b67b6647bbd393182df44e11e0'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '42309724830456398000380744'
  says: the share supply at block 26,000,000 was different, so the vault is in use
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:899) requires ecrecover == _owner with no ERC-1271 fallback; approve (line 884) sets allowance directly, matching PQ-19."
  claims: "cb247ddf9711f1ba7d955680f2afc880c7be9d6ea4389944765218c3d23de1b7"
related: []
---

## What happens

A share holder can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. The vault holds USDS, and its share supply moved after block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xe15fcc81118895b67b6647bbd393182df44e11e0#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xe15fcc81118895b67b6647bbd393182df44e11e0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (Morpho code, named 'sky.money USDS Flagship', asset USDS) has one signature check: permit (lines 890-904) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-887) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. This address's code hash differs from the parent card's address and its verified source has other line numbers; the permit logic read here is the same.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 890-904).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: unused address: supply moved between blocks 26,000,000 and 26,438,999 and the vault holds USDS.
- Ruled out: other copies of this code are not described here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
