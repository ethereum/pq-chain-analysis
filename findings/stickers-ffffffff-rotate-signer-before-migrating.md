---
id: stickers-ffffffff-rotate-signer-before-migrating
format: 2
title: Stickers' signed mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffffffffb9059a7285849bafddf324e2c308c164'
  name: Stickers
  code: verified
  code_url: https://etherscan.io/address/0xffffffffb9059a7285849bafddf324e2c308c164#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 95
impact: liveness
action: Replace the signer key with setSigner before the signer's account takes real code, and reopen minting only
  then.
evidence_level: source
checks:
- id: recover
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  lines:
  - 42
  - 43
  has: ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(msg.sender, round, tokens, amounts)), signature);
  says: mint recovers the signature over the caller, round, ids and amounts with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  line: 44
  has: if (recovered != signer) revert InvalidSignature();
  says: mint reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  lines:
  - 63
  - 65
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: signer()(address)
  is: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  says: the stored signer key at the block
  for:
  - evidence-3
  - what
- id: signercode
  code: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: signernonce
  nonce: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: signerthen
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: signer()(address)
  is: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  at: 17936288
  says: the same signer key when the mint below was made
  for:
  - evidence-3
- id: owner
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: owner()(address)
  is: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  says: the owner that can replace the signer and reopen minting
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: 186
  says: the owner has sent 186 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  line: 40
  has: if (block.timestamp > mintEnd) revert MintClosed();
  says: mint reverts once the block time is past mintEnd
  for:
  - action
  - what
- id: mintend
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: mintEnd()(uint256)
  is: 1723792067
  says: mintEnd is 16 August 2024
  for:
  - what
- id: blocktime
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time, 18 November 2026, is after mintEnd
  for:
  - what
- id: mintclosed
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: mint(uint256[],uint256[],uint16,bytes)
  args:
  - - 1
  - - 1
  - 0
  - '0x1234'
  reverts_with: '0x589ed34b'
  says: mint reverts with MintClosed at the block
  for:
  - what
