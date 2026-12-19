---
id: gmstudioplasticity-4150c6dd-rotate-signer-before-migrating
format: 2
title: Plasticity signed mint needs a new signer before its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mint is closed now; it breaks only if the signer moves to real code, and the owner can replace
  that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  name: GmStudioPlasticity
  project: gmdao
  code: verified
  code_url: https://etherscan.io/address/0x4150c6dd6b6a17fe533f77802e33fd3e321032a2#code
  copies: 2
  family: cf951e14418d128cb4734d5d3e47ff27
  upgradeable: 'no'
  admin: '0xedb7c032fef116163214fcdb6ca481e94794b187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with changeSigners before its account moves to real code and before reopening signed
  mints.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: a signature counts only if its ECDSA-recovered address is in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  file: contracts/collections/Plasticity/Plasticity.sol
  line: 202
  has: _signers.requireValidSignature(message, signature);
  says: mintSigned requires a valid signature from the signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  file: contracts/collections/Plasticity/Plasticity.sol
  lines:
  - 300
  - 310
  has: _signers.remove(delSigners[idx]);
  says: changeSigners, onlyOwner, removes and adds signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcfg
  source: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  file: contracts/collections/Plasticity/Plasticity.sol
  line: 137
  has: function setMintConfig(MintConfig calldata config) external onlyOwner {
  says: the owner sets the mint window
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  fn: owner()(address)
  is: '0xedb7c032fef116163214fcdb6ca481e94794b187'
  says: the owner that can change signers and the mint window
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0xedb7c032fef116163214fcdb6ca481e94794b187'
  is: 258
  says: the owner account has sent 258 transactions, so it is live
  for:
  - notes
- id: window
  call: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  fn: mintConfig()(uint64,uint64,uint64)
  is:
  - 0
  - 0
  - 0
  says: the mint window is unset, so signed and public mints revert
  for:
  - evidence-2
  - justification
  - what
- id: remaining
  storage: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  slot: 9
  is: '0x0000000000000000000000000000000000000000000000010000022b00000001'
  says: 'totalSupply 1, 555 signed mints remaining, reserve minted: no signed mint has been sold'
  for:
  - what
- id: signers
  call: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  fn: getSigners()(address[])
  is:
  - '0x891824930aab081ece0feb239cdf893294a49a24'
  says: one signer is stored
  for:
  - notes
- id: no1271
  bytecode: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271s
  bytecode: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - notes
- id: team
  source: '0x4150c6dd6b6a17fe533f77802e33fd3e321032a2'
  file: contracts/collections/Plasticity/Plasticity.sol
  line: 2
  has: // Copyright (c) 2022 gmDAO
  says: the verified source names gmDAO as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4150c6dd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: gmDAO Plasticity: the signed mint accepts only an ECDSA signature from one stored signer (no ERC-1271);
    the owner, a live account, can replace it with changeSigners and reopen the dormant mint with setMintConfig.
    Project gmdao from the verified source''s copyright line (source check for project). PQ-17, INFORMATIONAL. Kept;
    the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureChecker.sol:78 checks ECDSA recovery against the stored set; changeSigners and setMintConfig are onlyOwner (live owner, nonce 258); window read as all zero"
  claims: "7429875c3416bc4c871b279fbc6144b9990975f50da3330f609b1fa3ade587e3"
related: []
---

## What happens

This NFT sells signed mints only on an ECDSA signature from a stored signer key, which the owner can replace. If that key's account takes real code, signed mints are refused; an EIP-7702 delegation keeps working. The mint window is unset and no signed mint was sold; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x4150c6dd6b6a17fe533f77802e33fd3e321032a2#code) recovers each mint signature with ECDSA and accepts it only if the signer is in the stored set.
- The [owner](https://etherscan.io/address/0xedb7c032fef116163214fcdb6ca481e94794b187) can swap signers with changeSigners and set the mint window with setMintConfig; the window is all zero now.

## Reviewer notes

### Mechanism

mintSigned (Plasticity.sol, lines 183-208) builds an eth-signed message from to, numMax and nonce and calls _signers.requireValidSignature (line 202). SignatureChecker.validSignature (line 78) returns signers.contains(ECDSA.recover(message, signature)); there is no ERC-1271 branch. The stored set is changed only by changeSigners (lines 300-310, onlyOwner). mintSigned is gated by onlyDuringSignedMintingPeriod (lines 144-151), which reverts when block.timestamp is outside [signedMintOpeningTimestamp, publicMintOpeningTimestamp]; mintConfig is all zero at the block, so both signed and public mints revert. setMintConfig (lines 137-139, onlyOwner) can reopen it. At the block the owner is an account without code with nonce 258; the single signer 0x8918...9a24 has no code and nonce 0. Slot 9 shows totalSupply 1, numSignedMintsRemaining 555 and reserveMinted set: only the reserve token exists, held by the owner. Payments go straight to the payment splitter, so the contract holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: validSignature only compares the ECDSA-recovered address (SignatureChecker.sol line 78), and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a path closed for good: the mint window is unset, but setMintConfig is onlyOwner and the owner is a live account (nonce 258), so it can be reopened.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA.recover with all gas forwarded, and the dossier lists no replay or recovery for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
