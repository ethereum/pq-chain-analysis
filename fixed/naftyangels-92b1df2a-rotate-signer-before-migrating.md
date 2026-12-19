---
id: naftyangels-92b1df2a-rotate-signer-before-migrating
format: 2
title: Nafty Angels mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the owner can replace either signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  name: NaftyAngels
  code: verified
  code_url: https://etherscan.io/address/0x92b1df2aaf4039a0639b066a74da7272124f47ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the presale or exclusive signer with setPresaleAddress or setExclusiveAddress before that signer's
  account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  line: 1479
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: validateSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  line: 1481
  has: if( _addr == signer ) {
  says: the recovered signer must equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 286
  - 288
  has: if (signer == address(0)) {
  says: the ECDSA library rejects an empty recovery
  for:
  - what
- id: exc
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1540
  - 1541
  has: exclusiveAddress,
  says: exclusiveMint checks the signature against exclusiveAddress
  for:
  - evidence-1
  - what
- id: pre
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1571
  - 1572
  has: presaleAddress,
  says: presaleMint checks the signature against presaleAddress
  for:
  - evidence-1
  - what
- id: slotpre
  storage: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  slot: '0x11'
  is: '0x0000000000000000000000004b296b40eed802e41447e79dd207eca7844ea146'
  says: presaleAddress is set to 0x4b29...a146
  for:
  - what
- id: slotexc
  storage: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  slot: '0x12'
  is: '0x00000000000000000000000006ebcdbec10ecb8731f46185af236baad620dafb'
  says: exclusiveAddress is set to 0x06eb...dafb
  for:
  - what
- id: setpre
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1709
  - 1712
  has: presaleAddress = _newAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setexc
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1714
  - 1717
  has: exclusiveAddress = _newAddress;
  says: the owner can replace the exclusive signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  fn: owner()(address)
  is: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  min: 95
  says: the owner is a key that has sent transactions
  for:
  - justification
  - what
- id: workflow
  call: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  fn: workflow()(uint8)
  is: '0'
  says: the sale is in the Before state, so neither signed mint is open
  for:
  - what
- id: setuppre
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1675
  - 1677
  has: workflow = WorkflowStatus.Presale;
  says: the owner can reopen the presale
  for:
  - what
- id: setupexc
  source: '0x92b1df2aaf4039a0639b066a74da7272124f47ba'
  file: NaftyAngels.sol
  lines:
  - 1671
  - 1673
  has: workflow = WorkflowStatus.Exclusive;
  says: the owner can reopen the exclusive mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92b1df2a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nafty Angels: exclusive and presale mints accept a signature only from their stored signer addresses;
    setPresaleAddress and setExclusiveAddress let the owner (account without code, 95 transactions) replace them.
    Both mints closed at the block (state Before), reopenable by the owner. Migration notice, PQ-17, INFORMATIONAL
    (from LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and compare show both mints require one of the two stored signers; setpre and setexc are the owner's; workflow reads both mints closed at the block"
  claims: "fdf48306afe04dae1f68d2ab482207af69ef313b4d8d19f29b38d51184399fcf"
related: []
---

## What happens

Nafty Angels opens its exclusive and presale mints only to an ECDSA signature from one of two stored signer addresses. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Both mints are closed at the block; the owner can reopen them and replace either signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0x92b1df2aaf4039a0639b066a74da7272124f47ba#code) recovers the signer with ECDSA and compares it with the stored presale or exclusive address.
- [setPresaleAddress and setExclusiveAddress](https://etherscan.io/address/0x92b1df2aaf4039a0639b066a74da7272124f47ba#code) let the owner replace either signer.

## Reviewer notes

### Mechanism

exclusiveMint (lines 1527-1561) and presaleMint (lines 1563-1597) call validateSignature (lines 1474-1486), which hashes this contract's address and msg.sender, recovers the signer with OpenZeppelin ECDSA and compares it with exclusiveAddress (slot 18, 0x06eb...dafb) or presaleAddress (slot 17, 0x4b29...a146). If the recovered account has real code, EIP-8151 makes ecrecover return nothing, and the library reverts on a zero signer (line 287). There is no ERC-1271 branch. setPresaleAddress and setExclusiveAddress (lines 1709-1717) are onlyOwner; the owner at the block is the EOA 0xe15f...ce33 with 95 transactions. workflow is Before (0) at the block, so both signed mints are closed; setUpExclusive and setUpPresale (onlyOwner) reopen them. presaleCount is 337 of MAX_PRESALE 696; exclusiveCount is 696 of MAX_EXCLUSIVE 696, which setMaxExclusive can raise.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature has none (lines 1474-1486).
- Ruled out: the path closed for good: workflow is Before at the block, but the owner is a live EOA (nonce 95) and setUpPresale or setUpExclusive reopen the signed mints.
- Ruled out: a signer already with code: both stored signer addresses have no code and nonce 0 at the block, so they are presumed live keys.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature already held by another party is checked later; the signature only gates a new mint.
- Ruled out: other mint paths: publicSaleMint needs no signature but only in the Sale state, and ownerMint, forceMint and airdrop are owner-only, so they are not a buyer's alternative while the presale runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
