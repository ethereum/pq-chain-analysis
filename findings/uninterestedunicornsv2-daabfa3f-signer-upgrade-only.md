---
id: uninterestedunicornsv2-daabfa3f-signer-upgrade-only
format: 2
title: Unicorn NFT mint signers need an upgrade before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'With real code at the key, users lose signed claims, mints and breeding and can''t make it vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaabfa3f6a262815834be14eb1724cc809828242'
  name: UninterestedUnicornsV2
  code: verified
  code_url: https://etherscan.io/address/0x5660b9517bfa31842764873573aeb8f1e16fc463#code
  proxy_of: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the contract to replace the whitelist or breed signer before moving that signer's account to real
  code.
evidence_level: source
checks:
- id: wl-recover
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: contracts/UninterestedUnicornsV2.sol
  line: 690
  has: return WHITELIST_SIGNER == hash.recover(signature);
  says: the whitelist signature is recovered with ECDSA and compared with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: breed-recover
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: contracts/UninterestedUnicornsV2.sol
  line: 673
  has: return BREED_SIGNER == hash.recover(signature);
  says: the breed signature is recovered with ECDSA and compared with the stored breed signer
  for:
  - what
- id: claim-sig
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: contracts/UninterestedUnicornsV2.sol
  lines:
  - 500
  - 503
  has: whitelistSigned(msg.sender, _tier, nonce, signature),
  says: claim requires a valid whitelist signature
  for:
  - evidence-2
  - what
- id: claim-mint
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: contracts/UninterestedUnicornsV2.sol
  line: 525
  has: _mint(msg.sender, _tokenIds.current());
  says: claim mints tokens to the user who claims
  for:
  - whose
- id: wl-init
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: contracts/UninterestedUnicornsV2.sol
  lines:
  - 139
  - 140
  has: WHITELIST_SIGNER = _whitelistSigner;
  says: the signers are set in the initializer; no other function writes them
  for:
  - action
  - justification
  - what
- id: wl-slot
  storage: '0xdaabfa3f6a262815834be14eb1724cc809828242'
  slot: 357
  is: '0xdd13d84cb5d83be3d0b695d57b87dbf382f28581'
  says: the whitelist signer is set at the block
  for:
  - what
- id: breed-slot
  storage: '0xdaabfa3f6a262815834be14eb1724cc809828242'
  slot: 356
  is: '0xe6e614477c1532bd810ef25a51940e24ee806ccd'
  says: the breed signer is set at the block
  for:
  - what
- id: wl-eoa
  code: '0xdd13d84cb5d83be3d0b695d57b87dbf382f28581'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - notes
- id: claim-open
  call: '0xdaabfa3f6a262815834be14eb1724cc809828242'
  fn: isClaimOpen()(bool)
  is: true
  says: claiming is open at the block
  for:
  - evidence-2
  - justification
  - what
- id: admin-upgrade
  call: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xdaabfa3f6a262815834be14eb1724cc809828242'
  is: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
  says: the ProxyAdmin administers this proxy and can upgrade it
  for:
  - action
  - justification
  - what
- id: admin-owner
  call: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
  fn: owner()(address)
  is: '0x9f621276d7f8ca616d76de692464aef6159c3eb4'
  says: the ProxyAdmin is owned by an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: admin-owner-live
  nonce: '0x9f621276d7f8ca616d76de692464aef6159c3eb4'
  is: 178
  says: the ProxyAdmin owner has sent 178 transactions
  for:
  - notes
- id: who-sends
  source: '0x5660b9517bfa31842764873573aeb8f1e16fc463'
  file: 'contracts/UninterestedUnicornsV2.sol'
  line: 169
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-daabfa3f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to signer-upgrade-only (PQ-17): UninterestedUnicornsV2 proxy whitelist
    and breed signers are written only in the initializer (run); only a proxy upgrade replaces them (ProxyAdmin
    owner live). Claims open. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers written only in initializer (run); only proxy upgrade replaces them; state stated: claims open"
  claims: "a596977deba6021eec788923b60854b480fd48ce36763cd63d2041974933be65"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose signed claims, mints and breeding; the who-sends check shows who brings it; only an upgrade replaces the key; nothing already paid or owed waits on it"
  claims: "007ad355452004b05a61fb76732986144ee0334c0b03d98f4ae74b8fcc1b7bb0"
related: []
---

## What happens

This NFT contract mints claims and whitelist sales on a signature from one stored key, and breeds on another's. Claims are open. If a signer's account takes real code, its signatures stop counting. No function sets these keys again; only a proxy upgrade can. Users can't make the key vouch.

## Evidence

- [whitelistSigned](https://etherscan.io/address/0x5660b9517bfa31842764873573aeb8f1e16fc463#code) recovers the signature with ECDSA and compares it with the stored WHITELIST_SIGNER.
- [claim](https://etherscan.io/address/0x5660b9517bfa31842764873573aeb8f1e16fc463#code) mints only after that check passes; claiming is open at this block.

## Reviewer notes

### Mechanism

claim, whitelistMint and UCDwhitelistMint (lines 490-527, 227-275, 335-383) call whitelistSigned (lines 683-691), which hashes sender, tier and nonce, recovers with ECDSA and compares with WHITELIST_SIGNER (storage slot 357, an EOA at this block). breed (161-215) calls breedSigned (663-674), compared with BREED_SIGNER (slot 356, an EOA). Both keys are written only in __UUv2_init (lines 139-140), which is behind initializer and already ran (slot 0 is 1). The proxy's admin is the ProxyAdmin 0x1dac4a46…, whose owner is the EOA 0x9f621276… (178 transactions), and it can call upgrade(proxy, implementation). At the block claiming and rewards are open; breeding, presale and public sale are closed but the admin role can toggle them again. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: whitelistSigned and breedSigned only compare the recovered address (lines 663-691).
- Ruled out: a setter for BREED_SIGNER or WHITELIST_SIGNER: none in the implementation; only __UUv2_init writes them (lines 139-140), and the contract is initialized (slot 0 = 1).
- Ruled out: unused implementation: this address is the proxy users call (totalSupply 4,946 at the block); its implementation 0x5660b951… is not the row.
- Ruled out: a path closed for good: isClaimOpen() is true at the block.
- Ruled out: a direct path: the admin role can still mint by airdrop (lines 730-749) without any signature, so the team keeps a way to hand out tokens; users have none.
- Ruled out: users' own accounts with real code: claim and the mints are onlyEOA (msg.sender == tx.origin); that gate is not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
