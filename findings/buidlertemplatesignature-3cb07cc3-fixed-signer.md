---
id: buidlertemplatesignature-3cb07cc3-fixed-signer
format: 2
title: Mint trusts one fixed key; it stops counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  name: BuidlerTemplateSignature
  code: verified
  code_url: https://etherscan.io/address/0x3cb07cc3a2aedd4950054af33e4d969c18f9a818#code
  copies: 1
  upgradeable: 'no'
  admin: '0x224ba4c5d588dd1b96f2f32858c8564af909dc87'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: recover
  source: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  file: contracts/PRD_WLH_BLDTEST.sol
  line: 99
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  file: contracts/PRD_WLH_BLDTEST.sol
  line: 90
  has: address private signerAddress = 0xaa030cCA457Ee250341ea24853693BBeA845D91E;
  says: the signer key is set in the code at its declaration
  for:
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  slot: '0x20'
  is: '0xaa030cca457ee250341ea24853693bbea845d91e'
  says: storage slot 32 holds the signer address
  for:
  - evidence-2
  - justification
  - what
- id: signer-empty
  code: '0xaa030cca457ee250341ea24853693bbea845d91e'
  is: empty
  says: the signer is a plain account with no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xaa030cca457ee250341ea24853693bbea845d91e'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: holders-closed
  call: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  fn: isOpenHolders()(bool)
  is: false
  says: the holders sale switch is off
  for:
  - what
- id: white-closed
  call: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  fn: isOpenWhite()(bool)
  is: false
  says: the whitelist sale switch is off
  for:
  - what
- id: white-end
  call: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  fn: dtCloseWhiteList()(uint256)
  is: 1677344400
  says: the timed whitelist window ended in February 2023
  for:
  - what
- id: free
  source: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  file: contracts/PRD_WLH_BLDTEST.sol
  lines:
  - 267
  - 268
  has: function freeClaimMint(uint256 _amount, uint quota, bytes memory signature) external {
  says: the free claim has no sale switch and requires the signature
  for:
  - evidence-3
  - what
- id: free-count
  storage: '0x3cb07cc3a2aedd4950054af33e4d969c18f9a818'
  slot: '0xe'
  is: 372
  says: the free claim counter reads 372, below the cap of 2,580
  for:
  - evidence-3
- id: "who-sends"
  source: "0x3cb07cc3a2aedd4950054af33e4d969c18f9a818"
  file: "contracts/PRD_WLH_BLDTEST.sol"
  line: 188
  has: "require(msg.sender == tx.origin, \"You can't use other contract.\");"
  says: "mint acts for its sender: the user sends it with the signature"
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
- who: r-3cb07cc3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty although justification implies the only fix is a new deployment; minor'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Mint trusts one fixed key; it stops counting if its account takes real code. The contract mints
    NFTs to buyers who hold a signature from one ECDSA key written into its code. If that key''s account takes real
    code, its signatures stop counting; an EIP-7702 delegation keeps working. The holders and whitelist sales are
    closed; the free claim still runs on the signature alone. INFORMATIONAL PQ-17 (confirmed), moved from the old
    entry. Refuter agree.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "feddb1f957d8732fcf92027a97f3b948dca6855ac6b24e65628026312ce55af1"
related: []
---

## What happens

The contract mints NFTs to buyers who hold a signature from one ECDSA key written into its code. If that key's account takes real code, its signatures stop counting. Minters cannot make it vouch. The holders and whitelist sales are closed; the free claim still runs on the signature alone.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x3cb07cc3a2aedd4950054af33e4d969c18f9a818#code) compares the recovered address with the stored signer.
- The stored signer is [0xaa03…d91e](https://etherscan.io/address/0xaa030cca457ee250341ea24853693bbea845d91e), a plain account that has sent no transaction.
- [freeClaimMint](https://etherscan.io/address/0x3cb07cc3a2aedd4950054af33e4d969c18f9a818#code) needs only the signature; 372 of 2,580 free claims are made.

## Reviewer notes

### Mechanism

verifyAddressSigner (lines 97-100) hashes msg.sender, recovers the signer of the signature with ECDSA and compares it with signerAddress. holdersMint, whiteListMint and freeClaimMint call it. signerAddress is private and initialised in its declaration (line 90); it appears nowhere else in the source (two references: line 90 and line 99), so no function replaces it. The owner can reopen the holders and whitelist sales (openHoldersMint, openWhiteMint) but cannot change the key. The holder of the key is not shown by the source or the chain. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifyAddressSigner has none (lines 97-100).
- Ruled out: a setter for the key: signerAddress is referenced only at lines 90 and 99; Ownable adds no such function.
- Ruled out: the old claim that the owner is the signer: the signer 0xaa03...d91e is not the owner 0x224b...c87, and owner functions do not touch the key.
- Ruled out: a direct path without a signature: mint, holdersMint, whiteListMint and freeClaimMint all need the signature except the public sale, which is closed by its flag and end date.
- Ruled out: a fault that breaks with nobody migrating: no gas amount is fixed and no call to the precompile is made outside ECDSA.recover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
