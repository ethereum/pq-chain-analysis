---
id: spacekidmint-2f988cbf-signer-upgrade-only
format: 2
title: SpaceKid signed mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb'
  name: SpaceKidMint
  code: verified
  code_url: https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code
  proxy_of: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  copies: 2
  family: c8b3714d43c433dc68bc9e119ff9730a
  upgradeable: 'yes'
  admin: '0x3e2c352789767246e9f929af7de13032f6fe7927'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the implementation to set a new signer before the signer key's account takes real code.
evidence_level: source
checks:
- id: mintbyog
  source: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  file: contracts/SpaceKidMint.sol
  lines:
  - 66
  - 69
  has: _verifySignature(signer, user, ogIds, count, signature);
  says: mintByOg checks a signature by the stored signer before minting
  for:
  - what
- id: recover
  source: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  file: contracts/SpaceKidMint.sol
  line: 212
  has: MessageHashUtils.toEthSignedMessageHash(messageHash).recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  file: contracts/SpaceKidMint.sol
  line: 213
  has: require(_signer == owner, 'INVALID SIGNATURE');
  says: the recovered address must equal the stored signer, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: onlywrite
  source: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  file: contracts/SpaceKidMint.sol
  lines:
  - 40
  - 48
  has: signer = _signer;
  says: the signer is written in initialize, which runs once
  for:
  - action
  - evidence-2
  - what
- id: nosetter
  selector: '0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - what
- id: slot
  storage: '0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb'
  slot: '0x0'
  is: '0x000000000000000000000000abbdd90058f3d204a0393db85a9b2d2e30f8eaaf'
  says: the proxy's stored signer at the block
  for:
  - justification
  - what
- id: minter
  call: '0x765a6c65df8f2e8dc0ac15c57bea48d2a57e33c3'
  from: '0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000064'
  is: 0x
  says: SpaceKid accepts a mint call from this proxy at the block
  for:
  - what
- id: upgrade
  source: '0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb'
  file: contracts/upgradableProxy/BaseAdminUpgradeabilityProxy.sol
  line: 72
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  storage: '0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000003e2c352789767246e9f929af7de13032f6fe7927'
  says: the proxy admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: adminlive
  nonce: '0x3e2c352789767246e9f929af7de13032f6fe7927'
  min: 1
  says: the proxy admin is an account that has sent transactions
  for:
  - action
  - justification
- id: "who-sends"
  source: "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da"
  file: "contracts/SpaceKidMint.sol"
  line: 68
  has: "address user = msg.sender;"
  says: "mintByOg acts for its sender: minters send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2f988cbf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: SpaceKidMint''s mintByOg signer is written only in initialize with no setter; only
    the live proxy admin can replace it by upgrading the code; path open; INFORMATIONAL notice under signer-upgrade-only'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByOg requires an ECDSA recovery equal to the signer (SpaceKidMint.sol:69,212-213), set only in initialize (line 46); slot 0 and the proxy admin read as stated."
  claims: "aa5b89d1e2bdfce6b20eb31d108c82d7ac11dbb2ddaa724d64c93a7620c39d71"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; mintByOg is a free, unpayable mint, the contract holds $0, the proxy admin can upgrade the signer; minters cannot make it vouch: third-party holds."
  claims: "6c45947147c0d7c6f4f074de9f01444f4f68f20ace1ec5ff831ab28067b38cc0"
related: []
---

## What happens

SpaceKidMint mints SpaceKid NFTs through mintByOg when one stored signer key has signed the caller's request with ECDSA. If that key's account takes real code, the mint is refused. Minters cannot make it vouch; a 7702 delegation still works. No function replaces the key; only a proxy upgrade does.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- The signer is set only in [initialize](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code); the [proxy](https://etherscan.io/address/0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb#code) admin can upgrade the code.

## Reviewer notes

### Mechanism

The address is an admin upgradeability proxy running SpaceKidMint. mintByOg (lines 66-83) calls _verifySignature (lines 210-214) with the stored signer: it hashes (sender, ogIds, count), recovers with OpenZeppelin ECDSA (ecrecover, no ERC-1271 branch) and requires the result to equal the signer, then mints count NFTs on SpaceKid. The signer sits in slot 0 of the proxy (0xabbdd900..., no code, nonce 0 at the block) and is written only in initialize (line 46); the implementation has no setter. mintByOg has no stage or time guard, and SpaceKid accepts a mint call from this proxy at the block, so the path is open. Only the proxy admin (an EOA with nonce 5) can replace the signer, by upgradeTo or upgradeToAndCall to new code. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A setter for the signer: none in SpaceKidMint.sol; the only write is line 46 in initialize, guarded by initializer; setSigner(address) selector is absent from the implementation.
- Ruled out: ERC-1271 for a signer with code: OpenZeppelin ECDSA.recover calls ecrecover only (ECDSA.sol line 142).
- Ruled out: A closed path: mintByOg has no time or stage check, and SpaceKid.mint called from this proxy does not revert at the block; the whitelist stages 0-3 ended in September 2024, but they need no signature.
- Ruled out: A rated issue: the code gives the precompile all gas through Solidity's ecrecover, and nothing here checks again a signature another party acted on.
- Ruled out: Copies: copies_at_block lists only this address for this code; the implementation 0xd1b11a9c... is not initialized on its own as far as read (owner() has no answer there).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
