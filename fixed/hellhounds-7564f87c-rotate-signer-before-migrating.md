---
id: hellhounds-7564f87c-rotate-signer-before-migrating
format: 2
title: HellHounds presale vouchers fail if the voucher key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  name: HellHounds
  code: verified
  code_url: https://etherscan.io/address/0x7564f87c07a9229c5438699eb9fd30bae60c1f7d#code
  copies: 1
  admin: '0xc62aca07868d6e32c589e843e9bcd02c071dc9d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setVoucherSigner with a new key before the current voucher key's account takes real code, if the presale
  will run again.
evidence_level: source
checks:
- id: recover
  source: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  file: contracts/HHVoucher.sol
  line: 23
  has: return ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer;
  says: the voucher signature is recovered with ecrecover and compared with the signer; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  file: contracts/HH_Main_Contract.sol
  line: 74
  has: require(HHVoucher.validateVoucher(v, getVoucherSigner()), "Invalid voucher");
  says: mintPresale requires a voucher that validates against the stored voucher key
  for:
  - evidence-1
  - what
- id: signer
  call: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  fn: getVoucherSigner()(address)
  is: '0x3c564044123b2ca6ab4de20af9fa0e159783a2d5'
  says: the stored voucher key at the block
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  file: contracts/HHVoucherSigner.sol
  lines:
  - 12
  - 16
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner {
  says: the owner replaces the voucher key with setVoucherSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  fn: owner()(address)
  is: '0xc62aca07868d6e32c589e843e9bcd02c071dc9d9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: owner-live
  nonce: '0xc62aca07868d6e32c589e843e9bcd02c071dc9d9'
  min: 59
  says: the owner account has sent at least 59 transactions at the block, so it is in use
  for:
  - action
  - evidence-2
  - justification
- id: presale-gate
  source: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  file: contracts/HH_Main_Contract.sol
  line: 70
  has: require(presaleActive, "Private sale not open");
  says: mintPresale reverts while the presale switch is off
  for:
  - evidence-3
- id: presale-off
  call: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  fn: presaleActive()(bool)
  is: 'false'
  says: the presale switch is off at the block
  for:
  - evidence-3
  - what
- id: presale-set
  source: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  file: contracts/HH_Main_Contract.sol
  line: 110
  has: function setPresaleActive(bool val) public onlyOwner {
  says: the owner can switch the presale on
  for:
  - evidence-3
- id: sale-on
  call: '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  fn: saleActive()(bool)
  is: 'true'
  says: the public sale switch is on at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7564f87c07a9229c5438699eb9fd30bae60c1f7d'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner-code
  code: '0xc62aca07868d6e32c589e843e9bcd02c071dc9d9'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x3c564044123b2ca6ab4de20af9fa0e159783a2d5'
  is: empty
  says: the voucher key's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7564f87c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HellHounds presale vouchers fail if the voucher key''s account moves to real code. HellHounds, an
    NFT mint, lets a presale buyer mint with a voucher signed by one stored key. If that key''s account moves to
    real code, vouchers stop validating; an EIP-7702 delegation keeps working. The presale is switched off now;
    the public sale is open. Call setVoucherSigner with a new key before the current voucher key''s account takes
    real code, if the presale INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

HellHounds, an NFT mint, lets a presale buyer mint with a voucher signed by one stored key. If that key's account moves to real code, vouchers stop validating; an EIP-7702 delegation keeps working. The presale is switched off now; the public sale is open.

## Evidence

- [validateVoucher](https://etherscan.io/address/0x7564f87c07a9229c5438699eb9fd30bae60c1f7d#code) recovers the voucher signature with ecrecover and compares it with the stored voucher key.
- [setVoucherSigner](https://etherscan.io/address/0x7564f87c07a9229c5438699eb9fd30bae60c1f7d#code) lets the owner, an account without real code, replace the key.
- [mintPresale](https://etherscan.io/address/0x7564f87c07a9229c5438699eb9fd30bae60c1f7d#code) needs the presale switch on. It is off, and the owner can turn it on.

## Reviewer notes

### Mechanism

HHVoucher.validateVoucher (HHVoucher.sol, line 23) hashes (voucherId, to), recovers the signature with ecrecover and compares the result with the signer passed in. mintPresale (HH_Main_Contract.sol, lines 68-81) passes getVoucherSigner(), the single key in storage, and requires v.to == msg.sender; payment and mint happen in the same call, after the check. The external view validateVoucher (line 84) uses the same path. setVoucherSigner (HHVoucherSigner.sol, lines 12-16) is onlyOwner and rejects the zero address. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so the comparison fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: validateVoucher has no ERC-1271 path; it only compares the recovered address (HHVoucher.sol line 23).
- Ruled out: rechecked-later: mintPresale checks the voucher in the same call that takes payment and mints (lines 74-77), so nobody pays or acts on a voucher before the check; not PQ-15.
- Ruled out: direct-path: the public mintHound needs no voucher and the sale is open, and the owner can gift tokens; the voucher path is a presale discount path only.
- Ruled out: path-closed: the presale is off, but the owner can switch it on with setPresaleActive (line 110), so the path is dormant, not closed.
- Ruled out: key-state: the voucher key is set to a nonzero account without code at the block; it is not unset.
- Ruled out: breaks-by-itself: no gas amount is fixed; ecrecover is called plainly, so nothing fails without a key holder migrating.
- Ruled out: recent calls: the dossier's two calls in the last 90 days show no recovery by this address; not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
