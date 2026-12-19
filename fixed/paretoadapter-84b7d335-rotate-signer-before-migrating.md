---
id: paretoadapter-84b7d335-rotate-signer-before-migrating
format: 2
title: Redemption adapter stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84b7d335283b678b68907155eb986f5366f01b03'
  name: ParetoAdapter
  code: verified
  code_url: https://etherscan.io/address/0x84b7d335283b678b68907155eb986f5366f01b03#code
  copies: 2
  family: 06af29ab766b79df07ee37fc6393c944
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before its account moves to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: decode
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 126
  has: uint256 underlyingsRequested = _decodeAuthorization(_shares, _data);
  says: requestRedeem needs a signed redeem authorization
  for:
  - evidence-1
  - what
- id: recover
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  lines:
  - 266
  - 267
  has: if (recovered != signer) revert ParetoAdapter__InvalidSignature(recovered, signer);
  says: the authorization is recovered with ECDSA and must match the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: dependencies/@openzeppelin-contracts-5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 91
  - 95
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: 'ECDSA.recover is a pure function: it cannot ask a signer''s code'
  for:
  - what
- id: signerunset
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 261
  has: if (signer == address(0)) revert ParetoAdapter__SignerNotSet();
  says: with no signer set, every authorization reverts
  for:
  - what
- id: onlymanager
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 231
  has: if (s_manager == address(0)) revert ParetoAdapter__ManagerNotSet();
  says: manager-only functions revert while the manager is unset
  for:
  - what
- id: setsigner
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  lines:
  - 97
  - 100
  has: s_signer = _signer;
  says: setSigner lets the admin replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmanager
  source: '0x84b7d335283b678b68907155eb986f5366f01b03'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  lines:
  - 84
  - 89
  has: s_manager = _manager;
  says: setManager lets the admin set the manager once
  for:
  - what
- id: signer0
  call: '0x84b7d335283b678b68907155eb986f5366f01b03'
  fn: getSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set
  for:
  - evidence-2
  - what
- id: manager0
  call: '0x84b7d335283b678b68907155eb986f5366f01b03'
  fn: manager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no manager is set
  for:
  - evidence-2
  - what
- id: admin
  call: '0x84b7d335283b678b68907155eb986f5366f01b03'
  fn: getAdmin()(address)
  is: '0x699d35c5fc98b00d987d9535e1f1a2b4d86ae137'
  says: the admin that can set the signer and the manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x699d35c5fc98b00d987d9535e1f1a2b4d86ae137'
  is: 176
  says: the admin is an account that has sent 176 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x699d35c5fc98b00d987d9535e1f1a2b4d86ae137'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84b7d335283b678b68907155eb986f5366f01b03'
  is: 0
  says: the adapter holds no USDC
  for:
  - notes
- id: tranche
  call: '0x8f834f177633324c175ee4a7f6801f0e2579838d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84b7d335283b678b68907155eb986f5366f01b03'
  is: 0
  says: the adapter holds none of its tranche token
  for:
  - notes
- id: tranchesym
  call: '0x8f834f177633324c175ee4a7f6801f0e2579838d'
  fn: symbol()(string)
  is: AA_ACRDXUSDC
  says: the tranche token's symbol
  for:
  - notes
- id: usdcsym
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the underlying asset's symbol
  for:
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
- who: r-84b7d335, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ParetoAdapter: redemptions need an authorization signed by one stored signer, checked with ECDSA,
    no ERC-1271. At the block signer and manager are unset, so no redemption runs yet; the admin (live, nonce 176)
    can set them. Nothing breaks unless the signer key holder moves to code: migration notice, LOW to INFORMATIONAL,
    PQ-17. Action: replace the signer with setSigner first. Copy 0x589f8464… (same code) listed on the task. Refuter
    agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "9aed708d89818bdb4d503846a94cd68ea7cea0544e7b292232a421479aea8375"
related: []
---

## What happens

Redemption requests need an authorization signed by one stored signer key, checked with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The signer and manager are unset, so no request can be made yet; a live admin key can set both.

## Evidence

- The [verified source](https://etherscan.io/address/0x84b7d335283b678b68907155eb986f5366f01b03#code) recovers each redeem authorization with ECDSA and reverts unless it matches the stored signer.
- The [admin](https://etherscan.io/address/0x699d35c5fc98b00d987d9535e1f1a2b4d86ae137) can replace the signer with setSigner; the signer and manager are unset.

## Reviewer notes

### Mechanism

requestRedeem (lines 118-138) is callable only by the manager (lines 210-213) and calls _decodeAuthorization (line 126). That function reverts if the signer is unset (line 261), builds the EIP-712 digest of RedeemAuthorization, recovers it with OpenZeppelin ECDSA.recover (line 266) and reverts unless the recovered address equals s_signer (line 267). setSigner (lines 97-103) lets the admin (lines 225-227) replace the signer at any time; setManager (lines 84-92) sets the manager once. At block 26,438,999 getSigner() and manager() return zero and getAdmin() returns 0x699d...e137, an account with no code and 176 transactions, so the adapter is not yet configured and the admin can configure it. The adapter holds 0 USDC and 0 of its tranche token (AA_ACRDXUSDC).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: OpenZeppelin 5.4 ECDSA.recover (ECDSA.sol, lines 91-95) only calls the precompile and the adapter has no other check (lines 260-267).
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses the plain ecrecover builtin, which forwards the gas it needs.
- Ruled out: a path closed for good: the signer is unset, but the admin is a live externally owned account (nonce 176) that can call setSigner and setManager, so the notice applies once it does.
- Ruled out: a signature others relied on and checked later: the authorization is checked in the same call that creates the write-off request.
- Ruled out: holdings: USDC and tranche-token balances are 0 at the block; the second address that runs this code is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