- id: setmintend
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  lines:
  - 67
  - 69
  has: function setMintEnd(uint256 _mintEnd) public onlyOwner {
  says: the owner can set a new mint end and reopen minting
  for:
  - action
  - what
- id: minted
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  line: 41
  has: if (_hasMinted[packedRecipientAndRound]) revert MintedAlready();
  says: one mint per caller and round
  for:
  - notes
- id: adminmint
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: src/Fundrop/stickers/Stickers.sol
  line: 49
  has: function adminMint(address to, uint256[] calldata tokens, uint256[] calldata amounts) public onlyOwner {
  says: the owner can mint without a signature
  for:
  - what
- id: gas
  source: '0xffffffffb9059a7285849bafddf324e2c308c164'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 276
  - 284
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery passes the gas left to the precompile
  for:
  - notes
- id: mintsels
  selector: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: mint(uint256[],uint256[],uint16,bytes)
  says: the deployed code has the mint function
  for:
  - evidence-1
- id: setsel
  selector: '0xffffffffb9059a7285849bafddf324e2c308c164'
  fn: setSigner(address)
  says: the deployed code has the setSigner function
  for:
  - evidence-2
- id: minttx
  tx: '0xbad1858081815afb8298271cf43f5e07b955f80ddaea85d8b2b8d47d8a067868'
  to: '0xffffffffb9059a7285849bafddf324e2c308c164'
  ok: true
  says: a mint call to this address succeeded
  for:
  - evidence-3
- id: mintworks
  call: '0xffffffffb9059a7285849bafddf324e2c308c164'
  data: '0x525b6ba0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d49ff1a659cfaf41531e05e5290bd8a3cc6b9fc35bea19eb5c37823a82be602e216486e7ab2a094c75442efe87ad4e963601c80263f7499c041bc5968e1a39d51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf3a45ee798fc560ce080d143d12312185f84aa72'
  at: 17936287
  is: 0x
  says: the same mint call succeeds one block before the transaction
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffffffff, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Stickers'' public mint recovers a signature with Solady ECDSA and requires the stored signer
    (0xf0000e2a, no code, nonce 0), which setSigner (onlyOwner) replaces; the owner is a live EOA (nonce 186). The
    mint is dormant, not closed: mintEnd is 2024-08-16 and a mint reverts MintClosed, but setMintEnd is onlyOwner;
    adminMint is the owner''s own path, not a user signature bypass. Re-rated LOW to INFORMATIONAL (migration notice,
    PQ-17), confirmed from source. Refuter agreed; it re-derived the mint digest offline and checked the setter,
    owner, pause and no-1271. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers with Solady ECDSA and requires the stored signer, which a live owner can replace with setSigner; the mint is closed and the owner can reopen it; no ERC-1271; adminMint is onlyOwner"
  claims: "52f1a0b702932e4f6a5526392be30856cc88dba4feb3aa21d4c5220eb91934b0"
related: []
---

## What happens

This ERC-1155 collection's public mint takes a signature from one stored signer key; the owner can also mint without one. Minting closed in August 2024, but the owner can reopen it. If the signer's account has real code, every signed mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xffffffffb9059a7285849bafddf324e2c308c164#code) recovers a signature over the caller, round, token ids and amounts, and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0xffffffffb9059a7285849bafddf324e2c308c164#code) lets the owner, an account with 186 transactions sent, replace the key.
- [A mint](https://etherscan.io/tx/0xbad1858081815afb8298271cf43f5e07b955f80ddaea85d8b2b8d47d8a067868) with such a signature succeeded in August 2023.

## Reviewer notes

### Mechanism

mint (Stickers.sol lines 35-47) reverts MintClosed once block.timestamp > mintEnd (line 40), reverts MintedAlready for a second mint by the same caller in the same round (line 41), recovers keccak256(abi.encodePacked(msg.sender, round, tokens, amounts)) with Solady tryRecoverCalldata (lines 42-43) and reverts InvalidSignature unless the recovered address equals the stored signer (line 44), then batch-mints to the caller. Solady passes gas() to the precompile (ECDSA.sol lines 276-284), so no fixed gas amount breaks. setSigner (lines 63-65) and setMintEnd (lines 67-69) are onlyOwner; adminMint (line 49) lets the owner mint without a signature. At block 26,438,999 signer is 0xf0000e2a7aa452963272e7f934587e47bf2bab27, an account without code that has never sent a transaction; owner is 0x56d7303fb0d0781c2fbef962d7f9461bf416916f, an account without code with nonce 186; mintEnd is 1723792067 (2024-08-16) and the block time is 1794969479, so mint reverts MintClosed until the owner sets a new mint end. The signer is the same at block 17,936,288, and the mint call of the transaction below succeeds at block 17,936,287.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint compares the recovered address with the stored signer only (lines 42-44).
- Ruled out: a fixed gas amount: Solady's tryRecoverCalldata passes gas() to the precompile (ECDSA.sol lines 276-284).
- Ruled out: a path closed for good: minting is closed by mintEnd, but the owner is a live account without code (nonce 186) and setMintEnd is onlyOwner.
- Ruled out: an unset or dead key: signer is non-zero, has no code and has never sent a transaction.
- Ruled out: a direct mint that makes the signed one redundant: adminMint (line 49) is onlyOwner, so only the owner mints without a signature; the public mint needs the signer.
- Ruled out: a rated issue: no replay of this family is in the study's record, and no real transaction fails under EIP-8151 alone.
- Ruled out: recent use: the dossier lists 95 calls in the 90 days to the block; its trace of the three latest shows no recovery here (an approval and two other calls), so the last recorded use is the 116,170 recoveries the study records from blocks 17,936,288 to 20,453,460, all returning the current signer.
- Ruled out: holdings: the scaffold reads no ETH and no priced tokens; other tokens were not read, so the card says nothing about what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
