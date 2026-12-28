---
id: metaverseplayers-5125d5e5-fixed-signer
format: 2
title: Signed mint compares the recovered address with a constant
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  name: MetaversePlayers
  code: verified
  code_url: https://etherscan.io/address/0x5125d5e55ff1f1e378c7d83db305b86719114b3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the allowlist signer's account plain, or don't reopen the allowlist sale once it takes real code."
evidence_level: source
checks:
- id: name
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 34
  has: contract MetaversePlayers is ERC721Enum, Ownable, ReentrancyGuard {
  says: contract name
  for:
  - name
- id: hdr-mint
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 156
  has: function allowlistMintNFT(uint256 numberOfNfts, bytes memory signature) public payable nonReentrant {
  says: header of the signed mint function
  for:
  - what
- id: calls-check
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 158
  has: require(isAllowlisted(msg.sender, signature), "Address not allowlisted");
  says: the signed mint requires isAllowlisted to return true
  for:
  - what
- id: hdr-isallow
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 114
  has: function isAllowlisted(address user, bytes memory signature) public pure returns (bool) {
  says: header of isAllowlisted
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 117
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: the recovered address is compared with ALLOWLIST_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 122
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner returns the ecrecover result
  for:
  - what
- id: decl
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 53
  has: address public constant ALLOWLIST_SIGNER = 0x303B711240cF0C4ec9903DF6410B904E0f8E67e9;
  says: ALLOWLIST_SIGNER is declared as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
  - action
- id: signer-read
  call: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  fn: ALLOWLIST_SIGNER()(address)
  args: []
  is: '0x303B711240cF0C4ec9903DF6410B904E0f8E67e9'
  says: the constant reads the address
  for:
  - what
- id: signer-code
  code: '0x303b711240cf0c4ec9903df6410b904e0f8e67e9'
  is: empty
  says: the constant's address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x303b711240cf0c4ec9903df6410b904e0f8e67e9'
  is: 0
  says: the constant's address has sent no transaction
  for:
  - what
- id: decl-paused
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 49
  has: bool public salePaused = false;
  says: salePaused is a public flag
  for:
  - what
- id: pause-req
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 157
  has: require(!salePaused, "Sale Paused");
  says: the signed mint requires salePaused to be false
  for:
  - what
  - action
- id: paused-read
  call: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  fn: salePaused()(bool)
  args: []
  is: 'true'
  says: salePaused reads true at the block
  for:
  - action
  - justification
  - what
- id: hdr-public
  source: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  file: MetaversePlayers.sol
  line: 137
  has: function mintNFT(uint256 numberOfNfts) public payable nonReentrant {
  says: header of the public mint that takes no signature
  for:
  - notes
- id: public-read
  call: '0x5125d5e55ff1f1e378c7d83db305b86719114b3d'
  fn: enablePublicSale()(bool)
  args: []
  is: 'false'
  says: enablePublicSale reads false at the block
  for:
  - notes
- id: "who-sends"
  source: "0x5125d5e55ff1f1e378c7d83db305b86719114b3d"
  file: "MetaversePlayers.sol"
  line: 176
  has: "_mint(msg.sender, s + i);"
  says: "allowlistMintNFT acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-0x5125d5e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is compared with a constant signer; the pause flag
    reads true at the block. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: isAllowlisted compares ecrecover with constant ALLOWLIST_SIGNER (MetaversePlayers.sol:117,53); signer has no code, nonce 0; salePaused reads true and line 157 requires false."
  claims: "b4270598e5d01559eaa2723735f1ba77172ec70ee9e711ef2e63ec837ddccf36"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "ba96b6db9c9a986c1334fe4f8fdcc8ba34fb9a888c1af50525dd19a73b43d1a9"
related: []
---

## What happens

The allowlist mint needs an ECDSA signature of ALLOWLIST_SIGNER, a constant in the code. If its account takes real code, that mint fails and allowlisted buyers can't make it vouch; an EIP-7702 delegation still works. The sale is paused at the block; the owner can reopen it.

## Evidence

- [isAllowlisted](https://etherscan.io/address/0x5125d5e55ff1f1e378c7d83db305b86719114b3d#code) compares the recovered address with the constant ALLOWLIST_SIGNER.

## Reviewer notes

### Mechanism

hdr-mint and calls-check: the signed mint requires isAllowlisted. hdr-isallow, cmp: it compares the recovered address with the constant; ecrec: the recovery is ecrecover. decl, signer-read: the constant and its value. signer-code, signer-nonce: that account has no code and sent no transaction. decl-paused, pause-req, paused-read: the pause flag the signed mint requires false reads true. hdr-public, public-read: mintNFT has no signature parameter and enablePublicSale reads false. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no setter for the signer was claimed: decl shows only that it is declared as a constant.
- Which accounts hold a signature is not on chain; the finding holds for any buyer who brings one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
