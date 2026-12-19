---
id: skyguys-5b78fc9e-rotate-signer-before-migrating
format: 2
title: SkyGuys presale vouchers stop working if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer account takes real code; the owner can replace the key first, so
  it is a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  name: SkyGuys
  project: skyguys
  code: verified
  code_url: https://etherscan.io/address/0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61ee8490d3456312374331896f2f3e7323e2bb3b'
value:
  usd: 90
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setVoucherSigner with a fresh key before the signer account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuysVoucher.sol
  line: 23
  has: return ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer;
  says: a voucher verifies only when ECDSA recovers the stored voucher signer, with no other check beside it
  for:
  - evidence-1
  - justification
  - what
- id: voucher
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuys.sol
  lines:
  - 78
  - 84
  has: require(SkyGuysVoucher.validateVoucher(v, getVoucherSigner()), "Invalid Voucher");
  says: a presale mint runs only when the voucher matches the stored signer key
  for:
  - evidence-1
  - what
- id: whoto
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuys.sol
  lines:
  - 78
  - 86
  has: require(v.to == msg.sender, "You Are NOT Whitelisted");
  says: the voucher names its caller, and the mint is paid by the caller
  for:
  - whose
- id: rotate
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuysVoucherSigner.sol
  lines:
  - 12
  - 14
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner
  says: the contract's owner can store a new voucher signer key at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercall
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: owner()(address)
  is: '0x61Ee8490D3456312374331896f2f3E7323E2BB3b'
  says: the owner that can replace the key and reopen a presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercall
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: getVoucherSigner()(address)
  is: '0x61Ee8490D3456312374331896f2f3E7323E2BB3b'
  says: the stored voucher signer at the block, the same address as the owner
  for:
  - action
  - evidence-2
- id: ownereoa
  code: '0x61ee8490d3456312374331896f2f3e7323e2bb3b'
  is: empty
  says: that owner and signer account holds no code at the block
  for:
  - notes
- id: ownerlive
  nonce: '0x61ee8490d3456312374331896f2f3e7323e2bb3b'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - what
- id: presaleoff
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: presaleActive()(bool)
  is: false
  says: the presale switch is off at the block
  for:
  - what
- id: reducedoff
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: reducedPresaleActive()(bool)
  is: false
  says: the reduced presale switch is off at the block
  for:
  - what
- id: reopen
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuys.sol
  lines:
  - 133
  - 134
  has: function setPresaleActive(bool val) public onlyOwner
  says: the owner can turn the presale switch back on
  for:
  - what
- id: supply
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: totalSupply()(uint256)
  is: 45
  says: 45 tokens are minted at the block
  for:
  - what
- id: publiccap
  source: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  file: contracts/SkyGuys.sol
  line: 29
  has: uint public PUBLIC_SUPPLY = 5245;
  says: the public supply cap is 5,245 tokens, so presale mints still have room
  for:
  - what
- id: uri
  call: '0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019'
  fn: baseTokenURI()(string)
  is: https://skyguys.io/metadata/
  says: the chain's metadata host is the project's own site, skyguys.io
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b78fc9e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SkyGuys'' presale mints require a voucher that plain ecrecover must recover to the stored key
    (verified source, no ERC-1271 branch); setVoucherSigner lets the owner - the same address as the signer at the
    block, a live EOA - rotate it. PQ-17 migration notice, INFORMATIONAL: both presale switches are off at the block
    and the owner can reopen them, so the path is dormant but reopenable; 45 of 5,245 tokens exist. Re-rated from
    LOW. Card check accepted (verify.json); the refuter''s note that the public sale is open does not contradict
    the card, which claims only the two presale switches.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: the verified source recovers each presale voucher with plain ecrecover against one stored key the owner can replace; the switches-off, reopenable state is check-backed."
  claims: "c06924ecf1c6da68457fac48dac6ad85c2303a7f508999a12053c6befd915d95"
related: []
---

## What happens

A presale mint needs a voucher signed by one stored key. If that account takes real code, vouchers stop verifying and presale mints revert until the key is replaced; an EIP-7702 delegation keeps working. Both presale switches are off at the block; 45 of 5,245 tokens exist and the owner can reopen.

## Evidence

- The [verified source](https://etherscan.io/address/0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019#code) checks each presale voucher with ECDSA against one stored signer key.
- [setVoucherSigner](https://etherscan.io/address/0x5b78fc9eb9d9e8009e6f3d0e809fdbac477f5019#code) lets the contract's owner replace that key; at the block the owner is the signer itself.

## Reviewer notes

### Mechanism

setVoucherSigner (SkyGuysVoucherSigner.sol, lines 12-15) stores one address that getVoucherSigner returns; the constructor sets it at deployment. mintPresale (SkyGuys.sol, lines 78-89) and mintReducedPresale (lines 92-104) require validateVoucher(v, getVoucherSigner()); the library (SkyGuysVoucher.sol, lines 19-25) hashes the voucher id and recipient with the EIP-19 prefix and requires ecrecover to return the stored signer; there is no ERC-1271 branch. At block 26,438,999 owner() and getVoucherSigner() both return 0x61Ee8490D3456312374331896f2f3E7323E2BB3b, an account with no code and 12 outgoing transactions; presaleActive and reducedPresaleActive are false, saleActive is true, and totalSupply() is 45 against a 5,245 public supply (SkyGuys.sol, line 29), so the live owner can reopen a presale and vouchers would gate mints again. Under EIP-8151 ecrecover returns nothing once the recovered account holds real code (a 7702 delegation still recovers), so every voucher check would fail and both presale mints would revert with 'Invalid Voucher' until the owner stores a fresh signer; the public mint, gift, the withdrawals and the sale switches need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the voucher check compares ecrecover's result with the stored key and calls nothing else (SkyGuysVoucher.sol, lines 19-25).
- Ruled out: No other signed path: the voucher check is reached only from the two presale mints and a view helper (SkyGuys.sol, lines 84, 99, 108); the public mint, gift, the withdrawals and the sale switches take no signature.
- Ruled out: The path is not closed for good: the owner (no code, 12 outgoing transactions at the block) can set a presale switch true again, and 45 of 5,245 public tokens are minted.
- Ruled out: The signer is not already broken: the stored voucher signer holds no code at the block, so the notice is live.
- Ruled out: Nothing fails with nobody migrating: the voucher check gives the precompile no fixed gas amount, and no real transaction through this path is known (no recoveries in the study's traces, no calls in the last 90 days).
- Ruled out: The voucher is signed by the operator's stored key, not by the minter: the recovery is compared with a stored value, not with the caller or the account itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
