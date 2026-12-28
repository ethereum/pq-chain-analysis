---
id: charms-02177ffa-signer-upgrade-only
format: 2
title: Charms metadata signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token owners lose the published name and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02177ffa1d7fbb35f2c444ee89b1f9de7b270b4f'
  name: Charms
  code: verified
  code_url: https://etherscan.io/address/0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd#code
  proxy_of: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  copies: 15
  family: 0c9a48981dd278b1f3f8b0aab48e6958
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
unfixed: third-party
action: Upgrade to an implementation that names a new metadata signer before the current signer's account takes
  real code.
evidence_level: source
checks:
- id: open
  source: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  file: src/Charms.sol
  lines:
  - 278
  - 283
  has: function setMetadata(
  says: setMetadata is external with no caller check
  for:
  - what
- id: ecr
  source: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  file: src/Charms.sol
  line: 301
  has: if (_recoverMetadata(metadataDigest, sig) != metadataSigner) {
  says: setMetadata requires the recovered address to equal the metadata signer
  for:
  - evidence-1
  - justification
  - what
- id: raw
  source: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  file: src/Charms.sol
  line: 586
  has: return ecrecover(metadataDigest, v, r, s);
  says: the recovery is a raw ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: imm
  source: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  file: src/Charms.sol
  line: 33
  has: address public immutable metadataSigner;
  says: the metadata signer is an immutable of the implementation code
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x02177ffa1d7fbb35f2c444ee89b1f9de7b270b4f'
  fn: metadataSigner()(address)
  args: []
  is: '0x43756b05ad2dae9965579242c5653a3f402cb079'
  says: the proxy's metadata signer at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x43756b05ad2dae9965579242c5653a3f402cb079'
  is: empty
  says: the metadata signer's account has no code at the block
  for:
  - evidence-2
- id: upgrade
  source: '0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd'
  file: src/CharmsAuth.sol
  lines:
  - 22
  - 31
  has: if (msg.sender != admin) revert NotAdmin();
  says: only the admin can upgrade, to an implementation with a non-zero metadata signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x02177ffa1d7fbb35f2c444ee89b1f9de7b270b4f'
  fn: admin()(address)
  args: []
  is: '0x0fec1e72f9702681dfdc30c46530fbd1b9797453'
  says: the proxy's admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0x0fec1e72f9702681dfdc30c46530fbd1b9797453'
  is: 46
  says: the admin is an account that has sent 46 transactions
  for:
  - action
  - justification
- id: "who-sends"
  source: "0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd"
  file: "src/Charms.sol"
  line: 278
  has: "function setMetadata("
  says: "setMetadata is open to any account: a token's owner brings the metadata signer's signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02177ffa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Charms (verified proxy): the row''s signed spend path uses OpenZeppelin SignatureChecker, which
    asks a signer with code through ERC-1271, so it is not affected; but setMetadata needs a raw ecrecover signature
    from a metadata signer fixed in the implementation''s code, replaceable only by an admin upgrade, so the issue
    is signer-upgrade-only: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The admin is a
    live EOA. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setMetadata requires ecrecover == immutable metadataSigner (Charms.sol:301,586,33); only the live admin (nonce 46) can upgrade it (CharmsAuth.sol:22-31)"
  claims: "b5ccc4ba3aae009f0ddd8de77f2404929279300563fd76baaa97103e99fffddc"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Open setMetadata needs the immutable signer (metadataSigner() read, codeless); only the live admin upgrades; metadata publishing only, nothing held; INFORMATIONAL and third-party hold"
  claims: "be7128c26a6c8c1e8d1fbd8144b723c4e9598d04ea5c75ae52c1406c817ad866"
related: []
---

## What happens

Anyone can publish a token's display name and symbol here, but only with a signature from one metadata signer fixed in the code. If that signer's account takes real code, publishing stops until the admin upgrades. Token owners cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [setMetadata](https://etherscan.io/address/0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd#code) recovers the signature with ecrecover and requires the immutable metadata signer.
- [The proxy](https://etherscan.io/address/0x02177ffa1d7fbb35f2c444ee89b1f9de7b270b4f#code) names a signer account without code and an admin that can upgrade it.

## Reviewer notes

### Mechanism

setMetadata (Charms.sol, lines 278-316) takes no caller check; it hashes the metadata and requires _recoverMetadata(digest, sig) to equal metadataSigner (line 301). _recoverMetadata (lines 571-587) is a raw ecrecover with all gas. metadataSigner is an immutable of the implementation (line 33), set in its constructor; through the proxy it reads 0x43756b05ad2dae9965579242c5653a3f402cb079, an account with no code that has sent no transaction. The only way to change it is upgradeToAndCall: _authorizeUpgrade (CharmsAuth.sol, lines 22-32) requires msg.sender == admin and a new implementation with a non-zero metadataSigner. The admin read through the proxy is 0x0fec1e72f9702681dfdc30c46530fbd1b9797453, an account without code with nonce 46. Amended text: token owners need the key's signature and lose the published name when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: the row's claim, a lost signed spend: CharmsApply _authorize (lines 199-223) skips the owner that calls (owner == authorized, line 215) and checks the others with OpenZeppelin SignatureChecker, which asks a signer that has code through ERC-1271 (SignatureChecker.sol, lines 33-37). EIP-8151 changes nothing there: an owner with real code is already asked through ERC-1271, so this is not the root issue here.
- Ruled out: a direct path for the metadata signer: setMetadata has no msg.sender branch; only the signature counts.
- Ruled out: a fixed gas amount: both recoveries forward all gas (Solidity ecrecover in _recoverMetadata, ECDSA.tryRecover in SignatureChecker).
- Ruled out: an unused implementation: this address is the ERC-1967 proxy, its implementation slot holds 0x5e8f433c60eadfcd36e8ca1c05f97f2b6a2cf1dd and its metadataSigner and admin read non-zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
