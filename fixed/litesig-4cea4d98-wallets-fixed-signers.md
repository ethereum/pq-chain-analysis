---
id: litesig-4cea4d98-wallets-fixed-signers
format: 2
title: Wallet with three fixed owners locks its USDC if two move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  name: LiteSig
  code: verified
  code_url: https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code
  copies: 56
  family: b143c5b355e985a44796d8293659a6e5
  upgradeable: 'no'
value:
  usd: 87
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the 87 USDC to
  a wallet whose owners can change.
evidence_level: source
checks:
- id: once
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 65
  has: require(!initialized, "Init function can only be run once");
  says: init can run only once
  for:
  - what
- id: len
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 163
  has: require(sigR.length == requiredSignatures
  says: submit needs exactly requiredSignatures signatures
  for:
  - what
- id: loop
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 180
  has: address recovered = safeRecover(prefixedHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered
  for:
  - justification
  - what
- id: rec
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 139
  has: return ecrecover(hash, v, r, s);
  says: recovery is ecrecover
  for:
  - evidence-1
  - what
- id: owner
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 184
  has: require(ownersMap[recovered], "Signature must be from an owner");
  says: the recovered address must be a stored owner
  for:
  - evidence-1
  - what
- id: uniq
  source: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  file: LiteSig.sol
  line: 185
  has: require(recovered > lastAdd, "Signature must be unique");
  says: owners must be distinct, in increasing order
  for:
  - evidence-1
- id: req
  call: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: o0
  call: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x0ed52e8b7d5d02fba03c478dbbadf68e29c61c85'
  says: owner 0
  for:
  - action
  - what
- id: o1
  call: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0xa1928477e339e985d3ec66fee94de7bdd2ac5650'
  says: owner 1
  for:
  - action
  - what
- id: o2
  call: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0xf945a4caa0b206296609b87341166e4d9a9efc3b'
  says: owner 2
  for:
  - action
  - what
- id: o3
  call: '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  fn: owners(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - what
- id: c0
  code: '0x0ed52e8b7d5d02fba03c478dbbadf68e29c61c85'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - justification
- id: c1
  code: '0xa1928477e339e985d3ec66fee94de7bdd2ac5650'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xf945a4caa0b206296609b87341166e4d9a9efc3b'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4cea4d98de087d4b8444bdbf5921cfe59d021de7'
  is: '87000000'
  says: the wallet holds 87 USDC
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4cea4d98, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiteSig (87 USDC): 2 of 3 fixed owners sign with ECDSA; no setter, no caller path, no ERC-1271.
    Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; submit (LiteSig.sol:149-199) has no caller check and binds only tx.origin, which the owners pick when they sign (line 168), so that account sends the transaction, calls each migrated owner's wallet first to vouch, then calls submit; the payout is a call with all gas (line 191)."
related: []
---

## What happens

This wallet acts only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 87 USDC is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code) recovers each signature with ecrecover and requires distinct owners, two in all.

## Reviewer notes

### Mechanism

LiteSig. init (line 63) runs once (line 65) and stores the owner list and requiredSignatures (lines 85-86); requiredSignatures is 2 at the block, so init has run. submit requires exactly requiredSignatures signatures (line 163), hashes the EIP-712 transaction with the stored nonce and tx.origin, and for each signature calls safeRecover (ecrecover, line 139), requiring the recovered address to be in ownersMap and above the previous one (lines 184-186). It then increments the nonce and calls the destination. No function writes owners, ownersMap or requiredSignatures besides init; the contract has no ERC-1271 path, no delegatecall and no proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 56 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the source never calls isValidSignature.
- Ruled out: a direct path for an owner: submit never checks msg.sender; tx.origin only enters the signed hash.
- Ruled out: a way to replace owners: only init writes them, and init runs once (line 65); requiredSignatures is 2 at the block.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: the Ownable/LiteSigFactory functions in the same source file belong to the factory contract, not to this wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
