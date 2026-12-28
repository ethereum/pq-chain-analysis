---
id: contract-a1b3bd40-rotate-signer-before-migrating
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
  address: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2#code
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
evidence_level: bytecode
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: notaries
  call: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: notaries()(address[])
  is: ["0x04d80b867e25e6e1c36b89ae0c4bd2bda5c65939", "0x2b54615848c4a7d9d19ac513e444129746a70b61", "0xd5f8f7ec55518afb38f85bb4bd12fb1310b49c16"]
  says: "the three notaries"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, justification, notes]
- id: refund
  selector: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: "refund(uint64,bytes32,bytes32,uint64,bytes,bytes[])"
  says: "a refund takes the notaries' signatures"
  for: [what, evidence-2, justification, notes]
- id: withdraw
  selector: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: "withdraw(address,uint256,uint64,uint64,bytes[])"
  says: "so does a withdrawal"
  for: [what, evidence-2, justification, notes]
- id: rotate
  selector: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: "rotate(address[],uint8,uint64,uint64,bytes[])"
  says: "and so does a change of notaries"
  for: [what, evidence-3, justification, action, notes]
- id: no-owner
  selector: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [evidence-3, notes]
- id: usdc
  call: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: cap
  call: "0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2"
  fn: escrowCap()(uint256)
  is: 50000000
  says: "it takes deposits up to 50 USDC in all"
  for: [notes]
- id: notary-1
  code: "0x04d80b867e25e6e1c36b89ae0c4bd2bda5c65939"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-2
  code: "0x2b54615848c4a7d9d19ac513e444129746a70b61"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-3
  code: "0xd5f8f7ec55518afb38f85bb4bd12fb1310b49c16"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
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
related: []
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Every payout, every refund and every change of notaries needs signatures from two of three notaries, checked with ECDSA only. Once two notaries' accounts take real code, deposits lock: users can't make a notary vouch.

## Evidence

- [Two of the three notaries](https://etherscan.io/address/0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2) must sign each release, refund and withdrawal.
- [Its code](https://etherscan.io/address/0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2#code) recovers each of their signatures with ecrecover and refuses anyone but a stored notary.
- [No owner and no upgrade](https://etherscan.io/address/0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2#code) can step in: rotate needs the same two signatures.

## Reviewer notes

### Mechanism

Unverified code, 10,587 bytes, read from the bytecode: a later version of the verified BridgeEscrow at 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186 (its own entry), with the same functions and three more. release, refund, void, withdraw, rotate, setCap and unpause each recover the notaries' signatures and check them against the stored list; deposit, fund and pause are the only other functions that write state. Anyone may submit the signatures. Under the amended EIP-8151 a notary whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- eth_getCode at block 26,720,000: 10,587 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover and which write state without it.
- It was created shortly before the block and holds nothing yet; an address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740 from skylenet's lead on that task.
- 2026-12-28: #6034: a check reads what it holds.
