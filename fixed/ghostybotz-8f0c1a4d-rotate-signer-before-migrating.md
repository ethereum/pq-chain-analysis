---
id: ghostybotz-8f0c1a4d-rotate-signer-before-migrating
format: 2
title: GhostyBOTz signed mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the admin can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  name: GHOSTYBOTZ
  code: verified
  code_url: https://etherscan.io/address/0x8f0c1a4d11216e150295714b083409bbc68fb087#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47c6ff76574ac28869aadda7c276d0cfb0193fc7'
value:
  usd: 303
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new master signer with setMasterSigConf before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  file: contracts/GHOSTYBOTZ.sol
  line: 201
  has: return ecrecover(digest, v, r, s);
  says: get_signer recovers the approval's signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  file: contracts/GHOSTYBOTZ.sol
  line: 408
  has: get_signer(m_a, _master_sig) == MASTER_SIGNER,
  says: signedMint requires the recovered address to equal the stored master signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  file: contracts/GHOSTYBOTZ.sol
  lines:
  - 237
  - 241
  has: MASTER_SIGNER = _master_signer;
  says: setMasterSigConf lets the admin role replace the master signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x47c6ff76574ac28869aadda7c276d0cfb0193fc7'
  says: the admin role is held by 0x47c6ff76574ac28869aadda7c276d0cfb0193fc7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one member
  for:
  - notes
- id: adminnonce
  nonce: '0x47c6ff76574ac28869aadda7c276d0cfb0193fc7'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: signer
  call: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  fn: get_master_signer()(address)
  from: '0x47c6ff76574ac28869aadda7c276d0cfb0193fc7'
  is: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  says: the master signer is 0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645
  for:
  - action
  - evidence-3
  - what
- id: signercode
  code: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  is: empty
  says: the master signer's account has no code at the block
  for:
  - what
- id: paused
  call: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: tx
  tx: '0x8b84bda19c6ae1842ef4b889bdd3665ef6449036a92c7832d57abe656817d82d'
  to: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  ok: true
  says: a signedMint call to this contract succeeded
  for:
  - evidence-3
- id: withdraw
  source: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  file: contracts/GHOSTYBOTZ.sol
  lines:
  - 531
  - 537
  has: address payable w_addy = payable(paymentRecipient);
  says: withdraw sends the contract's ETH to paymentRecipient
  for:
  - whose
- id: recipient
  call: '0x8f0c1a4d11216e150295714b083409bbc68fb087'
  fn: paymentRecipient()(address)
  is: '0x47c6ff76574ac28869aadda7c276d0cfb0193fc7'
  says: the payment recipient is the admin's address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f0c1a4d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks as if signed minting runs; the dossier shows signed mints only in April
    2023 (blocks 17,140,600-17,143,208) and no call in the 90 days to the block, with the public mint closed. It
    should add: signed mints have not been used since April 2023; the admin and signer could restart them. (the
    card was edited after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GHOSTYBOTZ: signedMint accepts only a signature recovering to the stored master signer, which
    the one admin (a live key) replaces with setMasterSigConf: INFORMATIONAL under PQ-17 (was LOW); whose operator.
    The refuter objected that the card does not say the signed mint is dormant; no check can back that at this node''s
    log limit, so the reader put it in the Reviewer notes (signed mints only in April 2023, per the study''s usage
    data) and left the visible text, which states nothing false.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedMint requires ecrecover == MASTER_SIGNER (GHOSTYBOTZ.sol:201,408); setMasterSigConf (237-241) lets the sole live admin, a codeless EOA with nonce 18, replace the signer"
  claims: "79cb6c91f777d14f75161fddd78273a14bb480e9b2fedde54c7fadf4a1e2d97b"
related: []
---

## What happens

This NFT collection mints tokens to a buyer who pays and shows an approval signed by one stored master signer key. If that key's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working. The admin can replace the key.

## Evidence

- [signedMint](https://etherscan.io/address/0x8f0c1a4d11216e150295714b083409bbc68fb087#code) requires the address recovered from the approval to equal the stored master signer.
- [setMasterSigConf](https://etherscan.io/address/0x8f0c1a4d11216e150295714b083409bbc68fb087#code) lets the admin role replace the master signer.
- [A signed mint](https://etherscan.io/tx/0x8b84bda19c6ae1842ef4b889bdd3665ef6449036a92c7832d57abe656817d82d) succeeded with the current signer's approval.

## Reviewer notes

### Mechanism

signedMint (GHOSTYBOTZ.sol, lines 399-425) checks the id is not locked for minting, calls get_signer (lines 193-202), which builds an EIP-712 digest and calls ecrecover, and requires the result to equal MASTER_SIGNER (line 408). It then requires the caller to be the approved minter, the payment to cover price times quantity, an optional one-time use of the signature, and that the approval has not expired, and mints. Minting also requires the contract not to be paused (ERC1155PausableG.sol line 36). setMasterSigConf (lines 237-241) lets DEFAULT_ADMIN_ROLE set MASTER_SIGNER. At the block the master signer is an account with no code, the only admin is an account with no code that has sent transactions, and the contract is not paused. ETH paid sits in the contract until anyone calls withdraw, which sends it to paymentRecipient, the admin's address. The signed mint is dormant: the study's usage data shows signed mints only in April 2023 (blocks 17,140,600 to 17,143,208) and no call in the 90 days to the block; the admin and the signer could restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: get_signer only calls ecrecover (lines 193-202).
- Ruled out: an unset signer: get_master_signer, read as the admin, returns 0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645, which has no code at the block.
- Ruled out: a direct path for buyers: publicMint exists but PUBLIC_MINT_OPEN is false at the block (the admin can open it); ghostyMint is for MINTER_ROLE holders only.
- Ruled out: a closed path: the contract is not paused and the signer is set; lockTokenMinting can close single token ids for good, which was not read per id; the last recoveries the dossier lists are from April 2023 (blocks 17,140,600 to 17,143,208), and nobody called it in the 90 days to the block, so the signed mint is dormant but open.
- Ruled out: a rated issue: nothing here fails under the change with nobody migrating; the recovery is a plain ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
