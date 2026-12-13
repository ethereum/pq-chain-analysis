---
id: dawn-ccce297b-rotate-signer-before-migrating
format: 2
title: Dawn Pass signed mints stop if the allowlist key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  name: Dawn
  project: daylight
  code: verified
  code_url: https://etherscan.io/address/0xccce297b06db0d859dfff0b936137f213e9b08ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Set a new allowlist key with setAllowlistSigningAddress before the current key's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  lines:
  - 2035
  - 2038
  has: requiresAllowlist(signature)
  says: allowlistMint requires an allowlist signature and an unpaused contract
  for:
  - what
- id: recover
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 664
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 666
  has: require(recoveredAddress == AllowlistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored allowlist key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 420
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
- id: setter
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  lines:
  - 641
  - 646
  has: AllowlistSigningKey = newSigningKey;
  says: setAllowlistSigningAddress, onlyOwner, replaces the allowlist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key
  storage: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  slot: '0xb'
  is: '0x000000000000000000000000af3e1002b3d716fcb66916784996536c029bcb3d'
  says: the stored allowlist key is set at the block
  for:
  - what
- id: key-code
  code: '0xaf3e1002b3d716fcb66916784996536c029bcb3d'
  is: empty
  says: the allowlist key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  fn: owner()(address)
  is: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  says: the owner that can set the key, unpause and mint directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  min: 54
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: paused
  call: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 1980
  has: function unpause() public onlyOwner {
  says: the owner can resume the contract
  for:
  - what
- id: safemint
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 2046
  has: function safeMint(address to) public onlyOwner {
  says: the owner can mint a pass without a signature
  for:
  - evidence-2
- id: team
  source: '0xccce297b06db0d859dfff0b936137f213e9b08ef'
  file: Dawn.sol
  line: 1989
  has: Dawn Pass by Daylight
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
reviews:
- who: r-ccce297b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dawn Pass NFT: allowlistMint recovers an ECDSA signature and requires the stored allowlist key
    (slot 0xb, no code, no ERC-1271 path); the live owner replaces it with setAllowlistSigningAddress. Paused at
    the block but the owner can unpause, so not closed for good. PQ-17 migration notice, INFORMATIONAL (was LOW).
    Fix: set a new allowlist key before that account takes code. Refuter agreed; no corrections. The project slug
    daylight comes from the verified source''s own metadata.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the recovered signer is compared with one stored key or role a live admin replaces, so a PQ-17 migration notice, INFORMATIONAL"
  claims: "62887e7661d75bea1e151e419f5fb572d20eb905a634799132e73e46d55bc400"
related: []
---

## What happens

Dawn Pass by Daylight mints a pass to a caller who shows an ECDSA signature from one stored allowlist key. Minting is paused at this block; the owner can resume it. If the key's account moves to real code, signed mints fail until the owner sets a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0xccce297b06db0d859dfff0b936137f213e9b08ef#code) recovers the mint signature with ECDSA and requires it to equal the stored allowlist key.
- The [owner](https://etherscan.io/address/0x6860a976ad57c6c41d3697682cdace90c8db3c26) can replace the key with setAllowlistSigningAddress, and can also mint a pass directly with safeMint.

## Reviewer notes

### Mechanism

allowlistMint (lines 2035-2044) is whenNotPaused and runs requiresAllowlist (lines 648-668): it builds an EIP-712 digest of Minter(msg.sender), recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at line 420) and requires it to equal AllowlistSigningKey (storage slot 11, 0xaf3e1002b3d716fcb66916784996536c029bcb3d at the block, an account with no code and nonce 0). setAllowlistSigningAddress (lines 641-646, onlyOwner) replaces the key. The owner 0x6860...3c26 is an account with no code and nonce 54, so it is live. The contract is paused at the block (paused() is true); unpause (line 1980, onlyOwner) resumes minting. safeMint (line 2046, onlyOwner) mints a pass without a signature. Under EIP-8151, if the key's account takes real code, ecrecover returns nothing for it and every signed mint reverts with Invalid Signature until the owner sets a new key; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: requiresAllowlist calls only ECDSA.recover (lines 664-666), and the library uses ecrecover (line 420).
- Ruled out: path closed for good: the contract is paused, but the owner is a live account (nonce 54) and unpause is onlyOwner, so the signed path can reopen.
- Ruled out: a rated issue: the recovery uses Solidity's ecrecover with all remaining gas, not a fixed gas amount; no other party holds a signature that is checked later.
- Ruled out: key unset: slot 11 holds a nonzero key with no code at the block.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
