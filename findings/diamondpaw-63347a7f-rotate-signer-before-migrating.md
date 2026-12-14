---
id: diamondpaw-63347a7f-rotate-signer-before-migrating
format: 2
title: Diamond Paw mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  name: DiamondPaw
  code: verified
  code_url: https://etherscan.io/address/0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ad80abc02ba459d7a7e252b3d173f471daa1012'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the owner replace the stored admin key with setAdmin before that account takes real code; a 7702 delegation
  can keep signing.
evidence_level: source
checks:
- id: mint
  source: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  file: contracts/DiamondPaw.sol
  lines:
  - 82
  - 85
  has: function mint(address user, uint256 phaseIndex, uint8 v, bytes32 r, bytes32 s) external
  says: 'mint is external with no caller restriction: anyone may call it with a signature'
  for:
  - what
- id: ecrecover
  source: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  file: contracts/DiamondPaw.sol
  lines:
  - 90
  - 91
  has: address signatory = ecrecover(digest, v, r, s); require(signatory == admin, "Invalid signatory");
  says: the signature is recovered with ecrecover and must equal the stored admin address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setadmin
  source: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  file: contracts/DiamondPaw.sol
  lines:
  - 64
  - 66
  has: function setAdmin(address _admin) external onlyOwner { admin = _admin; }
  says: the owner alone can replace the stored admin key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner")'
  says: only the account owner() returns may call an onlyOwner function
  for:
  - notes
- id: deployed-key
  source: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  file: contracts/DiamondPaw.sol
  line: 20
  has: address private admin = 0xC2A3b684Df069d75Cc531fB043C897A651F52d2a;
  says: the stored key is set at deployment to 0xC2A3b684Df069d75Cc531fB043C897A651F52d2a
  for:
  - evidence-3
- id: admin-slot
  storage: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  slot: '0x10'
  is: '0x000000000000000000000000c2a3b684df069d75cc531fb043c897a651f52d2a'
  says: at the block the stored key is still that deployed address
  for:
  - evidence-3
- id: owner
  call: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  fn: owner()(address)
  is: '0x9ad80abc02ba459d7a7e252b3d173f471daa1012'
  says: 'the account that can call setAdmin: the contract''s owner'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-on
  call: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  fn: mintIsActive()(bool)
  is: true
  says: the signed mint is switched on at the block
  for:
  - evidence-3
- id: supply
  call: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  fn: totalSupply()(uint256)
  is: '1939'
  says: 1,939 tokens of the collection exist
  for:
  - evidence-3
- id: signer-code
  code: '0xc2a3b684df069d75cc531fb043c897a651f52d2a'
  is: empty
  says: the signer key's account holds no code today, so it can sign today
  for:
  - notes
- id: signer-nonce
  nonce: '0xc2a3b684df069d75cc531fb043c897a651f52d2a'
  min: 1
  says: the signer key is a live account that has acted on chain
  for:
  - notes
- id: owner-code
  code: '0x9ad80abc02ba459d7a7e252b3d173f471daa1012'
  is: empty
  says: the owner is an account that can call setAdmin directly
  for:
  - notes
- id: owner-nonce
  nonce: '0x9ad80abc02ba459d7a7e252b3d173f471daa1012'
  min: 1
  says: the owner has sent transactions and is live
  for:
  - notes
