---
id: vouchers-65c5f813-fixed-signer
format: 2
title: Signer set in the constructor stops matching if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, voucher holders lose the mint or redemption and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  name: Vouchers
  code: verified
  code_url: https://etherscan.io/address/0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42f53a5b32e0091cc6a20dd251c9bf609ab441c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the voucher signer's account plain, or have the owner or a minter mint directly once it takes real code."
evidence_level: source
checks:
- id: name
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 12
  has: contract Vouchers is ERC1155, Ownable
  says: the contract's name
  for:
  - name
- id: ctor
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 33
  has: signer = signerRole;
  says: the signer is assigned in the constructor
  for:
  - action
  - justification
  - what
  - action
- id: mdecl
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 88
  has: function batchMintWithSignature(
  says: the mint function's declaration
  for:
  - what
- id: directmint
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 166
  has: ) public ownerOrMinter {
  says: mint, which takes no signature, is open to the owner or a minter
  for:
  - action
- id: rdecl
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 130
  has: function batchRedeemWithSignature(
  says: the redeem function's declaration
  for:
  - what
- id: mrec
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  lines:
  - 120
  - 123
  has: ECDSA.recover(typedHash, signature) == signer,
  says: the mint function requires the recovered address to equal signer
  for:
  - evidence-1
  - justification
  - what
- id: rrec
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  lines:
  - 150
  - 153
  has: ECDSA.recover(typedHash, signature) == signer,
  says: the redeem function requires the recovered address to equal signer
  for:
  - justification
  - what
- id: mdl
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 100
  has: require(block.timestamp <= deadline,
  says: the mint function requires an unpassed deadline
  for:
  - what
- id: mnonce
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 101
  has: require(!isNonceUsed[nonce],
  says: the mint function requires an unused nonce
  for:
  - what
- id: rdl
  source: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  file: contracts/vouchers/Vouchers.sol
  line: 136
  has: require(block.timestamp <= deadline,
  says: the redeem function requires an unpassed deadline
  for:
  - what
- id: signer
  call: '0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63'
  fn: signer()(address)
  is: '0xF40FEa7F6eF9c10f88C287f66dCB27980f7D5B89'
  says: signer reads 0xF40F...5B89
  for:
  - what
- id: scode
  code: '0xf40fea7f6ef9c10f88c287f66dcb27980f7d5b89'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0xf40fea7f6ef9c10f88c287f66dcb27980f7d5b89'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: "who-sends"
  source: "0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63"
  file: "contracts/vouchers/Vouchers.sol"
  line: 127
  has: "emit MintedWithNonce(msg.sender, nonce, ids, amounts, ptFromAccount, ptFromAccountReceivers, fromAccountAmounts);"
  says: "batchMintWithSignature acts for its sender: voucher holders send it with the signature"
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
- who: r-0x65c5f813, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is set in the constructor and matched by ECDSA; it stops matching
    if its account takes real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ctor line 33, mrec/rrec lines 120-123/150-153, mdl/mnonce/rdl, and signer/scode/snonce reads; the text claims no live state."
  claims: "28a77b3976162d8c01fcee1be1e1299256c4879bd58e6cb6efb009009dbee6c7"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code and the owner-or-minter mint"
  claims: "9384043e7d8f67235c0a2fed0d9ac95a2fffd4c0aa24e1ce0c8ac7d5f4a957c9"
related: []
---

## What happens

Voucher mints and redemptions by signature need an ECDSA signature of a signer the constructor sets. If its account takes real code, both fail and voucher holders can't make it vouch; an EIP-7702 delegation still works. Both also need an unpassed deadline, and mints an unused nonce.

## Evidence

- [batchMintWithSignature](https://etherscan.io/address/0x65c5f813c18be48e2ce4a1c48b193d40a4e66c63#code) requires the ECDSA-recovered address to equal signer.

## Reviewer notes

### Mechanism

mrec and rrec show the comparison in each signed function; ctor shows where signer is set; signer, scode and snonce read that account; mdl, mnonce and rdl show the other requires. Amended text: voucher holders need the key's signature and lose the mint or redemption when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- signer is written once, in the constructor (line 33); a search of the verified Vouchers.sol finds no other write.
- Money behind the signature: a signed redemption only burns the holder's voucher and pays nothing (line 154), and a signed mint pays the seller in the same call. So a refusal locks no money here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
