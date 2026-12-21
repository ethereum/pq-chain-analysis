---
id: labgrownbeasts-3005d657-rotate-signer-before-migrating
format: 2
title: Lab Grown Beasts mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist signatures stop counting if the signer moves to real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3005d657b8d904d40dd145180a202c277798942e'
  name: LabGrownBeasts
  code: verified
  code_url: https://etherscan.io/address/0x8938388f6348bda3bfacd94189eece59b7a274ee#code
  proxy_of: '0x8938388f6348bda3bfacd94189eece59b7a274ee'
  copies: 2
  family: c76ac0b6cdbfa68911ebf2f9aef83347
  upgradeable: 'yes'
  admin: '0x9edbadb3225fc8d4c3a6f0c738effa480d930ac8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Have the owner call setDesignatedSigner with a new key before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8938388f6348bda3bfacd94189eece59b7a274ee'
  file: contracts/utils/Whitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, _data.signature);
  says: the whitelist signature is recovered with plain ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x8938388f6348bda3bfacd94189eece59b7a274ee'
  file: contracts/LabGrownBeasts.sol
  line: 120
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the recovered signer must equal the stored designated signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8938388f6348bda3bfacd94189eece59b7a274ee'
  file: contracts/LabGrownBeasts.sol
  lines:
  - 275
  - 278
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the owner can replace the designated signer
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x3005d657b8d904d40dd145180a202c277798942e'
  fn: paused()(bool)
  is: 'true'
  says: minting is paused at the block
  for:
  - what
- id: owner-eoa
  call: '0x3005d657b8d904d40dd145180a202c277798942e'
  fn: owner()(address)
  is: '0x31031aB8819b28C64Ca059549D903FD23B67b5B1'
  says: the owner at the block
  for:
  - action
  - justification
- id: supply-full-now
  call: '0x3005d657b8d904d40dd145180a202c277798942e'
  fn: totalSupply()(uint256)
  is: '1212'
  says: supply at the block
  for:
  - what
- id: supply-full-earlier
  call: '0x3005d657b8d904d40dd145180a202c277798942e'
  fn: totalSupply()(uint256)
  at: 20000000
  is: '1212'
  says: same supply long before
  for:
  - what
- id: max-supply-earlier
  call: '0x3005d657b8d904d40dd145180a202c277798942e'
  fn: maxSupply()(uint256)
  at: 20000000
  is: '1212'
  says: cap unchanged since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3005d657, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what happens: add that supply is at the cap (1212 of 1212, same at block 20,000,000)
    so the signed mint path is idle; check supply-full-earlier (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; justification: does not say the supply is at the cap (1212/1212, already at
    block 20000000), so the signed path is idle until the owner raises maxSupply and unpauses. Resolved: the card
    was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate (LabGrownBeasts.sol:120) needs getSigner==designatedSigner via plain ECDSA (Whitelist.sol:43), no ERC-1271; onlyOwner setDesignatedSigner (line 275) rotates; paused and cap stated"
  claims: "1b4b8afd654fdd90c18c32ffeb59ece6af1a0a191cc7bbf659bbda53cce39510"
related: []
---

## What happens

Beast sales mint only for buyers whose whitelist signature recovers to the stored designated signer. Minting is paused and supply sits at its 1,212 cap, unchanged since block 20,000,000. If that signer's account takes real code, its signatures stop counting until the owner sets a new signer.

## Evidence

- [beastsSale](https://etherscan.io/address/0x8938388f6348bda3bfacd94189eece59b7a274ee#code) requires the recovered whitelist signer to equal designatedSigner.
- [Whitelist _verify](https://etherscan.io/address/0x8938388f6348bda3bfacd94189eece59b7a274ee#code) recovers the signature with plain ECDSA and has no ERC-1271 path.

## Reviewer notes

### Mechanism

beastsSale, labGrownBeastsSale and postMintSale require getSigner(whitelist) == designatedSigner. getSigner calls _verify, which is OpenZeppelin 4.7.3 ECDSAUpgradeable.recover over the EIP-712 digest, with no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so no whitelist signature would pass. setDesignatedSigner is onlyOwner and the owner is the address in check owner-eoa.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct owner mint path that replaces the signed mint: airDrop is onlyOwner but is a separate owner function, not the buyer's route; buyers cannot mint without the signature.
- Ruled out: an ERC-1271 path for signers with code: none in Whitelist.sol line 43.
- Ruled out: a fixed gas amount: the library recovery gives the precompile no fixed gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
