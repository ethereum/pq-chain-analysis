---
id: rootchain-18c3a22f-signature-rechecked
format: 2
title: "Plasma payers retake spent deposits once their account takes real code"
status: candidate
severity: CRITICAL
justification: "A payer deposit-exits while still an EOA, then takes code; the payee's challenge needs the payer's signature and fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  name: "RootChain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code
  proxy_of:
  copies: 3
  family: "0x79a682b7e4b2aa9cf72f4427aac72939709f158a419f60c52137f1dabd9398ff"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have users exit received coins and deposits before any payer's account takes code; no upgrade path exists."
evidence_level: source
checks:
- id: exit-open-deposited
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [800, 800]
  has: "isState(slot, State.DEPOSITED)"
  says: the coin stays DEPOSITED on the root chain while it is spent on the child chain, so the payer can open the deposit exit after spending it
  for: [what, evidence-1, justification]
- id: exit-caller
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [802, 802]
  has: "require(msg.sender == exitingTxBytes.getOwner());"
  says: only the exiting transaction's owner can start the exit
  for: [what]
- id: deposit-own-sig
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1194, 1194]
  has: 'require(txData.hash.ecverify(signature, txData.owner), "Invalid signature");'
  says: a deposit exit needs the deposit transaction signed by its owner, the depositor, so the payer can open one while still an EOA
  for: [what, justification, whose]
- id: exit-owner-set
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [865, 865]
  has: "owner: msg.sender"
  says: the exit's owner is whoever opened it, the payer
  for: [what]
- id: exit-state-exiting
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [873, 873]
  has: "c.state = State.EXITING;"
  says: an exit puts the coin in EXITING, so the payee cannot open its own exit while the payer's deposit exit stands
  for: [what, justification]
- id: exit-last-owner
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1215, 1215]
  has: 'require(exitingTxData.hash.ecverify(signature, prevTxData.owner), "Invalid signature");'
  says: a spend exit recovers, again at exit time, the exiting spend's signature and requires it to match the previous owner, the payer
  for: [what, justification]
- id: challenge-between-sig
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1114, 1114]
  has: 'require(txData.hash.ecverify(signature, coins[slot].exit.prevOwner), "Invalid signature");'
  says: "challengeBetween (line 1074) runs checkBetween (line 1097), which needs the challenging transaction signed by the exit's previous owner"
  for: [notes]
- id: challenge-owner-sig
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1121, 1121]
  has: 'require(txData.hash.ecverify(signature, coins[slot].exit.owner), "Invalid signature");'
  says: "challengeAfter (1088) runs checkAfter (1119): a direct spend of the exit's block signed by the exit's owner, the payer"
  for: [what, evidence-2, justification]
- id: ecrecover-precompile
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [283, 287]
  has: "return ecrecover("
  says: the recovery calls the ecrecover precompile only, so a signer whose account has real code recovers to nothing
  for: [what, evidence-2]
- id: finalize-owner
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [898, 898]
  has: "coin.owner = coin.exit.owner;"
  says: an unchallenged matured exit finalizes to the exit's owner, the payer
  for: [what, evidence-3, justification]
- id: withdraw-pays
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [955, 955]
  has: "msg.sender.transfer(denomination);"
  says: withdraw pays the coin's denomination to its owner
  for: [evidence-3]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  is: "0"
  says: the contract holds 0 ETH at the block
  for: [evidence-3]
- id: copy-2564e6
  code: "0x2564e6f956b7f6d809d6d71c8dafbcfba776f804"
  is: contract
  bytes: 16627
  says: "the second deployment runs the same 16,627 bytes at the block (keccak 0x79a682b7e4b2aa9cf72f4427aac72939709f158a419f60c52137f1dabd9398ff)"
  for: [notes]
- id: copy-79cef9
  code: "0x79cef9d439d8717b038d130bdbe9cc3de40bd7dc"
  is: contract
  bytes: 16627
  says: "the third deployment runs the same 16,627 bytes at the block (keccak 0x79a682b7e4b2aa9cf72f4427aac72939709f158a419f60c52137f1dabd9398ff)"
  for: [notes]
sources:
- who: "parithosh:01a25f3a-cd7a (Zhipu GLM)"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A payer signs a spend to a payee, then opens the deposit exit on the root chain while still an EOA and takes code. The payee's only challenge rechecks the payer's signature over that spend, which no longer recovers, so the exit matures and the payer withdraws the deposit it had spent.

## Evidence

- [startExit](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) takes the coin while it sits DEPOSITED (line 800); a deposit exit needs only the depositor's own signature (line 1194).
- [The challenges](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) need the exit's prevOwner's (line 1114) or the exit owner's signature (line 1121); recover calls the ecrecover precompile only (lines 283-287).
- [The contract](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) holds 0 ETH at the block; an unchallenged exit finalizes to the payer (line 898) and withdraw pays the coin out (line 955).

## Reviewer notes

### Mechanism

The coin sits DEPOSITED on the root chain while it is spent on the child chain (800), so a payer can exit it after spending. startExit (792-810) takes only the exiting transaction's owner's call (802); a deposit exit needs the deposit transaction signed by its owner, the depositor (1194). The exit's owner is whoever opened it (865) and the coin goes to EXITING (873), so the payee cannot exit while the payer's exit stands. challengeBetween (1066-1076) runs checkBetween (1097-1117): the challenging transaction must sit between the exit's blocks (1107-1110) and be signed by the exit's prevOwner (1114). challengeAfter (1078-1090) runs checkAfter (1119-1125): a direct spend of the exit's block (1123) signed by the exit's owner (1121) — exactly the payee's spend of a deposit.

The attack, in order: the payer signs the spend and the payee serves it; the payer opens the deposit exit, signing while still an EOA (1194); the payer's account takes code. The payee's challengeAfter then needs the payer's signature through recover (264-288), which calls the ecrecover precompile only (283) — it fails for an account with real code. The spend sits at the exit's exitBlock, so checkBetween cannot use it. The exit matures (888), finalizes to the payer (898), and withdraw pays the payer the coin's denomination (946-955). A payee who relied on the payer's signed spend loses the payment; the payee's own exit dies the same way (1215). Same outcome as the settled PlasmaMVP card (0x0cdd78c3, PQ-15, CRITICAL funds-loss): a payer takes back a deposit it has spent.

The three deployments run the same code: eth_getCode at 26,650,000 gives 16,627 bytes at 0x18c3a22f…, 0x2564e6f9… and 0x79cef9d4…, each with keccak 0x79a682b7…98ff. Not a proxy and no upgrade path (Checks), so no update path exists; the party that relied on the signature loses, which rates CRITICAL.

### Checks

- eth_getCode at block 26,650,000: 16,627 bytes; not a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, no DELEGATECALL, no upgrade selector
- owner() and admin() at the block: no answer
- Sourcify/Blockscout/Routescan: verified, name RootChain
- value at the block: 0 ETH + 0 priced tokens = $0

### Questions

- Deposits of unpriced tokens are not established; only ETH was read at the block (0 on all three deployments).
- No team is known; the code resembles the 2018 kfichter/plasma-mvp RootChain but no project is established.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-19: re-read for skylenet's review of #3527: the deposit-exit-then-migrate attack stands — startExit while still an EOA (802, its own signature 1194), then code kills challengeAfter (1121) but not the exit. Challenge names corrected: line 1114 is checkBetween (prevOwner), line 1121 is checkAfter (owner). Re-rated HIGH funds-locked to CRITICAL funds-loss (a party that relied on the signature loses; no update path); whose: users; copies 3, family 0x79a682b7…98ff.
