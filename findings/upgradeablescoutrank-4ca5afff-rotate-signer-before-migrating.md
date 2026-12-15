---
id: upgradeablescoutrank-4ca5afff-rotate-signer-before-migrating
format: 2
title: Daylight Scout Rank signed mints stop if the allowlist key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  name: UpgradeableScoutRank
  project: daylight
  code: verified
  code_url: https://etherscan.io/address/0x4ca5afff10f799d60e851c5df5405b307bedcc92#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6d0745dd26f1870110d13ca7523200ff4760123'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new allowlist key with setAllowlistSigningAddress before the current key's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  lines:
  - 2074
  - 2077
  has: whenNotPaused requiresAllowlist(signature, newRank)
  says: allowlistMint requires an allowlist signature and an unpaused contract
  for:
  - what
- id: recover
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  line: 674
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  line: 676
  has: require(recoveredAddress == AllowlistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored allowlist key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  line: 420
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
- id: setter
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  lines:
  - 650
  - 654
  has: AllowlistSigningKey = newSigningKey;
  says: setAllowlistSigningAddress, onlyOwner, replaces the allowlist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key
  storage: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  slot: '0xb'
  is: '0x0000000000000000000000006dfeb9045b8fdac2e768ee2cf5419465988c0772'
  says: the stored allowlist key is set at the block
  for:
  - what
- id: key-code
  code: '0x6dfeb9045b8fdac2e768ee2cf5419465988c0772'
  is: empty
  says: the allowlist key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  fn: owner()(address)
  is: '0xb6d0745dd26f1870110d13ca7523200ff4760123'
  says: the owner that can set the key and mint directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xb6d0745dd26f1870110d13ca7523200ff4760123'
  min: 38
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: owner-code
  code: '0xb6d0745dd26f1870110d13ca7523200ff4760123'
  is: delegation
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: paused
  call: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: supply
  call: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  fn: totalSupply()(uint256)
  is: 0
  says: no rank token exists at the block
  for:
  - what
- id: safemint
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  line: 2094
  has: function safeMint(address to, uint newRank) public onlyOwner {
  says: the owner can grant a rank without a signature
  for:
  - evidence-2
- id: team
  source: '0x4ca5afff10f799d60e851c5df5405b307bedcc92'
  file: UpgradeableScoutRank.sol
  line: 2022
  has: earned by submitting abilities to Daylight
  says: the contract's own metadata names Daylight
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4ca5afff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW); allowlist key set, mint path live, owner can
    rotate the key; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: requiresAllowlist (UpgradeableScoutRank.sol:674-676) compares ECDSA.recover to slot 11, which holds a codeless key; onlyOwner setter (650) can rotate it; paused() is false; no ERC-1271 path."
  claims: "e41b9471c88a64e5ea937cc26a5ecf5d586b8e7ead7d711b74851ee841282964"
related: []
---

## What happens

Daylight's Scout Rank mints a soulbound rank to a caller who shows an ECDSA signature from one stored allowlist key. Minting is open at this block, and no rank has been minted yet. If the key's account moves to real code, signed mints fail until the owner sets a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x4ca5afff10f799d60e851c5df5405b307bedcc92#code) recovers the mint signature with ECDSA and requires it to equal the stored allowlist key.
- The [owner](https://etherscan.io/address/0xb6d0745dd26f1870110d13ca7523200ff4760123) can replace the key with setAllowlistSigningAddress, and can grant a rank without a signature with safeMint.

## Reviewer notes

### Mechanism

allowlistMint (lines 2074-2092) is whenNotPaused and runs requiresAllowlist (lines 656-678): it requires a nonzero AllowlistSigningKey and a valid rank, builds an EIP-712 digest of Minter(msg.sender), recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at line 420) and requires it to equal AllowlistSigningKey (storage slot 11: 0x6dfeb9045b8fdac2e768ee2cf5419465988c0772 at the block, an account with no code and nonce 0, presumed live). setAllowlistSigningAddress (lines 650-654, onlyOwner) replaces the key. The owner 0xb6d0...0123 has an EIP-7702 delegation and nonce 38, so it is live. paused() is false, so the signed path is live; totalSupply() is 0. safeMint (line 2094, onlyOwner) sets a rank without a signature. Under EIP-8151, if the key's account takes real code, ecrecover returns nothing for it and every signed mint reverts with Invalid Signature until the owner sets a new key; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: requiresAllowlist calls only ECDSA.recover (lines 674-676), and the library uses ecrecover (line 420).
- Ruled out: path closed: paused() is false and slot 11 holds a nonzero key, so the signed path is open at the block; the owner is live.
- Ruled out: a rated issue: the recovery uses Solidity's ecrecover with all remaining gas, not a fixed gas amount; no other party holds a signature that is checked later.
- Ruled out: funds at stake: the contract has no payable function and the tool read no ETH or priced tokens; whose is left empty.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
