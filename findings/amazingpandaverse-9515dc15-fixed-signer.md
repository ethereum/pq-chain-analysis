---
id: amazingpandaverse-9515dc15-fixed-signer
format: 2
title: Pandaverse presale key cannot be replaced; keep its account free of real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  name: AmazingPandaverse
  code: verified
  code_url: https://etherscan.io/address/0x9515dc155712c39d9959bcf4bc6e0adf77577767#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb64700694f70c80c1149c2c53869517c72af20a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while the presale may reopen; adminMint needs no signature.
evidence_level: source
checks:
- id: recover
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 135
  has: recover(signature)
  says: buyPresale recovers the signer of the buyer's limit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 137
  has: signer == whitelistSigner
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 46
  has: address whitelistSigner = 0xDf174521DfF3677F8d19F1279F778a1F794c6B2c;
  says: the whitelist signer is a storage variable set at deployment
  for:
  - notes
- id: slot
  storage: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  slot: '0xd'
  is: '0x000000000000000000000000df174521dff3677f8d19f1279f778a1f794c6b2c'
  says: the stored whitelist signer at the block is 0xdf17...6b2c
  for:
  - what
- id: nosetter
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  lines:
  - 223
  - 251
  has: // OWNER METHODS
  says: the owner methods (setBaseURI, setSaleInfo, withdraw, withdrawOtherTokens) include no function that writes
    the signer
  for:
  - justification
  - what
- id: signercode
  code: '0xdf174521dff3677f8d19f1279f778a1f794c6b2c'
  is: empty
  says: the whitelist signer's account has no code at the block
  for:
  - action
  - what
- id: presale
  call: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: price
  call: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  fn: publicPrice()(uint256)
  is: '0'
  says: the public price is 0, so the public sale is closed too
  for:
  - evidence-2
- id: setsale
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 231
  has: function setSaleInfo(bool presaleActive_, uint256 publicPrice_) public onlyOwner {
  says: the owner can switch the presale on again
  for:
  - what
- id: owner
  call: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  fn: owner()(address)
  is: '0xDb64700694f70C80c1149C2c53869517C72Af20a'
  says: the owner is 0xdb64...f20a
  for:
  - what
- id: adminmint
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  lines:
  - 171
  - 193
  has: function adminMint(address to, uint16 numberOfTokens) public payable {
  says: adminMint mints for the owner or a capped allowlisted caller without any signature
  for:
  - action
  - justification
- id: backend
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 107
  has: cryptoPNDV website backend
  says: the code's comment says the whitelist signing is done off chain by the project's website backend
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: withdraw
  source: '0x9515dc155712c39d9959bcf4bc6e0adf77577767'
  file: AmazingPandaverse.sol
  line: 238
  has: function withdraw(address payable to, uint256 amount) external onlyOwner {
  says: the owner-only withdraw sends the ETH out
  for:
  - notes
- id: "who-sends"
  source: "0x9515dc155712c39d9959bcf4bc6e0adf77577767"
  file: "AmazingPandaverse.sol"
  line: 134
  has: "bytes32 digest = keccak256(abi.encodePacked(TYPEHASH, msg.sender, approvedLimit));"
  says: "buyPresale acts for its sender: presale buyers send it with the signature"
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
- who: r-9515dc15, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Pandaverse presale key cannot be replaced; keep its account free of real code. The presale mints
    for a buyer when one stored whitelist key has signed the buyer''s limit. No function replaces that key; if its
    account takes real code, presale signatures fail (an EIP-7702 delegation keeps working). The presale is off
    now; the owner can switch it on. Keep the whitelist signer''s account free of real code while the presale may
    reopen; adminMint needs no signature. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.
    Reader (overnight rule): whose set to null (no check shows whose money it is).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale buyers bring the key's signature and lose the presale mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "abe617f7daae9ce208a66ef847a5764eece6de9d349353721ada203fbb4ef05c"
related: []
---

## What happens

The presale mints for a buyer when one stored whitelist key has signed the buyer's limit. No function replaces that key; if its account takes real code, presale signatures fail. Presale buyers cannot make it vouch; a 7702 delegation still works. The presale is off now; the owner can switch it on.

## Evidence

- [buyPresale](https://etherscan.io/address/0x9515dc155712c39d9959bcf4bc6e0adf77577767#code) recovers the signature and requires the result to equal the stored whitelist signer.
- The [presale flag](https://etherscan.io/address/0x9515dc155712c39d9959bcf4bc6e0adf77577767#readContract) is false and the public price is 0 at the block.

## Reviewer notes

### Mechanism

buyPresale (AmazingPandaverse.sol, lines 111-148) requires presaleActive, hashes TYPEHASH, msg.sender and approvedLimit, recovers the signer with ECDSA (line 135) and requires it to equal whitelistSigner (line 137). whitelistSigner is a storage variable set at line 46 and read only in buyPresale; the verified source has no function that writes it, and the contract is not a proxy. The owner (an EOA) can reopen the presale with setSaleInfo (line 231). No ERC-1271 path. adminMint (owner, or capped allowlist with payment) and buyPublic (needs publicPrice > 0) do not use the signature. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: buyPresale has no code-size branch or second path (lines 111-148).
- Ruled out: A setter: whitelistSigner appears only at lines 46, 106, 120 and 137 of the source; no function writes it, and the code is not upgradeable (no proxy).
- Ruled out: Direct path: adminMint (lines 171-193) and buyPublic (lines 153-169) mint without the signature.
- Ruled out: Fails by itself: no transaction at this address used the signature in its last 90 days (2 calls, no recoveries); real recoveries of the signer date from blocks 14.83M (2022).
- Ruled out: Held value: the contract holds 0 ETH and no priced token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
