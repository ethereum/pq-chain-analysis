---
id: aero-3e35c67e-signed-shortcut-lost
format: 2
title: 'AERO copy: a holder whose account takes real code loses permit, keeps approve'
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code still approves spenders by a direct call, so no tokens
  are locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  name: Aero
  code: verified
  code_url: https://etherscan.io/address/0x3e35c67e2537622408db14fbdbde3af51e91ae39#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holding account once it takes real code; its permit
  signatures stop counting.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  file: attack.sol
  line: 1705
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  file: attack.sol
  lines:
  - 1706
  - 1708
  has: 'require(signer == owner, "ERC20Permit: invalid signature"); _approve(owner, spender, value);'
  says: permit sets the allowance only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: zero-lib
  source: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  file: attack.sol
  lines:
  - 1146
  - 1148
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is reported as an invalid signature
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  file: attack.sol
  lines:
  - 1033
  - 1034
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ''ECDSA: invalid signature'' for an invalid signature'
  for:
  - evidence-1
  - what
- id: zero-call
  call: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  data: '0xd505accf00000000000000000000000058c1094d342250a92b8f6d063084c139a85f0c3900000000000000000000000058c1094d342250a92b8f6d063084c139a85f0c390000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a permit whose recovery gives zero reverts with ''ECDSA: invalid signature'''
  for:
  - action
  - what
- id: approve
  source: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  file: attack.sol
  lines:
  - 267
  - 270
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 AERO
  for:
  - what
  - whose
- id: minter
  call: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  fn: minter()(address)
  is: '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  says: the minter is 0x58c1094d342250a92b8f6d063084c139a85f0c39
  for:
  - what
  - whose
- id: minter-bal
  call: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  is: '1000000000000000000000000'
  says: the minter holds all 1,000,000 AERO
  for:
  - what
  - whose
- id: minter-eoa
  code: '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  is: empty
  says: the minter is an account with no code
  for:
  - notes
- id: permit-unused
  call: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  fn: nonces(address)(uint256)
  args:
  - '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  is: '0'
  says: the minter has never used permit
  for:
  - notes
- id: mint-log
  logs: '0x3e35c67e2537622408db14fbdbde3af51e91ae39'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 24099759
  to: 24101758
  count: 1
  has: 00000000000000000000000058c1094d342250a92b8f6d063084c139a85f0c39
  says: one mint to the minter in the 2,000 blocks after the contract was created in December 2025
  for:
  - notes
- id: last-before
  nonce: '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  at: 24315800
  is: 106
  says: the minter had sent 106 transactions by block 24,315,800
  for:
  - what
- id: last-tx
  nonce: '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  at: 24315801
  is: 107
  says: the minter's 107th transaction is in block 24,315,801, on 2026-01-26
  for:
  - what
- id: last-now
  nonce: '0x58c1094d342250a92b8f6d063084c139a85f0c39'
  is: 107
  says: the minter has sent no transaction since block 24,315,801
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3e35c67e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: shows ''January 2026'', a date other than the as-of date (AGENTS.md as_of); say instead
    ''Its minter holds all 1,000,000 AERO and has sent no transaction in the last 90 days'' (nonce 107 at block
    25,790,999 and at 26,438,999) (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AERO copy (Aerodrome token code): permit is ECDSA only, and a zero recovery reverts ''ECDSA:
    invalid signature''; approve stays open. Live. The minter EOA holds all 1,000,000 AERO; the contract holds 0
    ETH. LOW -> INFORMATIONAL PQ-19, liveness. The refuter objected to a calendar month on the card (only the as-of
    date may show); I reworded it to ''idle since block 24,315,801'', backed by the nonce checks, and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source confirms live ECDSA-only permit and surviving direct approve, matching PQ-19; pinned checks support supply and holder inactivity, and no duplicate is listed."
  claims: "833c5140deb35e56953285a372b5d710c4ca5c0179306ab94ac545c6d046889e"
related: []
---

## What happens

This AERO token copy lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Its minter holds all 1,000,000 AERO and has been idle since block 24,315,801.

## Evidence

- [permit](https://etherscan.io/address/0x3e35c67e2537622408db14fbdbde3af51e91ae39#code) recovers the signer with ECDSA, requires it to be the owner, and reverts when the recovery gives zero.
- [approve](https://etherscan.io/address/0x3e35c67e2537622408db14fbdbde3af51e91ae39#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1690-1709) checks the deadline, hashes the request with the owner's nonce under EIP-712, recovers the signer with ECDSA.recover, requires it to equal owner and calls _approve. ECDSA.tryRecover (lines 1146-1148) returns InvalidSignature when ecrecover gives zero and recover reverts with 'ECDSA: invalid signature' (line 1034); a permit call with r = 0 reverts with that text at the block. Under EIP-8151 ecrecover gives zero for a signer whose account has real code, so that holder's permit reverts the same way; an EIP-7702 delegation still recovers. approve (lines 267-270) sets the caller's allowance with no signature, so the act stays open. The signed path is live: permit has no guard but the deadline, the address is not a proxy and nothing pauses it. State at the block: totalSupply is 1,000,000 AERO, minted to the minter 0x58c1094d342250a92b8f6d063084c139a85f0c39 at block 24,099,786 (December 2025); the minter is an account with no code, holds the whole supply and has never used permit (nonces = 0). Its transaction count went from 106 to 107 at block 24,315,801 (2026-01-26) and is still 107, so the holder of every token has sent nothing for ten months.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1705-1706).
- Ruled out: a fault that breaks without anyone migrating: the recovery is Solidity's ecrecover built-in (line 1146), which passes the available gas, not a fixed amount.
- Ruled out: an implementation behind proxies: the EIP-1967 slots are empty, the code has no delegatecall, and the dossier lists no copies or dependents.
- Ruled out: a project tag: the source names velodrome.finance as author, but this copy on Ethereum was deployed by an account with no code and nothing on chain ties it to the Aerodrome team; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
