---
id: spaceconvicts-50c5e478-fixed-signer
format: 2
title: NFT whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  name: SpaceConvicts
  code: verified
  code_url: https://etherscan.io/address/0x50c5e47859a589d9ff7a88f2193cee175a4a16e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8cd0671210f4cda6daf7b16ea6be9b05bc24d17'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Run any whitelist sale before the signer's account moves to real code; after that, sell through the public
  mint.
evidence_level: source
checks:
- id: recover
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  line: 1740
  has: if (ecrecover(msgh, v, r, s) != conf.whitelister){return false;}
  says: the signature is recovered with ecrecover and compared with the stored whitelister; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: setwl
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  line: 1478
  has: '// whitelister: the address that signs the whitelisted transactions'
  says: the constructor sets the whitelister, the address that signs the whitelisted mints
  for:
  - what
- id: mintwl
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  line: 1590
  has: isWhitelisted(collector, msgh, v, r, s),
  says: mintWhitelist requires isWhitelisted to pass
  for:
  - what
- id: pubmint
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  lines:
  - 1526
  - 1528
  has: require(!conf.whitelistEnabled, "Whitelist sale only");
  says: mint needs minting enabled and the whitelist off, and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: togglemint
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  line: 1625
  has: function toggleMintEnabled() public onlyOwner {
  says: the owner switches minting on or off
  for:
  - action
  - evidence-2
  - justification
  - what
- id: togglewl
  source: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  file: SpaceConvicts.sol
  line: 1732
  has: function toggleWhitelistEnabled() public onlyOwner {
  says: the owner switches the whitelist on or off
  for:
  - action
- id: storewl
  storage: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  slot: '0x13'
  is: '0xdbcadd59b8387b1279712967fc93e4d5b2ad5b3a'
  says: the stored whitelister at the block is the constructor's address
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xdbcadd59b8387b1279712967fc93e4d5b2ad5b3a'
  is: empty
  says: the whitelister's account has no code at the block
  for:
  - justification
  - what
- id: mintoff
  call: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  fn: getMintEnabled()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: wloff
  call: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  fn: getWhitelistEnabled()(bool)
  is: false
  says: the whitelist is switched off at the block
  for:
  - what
- id: owner
  call: '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  fn: owner()(address)
  is: '0xb8cd0671210f4cda6daf7b16ea6be9b05bc24d17'
  says: the owner who can switch minting and the whitelist
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50c5e47859a589d9ff7a88f2193cee175a4a16e3'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: "who-sends"
  source: "0x50c5e47859a589d9ff7a88f2193cee175a4a16e3"
  file: "SpaceConvicts.sol"
  line: 1596
  has: "_safeMint(msg.sender, supply++);"
  says: "mintWhitelist acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-50c5e478, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT whitelist mint stops if its signer''s account takes real code. SpaceConvicts sells NFTs; whitelist
    buyers mint with a signature from one address set in the constructor. If that account moves to real code, whitelist
    mints stop; an EIP-7702 delegation keeps working. Minting is switched off now; the owner can turn on the public
    mint instead. Run any whitelist sale before the signer''s account moves to real code; after that, sell through
    the public INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlisted buyers bring the key's signature and lose the whitelist mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "2d7ce024ba412f73c4d2657f494653600218c251577c7a6515e08100c377100e"
related: []
---

## What happens

SpaceConvicts sells NFTs; whitelist buyers mint with a signature from one address set in the constructor. If that account moves to real code, whitelist mints stop. Allowlisted buyers cannot make it vouch. Minting is switched off now; the owner can turn on the public mint instead.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x50c5e47859a589d9ff7a88f2193cee175a4a16e3#code) passes only if ecrecover returns the stored whitelister.
- The same [source](https://etherscan.io/address/0x50c5e47859a589d9ff7a88f2193cee175a4a16e3#code) lets the owner switch minting on and open `mint` to everyone.

## Reviewer notes

### Mechanism

mintWhitelist (lines 1569-1600) needs whitelistEnabled and mintEnabled, then isWhitelisted (1737-1742) which requires ecrecover(msgh, v, r, s) to equal conf.whitelister. conf.whitelister is written in the constructor (line 1478) and the signer sits in storage slot 19 at the block; the source has no other write to it (grep: declaration, constructor, the one comparison). The only other address the code names is the owner (Ownable, slot 10), which never signs; the old note placed the key at the owner, which is wrong. mint (1526-1554) needs mintEnabled and no whitelist, no signature. Both flags are false at the block; the owner (an EOA, nonce 56) toggles each (1625, 1732). Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: isWhitelisted calls ecrecover only (lines 1737-1742).
- Ruled out: Key unset: slot 19 holds the whitelister at the block; the account has no code and nonce 0.
- Ruled out: A direct path: mint (line 1526) needs no signature but only the owner can switch minting on, so the whitelist-only sale is what the change would end.
- Ruled out: Closed for good: the owner is a live EOA and can toggle both flags.
- Ruled out: Replays and the last 90 days: the one call in that window has selector 0xa22cb465 (setApprovalForAll), no recovery; none is cited. A 2022 recovery of the whitelister in the study tables is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
