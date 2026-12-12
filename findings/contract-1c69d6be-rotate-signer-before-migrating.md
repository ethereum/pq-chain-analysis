---
id: contract-1c69d6be-rotate-signer-before-migrating
format: 2
title: Galaxy NFT signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored signer's account takes real code; the live owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c69d6bee307e726ca1164b93dfea512bdaeba2a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer with updateGalaxySigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: sel-signed
  bytecode: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  has: 631b932d22
  says: the signed update function's selector is in the runtime code
  for:
  - what
- id: badsig
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  data: '0x1b932d220000000000000000000000000000000000000000000000000000000000000033000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e601d97b9ae860bf8ca16b60d938e9f273da2d71b38f0a3692f2be5a4d8a19336df58bad7f402f9d21b48205dd26f9b434ced0cab1cf5f1ee93b6390dd9ffda61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a well-formed signature that recovers another address is refused at the signer comparison at the block
  for:
  - evidence-1
  - justification
  - what
- id: str-invalid
  bytecode: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  has: 496e76616c6964207369676e6174757265
  says: the code carries the revert reason Invalid signature
  for:
  - evidence-1
- id: signer
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  fn: galaxy_signer()(address)
  is: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  says: the stored signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: signer-live
  nonce: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  min: 5324
  says: the signer's key has sent transactions
  for:
  - notes
- id: used
  tx: '0x28cf4906a8abbfe0e8aeff09a2cb707c434340f351dea8b124aaf06cc629fdb9'
  to: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  ok: true
  says: a signed update of this contract that succeeded
  for:
  - evidence-2
  - what
- id: rotate
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  data: '0xb693d144000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  is: 0x
  says: the owner can call updateGalaxySigner to set a new signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-others
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  data: '0xb693d144000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the signer; the signer itself cannot
  for:
  - evidence-2
- id: owner
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  fn: owner()(address)
  is: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  min: 1028
  says: the owner's key has sent transactions, so it is live
  for:
  - notes
- id: no1271
  bytecode: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  has: 6320c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: allgas
  bytecode: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  has: 855afa15
  says: the precompile call forwards all remaining gas (GAS, STATICCALL)
  for:
  - notes
- id: meta
  call: '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  fn: baseURI()(string)
  is: https://graphigo.prd.galaxy.eco/metadata/0x1C69d6BeE307E726ca1164B93DFEA512bdaeba2A/
  says: the contract's metadata is served from galaxy.eco
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c69d6bee307e726ca1164b93dfea512bdaeba2a'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c69d6be, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wording only: dropped ''at the block'' from What happens; no claim changed; refuter''s answer
    stands'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Galaxy NFT signer must be rotated before its account takes real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers th"
  claims: "9c0277ed80c8c74aa1e14d608110be8611ce2be22dafd8145e67b52329a85ff9"
related: []
---

## What happens

This Galaxy NFT contract updates a value it records for a token when one stored signer signs the update with ECDSA. The path is open. If the signer's account takes real code, these updates stop; an EIP-7702 delegation keeps working.

## Evidence

- In the [contract's code](https://etherscan.io/address/0x1c69d6bee307e726ca1164b93dfea512bdaeba2a#code), a signature not from the stored signer is refused with "Invalid signature".
- A [signed update](https://etherscan.io/tx/0x28cf4906a8abbfe0e8aeff09a2cb707c434340f351dea8b124aaf06cc629fdb9) went through; the owner can replace the signer with updateGalaxySigner.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. Selector 0x1b932d22 takes (uint256 id, uint256 value, bytes signature), checks a 65-byte signature with low s, recovers the signer through the ecrecover precompile (all remaining gas forwarded: GAS then STATICCALL), requires the result to be non-zero and equal to the stored galaxy_signer (slot 5), then writes value into a mapping at slot 9 for id (read back by selector 0xdb599040) and emits an event. No pause flag, phase or cap is read on this path. _verify(bytes32,bytes) (0xcfa8ba4f) is a view that compares a recovery with the same signer. updateGalaxySigner (0xb693d144) is onlyOwner and refuses the zero address. The owner (slot 4) is an EOA that has sent transactions. baseURI and the revert strings name Galaxy (galaxy.eco).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a closed path: a call with a signature from another key reaches the signer comparison and reverts with Invalid signature at the block, so no pause or phase stops it before; the signer is set and is an EOA.
- Ruled out: a proxy or copies: the address is not a proxy and its code family has one address.
- Ruled out: the 90-day activity is approvals and calls from another contract (selector 0xb8bf1052, to 0x87dc58542dbda22af93f122f289969b3cf7609b6); recent signed updates are not shown by the traced transactions, so the card does not claim recent use of the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
