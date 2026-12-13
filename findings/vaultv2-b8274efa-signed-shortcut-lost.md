---
id: vaultv2-b8274efa-signed-shortcut-lost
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
  address: '0xb8274efadb953fe9ae052d481a3fc5b6a3ced703'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xb8274efadb953fe9ae052d481a3fc5b6a3ced703#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x1a9c8182c09f50c8318d769245bea52c32be35bc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb8274efadb953fe9ae052d481a3fc5b6a3ced703'
  file: ../lib/vault-v2/src/VaultV2.sol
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
  source: '0xb8274efadb953fe9ae052d481a3fc5b6a3ced703'
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xb8274efadb953fe9ae052d481a3fc5b6a3ced703'
  file: ../lib/vault-v2/src/VaultV2.sol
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
- id: assets
  call: '0xb8274efadb953fe9ae052d481a3fc5b6a3ced703'
  fn: totalAssets()(uint256)
  is: '2756143313497'
  says: the vault reports 2,756,143.313497 USDT in assets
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (VaultV2.sol:898-899), no ERC-1271 path; approve (883-884) is the surviving direct call; vault holds ~2.76M USDT."
  claims: "8c560a630a5c4fc0b8fb9d579fc03a524f0eef22f38acbe25ea2e5eb2445150f"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is in use: it reports about 2.76 million USDT in assets.

## Evidence

- [permit](https://etherscan.io/address/0xb8274efadb953fe9ae052d481a3fc5b6a3ced703#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xb8274efadb953fe9ae052d481a3fc5b6a3ced703#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit builds the EIP-712 digest, calls ecrecover and requires the result to equal _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts for that holder. approve sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. Same code hash as the parent card's vault.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all available gas.
- Ruled out: an unused copy: it reports assets and a supply well above the seed deposit, unlike the parent card's vault.
- Ruled out: who holds the shares beyond the burn address is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
