---
id: bridgeescrow-d29d3843-rotate-signer-before-migrating
format: 2
title: Bridge deposits lock once two of three notaries' accounts take real code
status: candidate
severity: CRITICAL
justification: "Users can't make a notary vouch, and only two notaries' signatures pay a deposit out or replace a notary."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  name: "BridgeEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Rotate to new notary keys before a second notary's account takes real code; plan a refund that needs no notary."
evidence_level: source
checks:
- id: notaries
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: notaries()(address[])
  is: ["0x0222a33fb8ddd39fe7b66f410199a97d130929dd", "0x462580c30e73535e239472f71e5d64a479c55f20", "0xc6f5e790e866587d0db878ad6b972519265ac5f4"]
  says: "the three notaries"
  for: [what, evidence-2, notes]
- id: threshold
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: recover
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  line: 601
  has: "address signer = ECDSA.recover(dig, signatures[i]);"
  says: "each notary signature is recovered with ECDSA, with no other way"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: member
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  line: 603
  has: "if (!isNotary(signer)) revert SignerNotNotary();"
  says: "the recovered address must be a stored notary"
  for: [what, evidence-1, notes]
- id: refund
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [415, 419]
  has: "Action.REFUND, depositRef, d.amount, d.depositor, deadline"
  says: "a refund to the depositor needs the notaries too"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: withdraw
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [464, 477]
  has: "token.safeTransfer(destination, amount);"
  says: "withdraw sends any amount to any address on the notaries' signatures alone"
  for: [what, evidence-1, evidence-2, justification, notes, evidence-3]
- id: rotate
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [495, 510]
  has: "_requireQuorum(structHash, deadline, signatures);"
  says: "only the notaries' own signatures replace the notaries"
  for: [justification, evidence-3, action, notes]
- id: usdc
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: notary-1
  code: "0x0222a33fb8ddd39fe7b66f410199a97d130929dd"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-2
  code: "0x462580c30e73535e239472f71e5d64a479c55f20"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-3
  code: "0xc6f5e790e866587d0db878ad6b972519265ac5f4"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
- id: deposited
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "totalDeposited()(uint256)"
  is: 31964400
  says: "users have deposited 31.9644 USDC so far"
  for: [notes]
- id: withdrawn
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "totalWithdrawn()(uint256)"
  is: 31964400
  says: "as much was withdrawn"
  for: [notes]
- id: cap
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "escrowCap()(uint256)"
  is: 50000000
  says: "the escrow takes up to 50 USDC"
  for: [notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"]
  is: 0
  says: "it holds no USDC at the block"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgeescrow-d29d3843-notary-quorum
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Every payout, every refund and every change of notaries needs signatures from two of three notaries, checked with ECDSA only. Once two notaries' accounts take real code, deposits lock: users can't make a notary vouch.

## Evidence

- The [source](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code) recovers each approval with ECDSA and accepts only a stored notary; it never asks an account with code.
- [Two of the three notaries](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#readContract) must sign each release, refund and withdrawal.
- [No owner and no upgrade](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code) can step in: rotate needs the same two signatures.

## Reviewer notes

### Mechanism

deposit pulls USDC from the user (lines 276-298 of the published file). It leaves by release, refund or withdraw, and each calls _requireQuorum (line 593), which recovers every signature with OpenZeppelin ECDSA.recover and requires a stored notary, in ascending order, at least `threshold` of them. rotate, setCap and unpause call it too, so the notaries are replaced only on their own signatures. pause is the one direct call, open to any notary. The user's own signature on release and refund goes through SignatureChecker, which asks an account with code (ERC-1271), so a user may migrate. Under the amended EIP-8151 a notary whose account has real code recovers to nothing unless its code vouched in the same transaction. The user or a relayer sends the call and loses if it fails, and can't make a notary vouch: third-party. One migrated notary leaves two, who can still rotate.

### Checks

- eth_getCode at block 26,720,000: 9,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186: verified, name BridgeEscrow
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Deposits so far come to 31.96 USDC by the counters, all withdrawn since; the cap is 50 USDC.
- Ruled out: a refund by timeout, an owner, an upgrade: none is in the source.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740; skylenet's scan named it too (its lead on that task).
- 2026-12-28: deposits, withdrawals, the cap and the balance are now read (#6034).
