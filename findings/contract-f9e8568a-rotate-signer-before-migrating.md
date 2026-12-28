---
id: contract-f9e8568a-rotate-signer-before-migrating
format: 2
title: Bridge deposits lock once two of three notaries' accounts take real code
status: confirmed
severity: CRITICAL
justification: "Users can't make a notary vouch, and only two notaries' signatures pay a deposit out or replace a notary."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26724300
contract:
  address: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78#code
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
evidence_level: executed
checks:
- id: notaries
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: notaries()(address[])
  is: ["0x2675404a935724b834a00c16697e53d232f7fcc7", "0x53fb2fc328f7437a546349b21e1d5ccdd811c241", "0xaee664e1e2262ca66bdc27d43977518394e490a5"]
  says: "the three notaries"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, justification, notes]
- id: rotated
  tx: "0xfaef4bfc4f74a446a9f8b7f6e8c5cad237ebfe079a1bf8ac33e3ec3228105220"
  to: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  ok: true
  says: "the notaries were replaced by a call to rotate"
  for: [evidence-3, action, notes]
- id: notaries-before
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: notaries()(address[])
  at: 26723578
  is: ["0x508bdacd672eee77dd31c33c2ee9f8cfbff8d4ec", "0x51a0a98bf17f551e95bf8112960d777afbbf631d", "0x64effac535ea9bccffc15f3df6a6491150731c78"]
  says: "one block earlier three other notaries were stored"
  for: [evidence-3, notes]
- id: pay
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410af4a968de015ca089de3fed9e8c483a13060c93d5a4710e1c6e7e790683d4260cec6c00cf4dd3cb072989fde9401f04e0697ddd8887a0298d46b5ae0d427b6d1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f1a4fa2a85b9e3054d6d469cf6165fe39967e4170b4e693211066f26a04674963aa7813a123183d0bd977df16e88b08ad45bbcdbe803c63b6c14952debdbdd681c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x684dbe925eb5d1bfbe4e9dedf349c56cfe86e34a900bb59015ab6e0f77fe2b92": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  is: "0x"
  says: "with test keys as two of the notaries and 20 USDC in the escrow, a withdrawal they signed goes through from any sender"
  for: [what, evidence-2, justification, notes]
- id: pay-refused
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410af4a968de015ca089de3fed9e8c483a13060c93d5a4710e1c6e7e790683d4260cec6c00cf4dd3cb072989fde9401f04e0697ddd8887a0298d46b5ae0d427b6d1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f1a4fa2a85b9e3054d6d469cf6165fe39967e4170b4e693211066f26a04674963aa7813a123183d0bd977df16e88b08ad45bbcdbe803c63b6c14952debdbdd681c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x684dbe925eb5d1bfbe4e9dedf349c56cfe86e34a900bb59015ab6e0f77fe2b92": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts_with: "0x71036c35"
  says: "the same withdrawal is refused when the signatures recover to accounts that are not notaries"
  for: [what, evidence-2, justification, notes]
- id: rotate-ok
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416be9bb053c81c234f8a2e12f77530772f3a9823fd944b8f997d9129a11c234d72072df2f1207bff65cc043e87b6d1cc49fa5ae4d7b0e71d2303c2132ae2e0fb41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004191aaa235b1191db402f5cb00d4db11d172958a6303fbb4b608ba24068cc0de1b6161cff09e4a3c09b9ebd276e7d9ce7f7d6535f19ce7bf8b3cc59e2a914deb431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
  is: "0x"
  says: "with test keys as two of the notaries, a change of notaries they signed goes through"
  for: [what, evidence-3, justification, action, notes]
- id: rotate-refused
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416be9bb053c81c234f8a2e12f77530772f3a9823fd944b8f997d9129a11c234d72072df2f1207bff65cc043e87b6d1cc49fa5ae4d7b0e71d2303c2132ae2e0fb41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004191aaa235b1191db402f5cb00d4db11d172958a6303fbb4b608ba24068cc0de1b6161cff09e4a3c09b9ebd276e7d9ce7f7d6535f19ce7bf8b3cc59e2a914deb431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x71036c35"
  says: "the same change is refused when the signatures recover to accounts that are not notaries"
  for: [what, evidence-3, justification, notes]
- id: refund
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "refund(uint64,bytes32,bytes32,uint64,bytes,bytes[])"
  says: "a refund takes the notaries' signatures"
  for: [what, notes]
- id: no-owner
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [evidence-3, notes]
- id: usdc
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: cap
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: escrowCap()(uint256)
  is: 50000000
  says: "it takes deposits up to 50 USDC in all"
  for: [notes]
- id: notary-1
  code: "0x2675404a935724b834a00c16697e53d232f7fcc7"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-2
  code: "0x53fb2fc328f7437a546349b21e1d5ccdd811c241"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-3
  code: "0xaee664e1e2262ca66bdc27d43977518394e490a5"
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
reviews:
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: two of three notaries are needed; the pay and rotate simulations pass with two test keys at the block, the real notaries are code-less, and there is no owner or upgrade."
  claims: "aad5fab43f8cd77df63a50e50f40622b2ec8e7c4a3b35b0cfd9f8a080a870f7b"
related:
- contract-f9e8568a-notary-quorum
- contract-a1b3bd40-rotate-signer-before-migrating
- bridgeescrow-d29d3843-rotate-signer-before-migrating
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Every payout, every refund and every change of notaries needs signatures from two of three notaries, checked with ECDSA only. Once two notaries' accounts take real code, deposits lock: users can't make a notary vouch.

## Evidence

- [Two of the three notaries](https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78) must sign each release, refund and withdrawal.
- [Its code](https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78#code) pays on two notaries' signatures, whoever sends them, and refuses signatures that recover to anyone else.
- [This change of notaries](https://etherscan.io/tx/0xfaef4bfc4f74a446a9f8b7f6e8c5cad237ebfe079a1bf8ac33e3ec3228105220) needed the same kind of signatures; there is no owner and no upgrade.

## Reviewer notes

### Mechanism

Unverified code, 10,587 bytes. It equals the code of 0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2 (contract-a1b3bd40-rotate-signer-before-migrating) except for one 32-byte constant, the signing domain of each contract, which stands in two places. Both are later versions of the verified BridgeEscrow at 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186. release, refund, void, withdraw, rotate, setCap and unpause each recover the notaries' signatures and check them against the stored list; deposit, fund and pause are the only other functions that write state. Anyone may submit the signatures. Under the amended EIP-8151 a notary whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. One migrated notary leaves two, who can still rotate.

### Checks

- eth_getCode at block 26,724,300: 10,587 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,724,300: no answer
- Sourcify and Etherscan for 0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78: not verified
- value at block 26,724,300: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover and which write state without it.
- withdraw and rotate were each run twice at the block: signed by two test keys stored as notaries, accepted; with the real notaries stored, refused (SignerNotNotary).
- It holds nothing yet; an address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724300.
- 2026-12-27: filed for #5881.
