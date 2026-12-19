---
id: jollyelves-f169d117-rotate-signer-before-migrating
format: 2
title: Presale vouchers stop counting if the voucher key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  name: JollyElves
  code: verified
  code_url: https://etherscan.io/address/0xf169d117e1b03f42a87ce4e71732f6e0adf1befe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae7622f266e67aebfe521f714d0dbe614d06454c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the voucher signer with setVoucherSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JEVoucher.sol
  line: 23
  has: return ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer;
  says: the voucher's ECDSA signer must equal the key passed in
  for:
  - evidence-1
  - justification
  - what
- id: presale-sig
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JollyElves.sol
  line: 75
  has: require(JEVoucher.validateVoucher(v, getVoucherSigner()), "Invalid Voucher");
  says: mintPresale checks the voucher against the stored voucher key
  for:
  - evidence-1
  - what
- id: presale-guard
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JollyElves.sol
  line: 71
  has: require(presaleActive, "Private sale not open");
  says: mintPresale runs only while presaleActive is true
  for:
  - what
- id: supply-guard
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JollyElves.sol
  line: 76
  has: require( supply + _amount <= PUBLIC_SUPPLY, "Not Enough Supply" );
  says: mintPresale stops once the supply reaches 5,975
  for:
  - what
- id: rotate
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JEVoucherSigner.sol
  lines:
  - 12
  - 14
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner { require(newVoucherSigner != address(0),
    "Setting voucher signer to 0 address"); _voucherSigner = newVoucherSigner;
  says: the owner replaces the voucher key with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-set
  source: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  file: contracts/JollyElves.sol
  lines:
  - 111
  - 112
  has: function setPresaleActive(bool val) public onlyOwner { presaleActive = val;
  says: the owner opens or closes the presale
  for:
  - evidence-2
  - what
- id: signer
  call: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  fn: getVoucherSigner()(address)
  args: []
  is: '0xf07206cc855997319ae3dada113c1d18837a9afd'
  says: the voucher key at the block
  for:
  - evidence-1
- id: signer-code
  code: '0xf07206cc855997319ae3dada113c1d18837a9afd'
  is: empty
  says: the voucher key is a plain account with no code at the block
  for:
  - evidence-1
- id: owner
  call: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  fn: owner()(address)
  args: []
  is: '0xae7622f266e67aebfe521f714d0dbe614d06454c'
  says: the owner that can replace the key and open the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xae7622f266e67aebfe521f714d0dbe614d06454c'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: presale
  call: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  fn: presaleActive()(bool)
  args: []
  is: false
  says: the presale is off at the block
  for:
  - what
- id: supply
  call: '0xf169d117e1b03f42a87ce4e71732f6e0adf1befe'
  fn: totalSupply()(uint256)
  args: []
  is: 594
  says: 594 tokens exist at the block, below the cap of 5,975
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f169d117, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Jolly Elves: presale vouchers count only when signed by the stored voucher key, which the owner
    replaces with setVoucherSigner; the presale is off with 594 of 5,975 minted, and the owner can switch it on.
    Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale compares the voucher's ECDSA signer with the stored key (ecdsa, presale-sig); presale off, 594 minted (presale, supply); owner setters (rotate, presale-set)"
  claims: "48754b440a02e63e6da597d7d08b3b318190325d29755c7a4947900263031448"
related: []
---

## What happens

Jolly Elves presale mints need a voucher signed with ECDSA by one stored voucher key. If that key's account moves to real code, vouchers fail until the owner sets a new key; an EIP-7702 delegation keeps working. The presale is off, with 594 of 5,975 tokens minted; the owner can switch it on again.

## Evidence

- [mintPresale](https://etherscan.io/address/0xf169d117e1b03f42a87ce4e71732f6e0adf1befe#code) requires the voucher's ECDSA signer to equal the stored voucher key, a plain account at the block.
- The [owner](https://etherscan.io/address/0xae7622f266e67aebfe521f714d0dbe614d06454c), a plain account, can replace the key with setVoucherSigner and switch the presale on or off.

## Reviewer notes

### Mechanism

mintPresale (JollyElves.sol, lines 69-82) requires presaleActive (line 71), at most two mints per voucherId, v.to == msg.sender, then JEVoucher.validateVoucher(v, getVoucherSigner()) (line 75), the supply cap of 5,975 (line 76) and the price. validateVoucher (JEVoucher.sol, lines 18-24) hashes voucherId and to under the eth_sign prefix and compares ecrecover's result with the stored _voucherSigner; a mismatch reverts with 'Invalid Voucher'. setVoucherSigner (JEVoucherSigner.sol, lines 12-16, onlyOwner) replaces the key with any nonzero address. setPresaleActive (line 111, onlyOwner) opens or closes the presale. mintElves (lines 57-66) is a public sale behind saleActive with no signature; gift (owner) mints without one. The study's public table lists 302 recoveries of 0xf07206cc855997319ae3dada113c1d18837a9afd between blocks 13,785,057 and 13,791,246 (a lead, not cited).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateVoucher compares ecrecover's result only (JEVoucher.sol, line 23).
- Ruled out: a signature another party holds and has acted on (PQ-15): a buyer pays only in the same call that checks the voucher, and the owner can replace the key, so nothing already given is lost.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the dossier lists no replays.
- Ruled out: the presale closed for good: the owner can call setPresaleActive, and no burn exists in the verified contracts, so totalSupply only grows; it is 594 at the block, below the cap of 5,975.
- Ruled out: an unused address: the dossier counts 10 transactions that called it in the 90 days to the block (a lead; none cited).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