- id: holder-call
  tx: '0x50d0dd7bb7f4d601b013284155fafd827e99bb61e432244ee13242d8c6eb8191'
  to: '0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8'
  ok: true
  says: a holder's setApprovalForAll call reached this address in the 90 days before the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63347a7f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DiamondPaw NFT (verified source): the live signed mint recovers a signature with raw ecrecover
    and compares it with a stored admin key in slot 16 — not the owner, correcting the study''s placement; the signer
    (the deployed value, a codeless live EOA) is replaceable only by the owner-only setAdmin, and owner() is a different
    live EOA. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — signed mints revert once that key''s account
    takes real code, until the owner stores a new key; an EIP-7702 delegation keeps working, and the owner can mint
    with no signature through reserveByOwner, so the notice is narrower than ''minting stops''. Path is live at
    the block (mintIsActive true, 1,939 tokens, /bin/bash held). The dossier''s third ''latest call'' was a deployment
    whose init code merely embeds the address and is not cited. Author and refuter agree (16 re-run checks); no
    correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: mint's ecrecover must equal the stored admin (line 91); setAdmin is onlyOwner with a live owner EOA; mint is on and the stored key codeless at the block; no duplicate."
  claims: "08273d1c16310435536deeec60cf6ce2c41131d4e915039b4f94d76e2136e46a"
related: []
---

## What happens

Diamond Paw mints a token to anyone who calls mint with a signature of its stored admin key. If the admin account takes real code, the recovery returns nothing and signed mints stop until a new key is set. A 7702-delegated admin account still recovers and keeps signing.

## Evidence

- [The verified source](https://etherscan.io/address/0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8#code) recovers the mint signature with ecrecover and requires the recovered address to equal the stored admin.
- The [contract's owner](https://etherscan.io/address/0x9ad80abc02ba459d7a7e252b3d173f471daa1012) replaces the stored key with setAdmin.
- At the block the signed mint is [on](https://etherscan.io/address/0x63347a7ffe6d0974b7dafd0cd18ff000c25ca5a8#code): 1,939 tokens exist and the stored key is still the address the code names.

## Reviewer notes

### Mechanism

mint (DiamondPaw.sol, lines 82-96) requires mintIsActive, that the named user has not minted before (one mint per address), and phaseIndex > 0; there is no supply cap. It builds the EIP-712 digest from the name 'Diamond Paw', the chain id and this address, recovers the signature with ecrecover (line 90) and requires it to equal the stored admin (line 91). admin is a private variable at slot 16, initialized at deployment to 0xC2A3b684Df069d75Cc531fB043C897A651F52d2a (line 20) and written only by setAdmin (lines 64-66), which is onlyOwner, so owner() decides the key. At the block that is 0x9Ad80ABc02bA459d7A7E252b3d173F471Daa1012, an EOA with 286 transactions, so the key can be replaced without the old one. Under EIP-8151 a recovery of an account with real code returns nothing, the comparison with the nonzero admin fails and mint reverts with 'Invalid signatory'; an EIP-7702 delegation still recovers, so only real code breaks the path. The stored key's account holds no code today (8 transactions). The owner can also mint with no signature through reserveByOwner (lines 71-77), and setMintState (lines 56-58) toggles mintIsActive; it is true at the block and 1,939 tokens exist. The verified source names no project or team, so none is stated.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the source's only recovery is the bare ecrecover in mint (line 90); no isValidSignature call and no code-size branch.
- Ruled out: The row was placed by a rule that took the signer for the contract's owner: the code compares the recovered address with a separate stored admin (line 91), never with the owner; owner() returns 0x9Ad80ABc…1012, a different address from the stored key.
- Ruled out: The signed path is not closed: mintIsActive is true at the block, setMintState can toggle it, and the owner is a live EOA, so setAdmin can install a new key.
- Ruled out: The same act stays open without a signature to another party: the owner can mint directly with reserveByOwner (lines 71-77), so the notice covers only the signed path.
- Ruled out: Not a fixed-gas or sender-gas case: the ecrecover call carries no gas constant, the study's two-week trace window holds no transaction of this address, and the family has no replays.
- Ruled out: Not a signature another party holds and relies on later: the signature is checked and used in the same call that mints.
- Ruled out: In use and standalone: 1,939 tokens exist, a holder's setApprovalForAll call reached this address at block 26,147,463, and the family holds one address, so no proxy or copy runs this code.
- Ruled out: Who holds the stored key: the chain shows only that it is an EOA that has acted; the action asks the owner to replace the key, which does not need the holder's cooperation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
