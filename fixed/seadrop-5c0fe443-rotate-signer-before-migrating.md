---
id: seadrop-5c0fe443-rotate-signer-before-migrating
format: 2
title: SeaDrop mint signer must be rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops matching; updateSigner stores a replacement.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  name: SeaDrop
  code: verified
  code_url: https://etherscan.io/address/0x5c0fe44391ee35856a5de861dfd340197d252624#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55643218687cb2cddf13954eb34d6fde02ca4d81'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the token's signer with updateSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 50
  has: contract SeaDrop is ISeaDrop
  says: the contract is named SeaDrop
  for:
  - name
- id: hdr
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 870
  has: function _checkWhitelistAddress(
  says: the function that checks a mint signature
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 872
  has: if (msgHash.recover(signature) != _signers[token]) {
  says: the recovered address is compared with the signer stored for the token
  for:
  - evidence-1
  - justification
  - what
- id: wl-call
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 309
  has: _checkWhitelistAddress(signature, nftContract, nftRecipient, _WHITE_LIST_STAGE_INDEX);
  says: the whitelist mint calls that check
  for:
  - what
- id: pd-call
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 252
  has: _checkWhitelistAddress(signature, nftContract, nftRecipient, _PRIVATE_DROP_STAGE_INDEX);
  says: the private mint calls that check
  for:
  - what
- id: wl-win
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 304
  has: _checkActive(whiteList.startTime, whiteList.endTime);
  says: the whitelist mint checks its start and end time when its start mode is 0
  for:
  - what
- id: pd-win
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 247
  has: _checkActive(privateDrop.startTime, privateDrop.endTime);
  says: the private mint checks its start and end time when its start mode is 0
  for:
  - what
- id: win-body
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 381
  has: _cast(block.timestamp > endTime) ==
  says: the window check reverts when the block time is after the end time
  for:
  - what
- id: set-hdr
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 793
  has: function updateSigner(address signer)
  says: SeaDrop stores a signer for a token
  for:
  - action
  - evidence-2
  - justification
- id: set-store
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/SeaDrop.sol
  line: 802
  has: _signers[msg.sender] = signer;
  says: the signer is stored for the calling contract
  for:
  - action
  - evidence-2
  - justification
- id: tk-hdr
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/ERC721SeaDrop.sol
  line: 329
  has: function updateSigner(
  says: the token's own updateSigner
  for:
  - action
- id: tk-guard
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/ERC721SeaDrop.sol
  line: 334
  has: _onlyOwnerOrSelf();
  says: the token's updateSigner starts with an owner check
  for:
  - action
- id: tk-body
  source: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  file: src/ERC721ContractMetadata.sol
  line: 54
  has: _cast(msg.sender == owner()) | _cast(msg.sender == address(this)) ==
  says: the owner check compares the caller with owner()
  for:
  - action
- id: signer
  call: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  fn: getSigner(address)(address)
  args:
  - '0xb224bd54c82d774953f8b8e48777105008c58ff5'
  is: '0xd02c4318e567207d84497e2a92546ff1604f2510'
  says: the signer stored for the token
  for:
  - what
- id: signer-code
  code: '0xd02c4318e567207d84497e2a92546ff1604f2510'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xd02c4318e567207d84497e2a92546ff1604f2510'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: wl-read
  call: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  data: '0x9dfe9d68000000000000000000000000b224bd54c82d774953f8b8e48777105008c58ff5'
  is: '0x00000000000000000000000000000000000000000000000000000000649be88000000000000000000000000000000000000000000000000000000000649d39c40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008'
  says: 'the whitelist window of the token: start, end, 1, 45, start mode 0, 8 minted'
  for:
  - what
- id: pd-read
  call: '0x5c0fe44391ee35856a5de861dfd340197d252624'
  data: '0x9d7a0520000000000000000000000000b224bd54c82d774953f8b8e48777105008c58ff5'
  is: '0x00000000000000000000000000000000000000000000000000000000649d3a0000000000000000000000000000000000000000000000000000000000649e8b440000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000470de4df8200000000000000000000000000000000000000000000000000000000000000000012'
  says: 'the private window of the token: start, end, 1, 335, start mode 0, price, 18 minted'
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5c0fe443, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the card does not name the token whose signer it reads'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer whose account takes real code stops matching; updateSigner stores
    a replacement.; the refuter was agree, with these remarks the reader accepted as wording or stated limits: wording:
    the card does not name the token whose signer it reads.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: cmp/hdr (recover != _signers[token]), set-hdr/set-store (updateSigner stores for caller), tk-guard/tk-body (owner-only), signer/signer-code/signer-nonce (no code, nonce 0), wl-read/pd-read/now (end times 0x649d39c4 and 0x649e8b44 are before 1794969479; start mode 0 maps to _checkActive at lines 247/304, which win-body shows reverts after end)."
  claims: "e8052fff57787f68b8224d713441491c8dd3cda79d41a743f6bf3f695ee63fd0"
related: []
---

## What happens

SeaDrop recovers a mint signature with ECDSA and requires the recovered address to equal the signer stored for the token. The stored signer reads an address with no code that has sent no transaction. The whitelist and private drop windows both read end times before the block time.

## Evidence

- [_checkWhitelistAddress](https://etherscan.io/address/0x5c0fe44391ee35856a5de861dfd340197d252624#code) compares the recovered address with the signer stored for the token.
- [updateSigner](https://etherscan.io/address/0x5c0fe44391ee35856a5de861dfd340197d252624#code) stores the signer for the calling token contract.

## Reviewer notes

### Mechanism

cmp compares the recovered address with the stored signer; wl-call and pd-call show both signed mints reach it. wl-win, pd-win and win-body show each mint checks its time window first; wl-read and pd-read give the end times and now the block time. set-store stores the signer for the caller; tk-hdr, tk-guard and tk-body show the token's updateSigner starts with an owner check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: cmp recovers and compares an address, nothing asks the signer account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
