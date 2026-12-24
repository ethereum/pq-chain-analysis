---
id: fudaoversedao-fd4a910b-fixed-signer
format: 2
title: FuDaoVerseDAO whitelist mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  name: FuDaoVerseDAO
  code: verified
  code_url: https://etherscan.io/address/0xfd4a910b94ef006a3102e204138f646b34a5648b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before reopening the presale, confirm the whitelist signer has no real code, or sell through the public
  sale instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  line: 189
  has: return signerAddress == hash.recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wlcall
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  lines:
  - 130
  - 133
  has: whitelistSigned(msg.sender, nonce, signature),
  says: whitelistMint requires a valid signer signature
  for:
  - evidence-1
  - what
- id: decl
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  line: 40
  has: address private signerAddress;
  says: the signer is a private stored address with no getter or setter
  for:
  - evidence-2
  - what
- id: setonce
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  lines:
  - 48
  - 58
  has: signerAddress = _signerAddress;
  says: the constructor writes the signer; it is the only assignment in the source
  for:
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  slot: 17
  is: '0x0000000000000000000000001ea9c44c6894cae5579dda8d6b1ca34f451a02bf'
  says: signerAddress at the block
  for:
  - evidence-3
  - what
- id: signercode
  code: '0x1ea9c44c6894cae5579dda8d6b1ca34f451a02bf'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-3
  - what
- id: presale
  call: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  fn: presaleOpen()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - evidence-2
  - justification
  - what
- id: setpresale
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  lines:
  - 195
  - 197
  has: function setPresale(bool _state) public onlyOwner {
  says: the owner can open or close the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpublic
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  lines:
  - 202
  - 204
  has: function setPublicSale(bool _state) public onlyOwner {
  says: the owner can open the public sale
  for:
  - action
- id: publicmint
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: contracts/FuDaoVerseDAO.sol
  lines:
  - 91
  - 93
  has: 'require(publicSaleOpen, "FudaoverseDAO: Public Sale is not open");'
  says: publicMint needs no signature, only the public sale open
  for:
  - action
- id: owner
  call: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  fn: owner()(address)
  is: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  fn: tokenSupply()(uint256)
  is: 280
  says: 280 tokens minted at the block
  for:
  - what
- id: max
  call: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  fn: maxSupply()(uint256)
  is: 888
  says: the cap is 888 tokens
  for:
  - what
- id: ownernonce
  nonce: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
  min: 53
  says: the owner has sent 53 transactions
  for:
  - action
  - justification
  - what
- id: who-sends
  source: '0xfd4a910b94ef006a3102e204138f646b34a5648b'
  file: 'contracts/FuDaoVerseDAO.sol'
  line: 149
  has: '_safeMint(msg.sender, tokenSupply.current());'
  says: 'whitelistMint gives the result to its sender, who brings the signature'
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
- who: r-fd4a910b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FuDaoVerseDAO NFT: whitelistMint accepts only an ECDSA signature recovering to signerAddress (slot
    17), written only in the constructor, in a contract that is not upgradeable: moved to fixed-signer, PQ-17, INFORMATIONAL.
    The old row named the owner as the key; it is a separate account without code. Presale and public sale are off
    at the block (280 of 888 minted); the live owner can reopen the presale with setPresale or sell through the
    public sale, which needs no signature. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint requires ECDSA recovery of signerAddress (FuDaoVerseDAO.sol:130-133,189), written only in the constructor (:56); setPresale (:195) lets the live owner reopen the closed presale"
  claims: "e3183fc3ea00304f6cf66717a21676be977aaff869b0673217c482e9581d3bfa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2a5680bc17efc309979b69779b1241f9f5cf9a9e102f427b674e75d392a61624"
related: []
---

## What happens

Whitelisted buyers mint only with an ECDSA signature from one signer set at deployment; no function changes it. The presale is closed, with 280 of 888 tokens minted, but the owner can reopen it. If that signer's account takes real code, whitelist mints fail. Minters can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xfd4a910b94ef006a3102e204138f646b34a5648b#code) recovers the whitelist signature with ECDSA and requires the stored signer.
- The signer is [written only in the constructor](https://etherscan.io/address/0xfd4a910b94ef006a3102e204138f646b34a5648b#code); the owner can reopen the closed presale with setPresale.
- The signer at the block is [0x1ea9…02bf](https://etherscan.io/address/0x1ea9c44c6894cae5579dda8d6b1ca34f451a02bf), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (lines 121-151) requires the contract not paused, marks the nonce used, then requires whitelistSigned(msg.sender, nonce, signature), then presaleOpen, the 888 cap, the price and one mint per wallet. whitelistSigned (lines 183-190) hashes the sender and nonce and compares the ECDSA-recovered address with signerAddress. signerAddress (line 40, storage slot 17) is written only in the constructor (line 56); no other function writes it and the contract is not a proxy. At block 26,438,999: signerAddress is 0x1ea9c44c6894cae5579dda8d6b1ca34f451a02bf, an account with no code and nonce 0; presaleOpen and publicSaleOpen are false, paused is false; tokenSupply is 280 of maxSupply 888. The owner 0x0299e52d3bc9ed7a43339361be9e8480de618ecc, an account without code that has sent 53 transactions, can call setPresale or setPublicSale. publicMint needs no signature but needs the public sale open. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier note that the trusted key is the owner: the code compares the recovered address with signerAddress, a separate stored address, not owner() (line 189; slot 17 differs from owner).
- Ruled out: a way to replace the signer: no function other than the constructor writes signerAddress, and the contract is not upgradeable, so rotating before migrating is not possible here.
- Ruled out: an ERC-1271 path for a signer with code: whitelistSigned has none (lines 183-190).
- Ruled out: a path closed for good: the presale is off, but the owner is a live account and setPresale reopens it; 608 tokens remain under the cap.
- Ruled out: a direct path for the same act: publicMint mints without a signature, but only while the owner keeps the public sale open; it is not the whitelist act itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
