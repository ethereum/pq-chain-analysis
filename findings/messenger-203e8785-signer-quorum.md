---
id: messenger-203e8785-signer-quorum
format: 2
title: "Allbridge messenger confirms messages on two ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys fake a message once swaps restart; nothing shows that no transfer waits behind the stop."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  name: "Messenger"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x203e8785b4d4312c4152d0c42ba3fa8bd79086da#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the bridge's ownership from the key 0x01a49407 to a post-quantum account, and point it to a messenger that checks such signatures."
evidence_level: source
checks:
- id: "primary"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  line: 106
  has: "require(ecrecover(hashedMessage, uint8(v1v2 >> 8), r1, s1) == primaryValidator, \"Messenger: invalid primary\");"
  says: "the first signature must recover to the stored primary validator"
  for:
  - evidence-1
  - what
- id: "secondary"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  line: 107
  has: "require(secondaryValidators[ecrecover(hashedMessage, uint8(v1v2), r2, s2)], \"Messenger: invalid secondary\");"
  says: "the second signature must recover to a listed secondary validator"
  for:
  - evidence-1
  - what
- id: "setprim"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  lines: [126, 128]
  has: "primaryValidator = value;"
  says: "the owner can replace the primary validator"
  for:
  - evidence-1
  - justification
  - action
- id: "setsec"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  lines: [133, 151]
  has: "secondaryValidators[newValidators[index]] = true;"
  says: "the owner can remove and add secondary validators"
  for:
  - evidence-1
- id: "slot"
  storage: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  slot: 8
  is: "0x000000000000000000000000203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  says: "the bridge's Allbridge messenger is this address"
  for:
  - evidence-2
- id: "hasmsg"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/MessengerGateway.sol"
  line: 77
  has: "return allbridgeMessenger.receivedMessages(message) != 0;"
  says: "the bridge asks this messenger whether a message was received"
  for:
  - evidence-2
  - what
- id: "canswap"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  fn: "canSwap()(uint8)"
  is: 0
  says: "swaps on the bridge are stopped at the block"
  for:
  - evidence-2
  - what
- id: "start"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/Router.sol"
  line: 112
  has: "function startSwap() external onlyOwner {"
  says: "the bridge's owner can start swaps again"
  for:
  - evidence-2
- id: "recorded"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  line: 111
  has: "receivedMessages[message] = 1;"
  says: "the message is then recorded as received"
  for:
  - what
- id: "owner"
  call: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  fn: "owner()(address)"
  is: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  says: "the messenger's owner at the block"
  for:
  - justification
  - action
- id: "team"
  source: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  file: "contracts/Messenger.sol"
  line: 11
  has: "This contract implements the Allbridge messenger cross-chain communication protocol."
  says: "the verified source names Allbridge"
  for:
  - notes
- id: "ownereoa"
  code: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: "empty"
  says: "the owner is an account with no code"
  for:
  - notes
  - justification
- id: "ownernonce"
  nonce: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  min: 1000
  says: "the owner has sent over a thousand transactions, so it is live"
  for:
  - notes
  - justification
- id: "primslot"
  storage: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  slot: "4"
  is: "0x0000000000000000000000008bcf20def78f3b564894db99d95db43aab76631a"
  says: "the primary validator is set at the block"
  for:
  - notes
  - justification
- id: "primcode"
  code: "0x8bcf20def78f3b564894db99d95db43aab76631a"
  is: "empty"
  says: "the primary validator has no code today"
  for:
  - notes
  - justification
- id: "open"
  call: "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da"
  fn: "receiveMessage(bytes32,uint256,bytes32,bytes32,bytes32,bytes32)()"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"]
  reverts_with: "Messenger: invalid primary"
  says: "receiveMessage is not paused and stops at the primary signature check"
  for:
  - notes
  - justification
- id: "bowner"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  fn: "owner()(address)"
  is: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  says: "the bridge has the same owner as the messenger"
  for:
  - notes
  - justification
- id: "receive-gated"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/Bridge.sol"
  line: 132
  has: "external payable override whenCanSwap {"
  says: "the bridge pays out a received message only while swaps are on"
  for:
  - what
  - notes
- id: "waiting-read"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f0baaad0dbed19e4e348d6274daa06848970e996/closed-paths/README.md"
  says: "the record of the count: every recorded message was paid out"
  for: [justification, notes]
- id: "set-messenger"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/MessengerGateway.sol"
  line: 27
  has: "function setAllbridgeMessenger(Messenger allbridgeMessenger_) external onlyOwner {"
  says: "the bridge's owner can point it to another messenger"
  for: [action, notes]
- id: "bowner-key"
  nonce: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  min: 1670
  says: "that owner has sent transactions, so its public key is known"
  for: [action, notes]
- id: "bowner-hand"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: "0x"
  says: "the bridge's owner can hand its role to another account"
  for: [action, notes]
- id: "bowner-hand-other"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a261d8-b065-7686-84b2-a0cefe093544"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim backed by checks at the block: two-key receive path, swaps stopped behind whenCanSwap, owner replaces keys only; MEDIUM matches step 3."
  claims: "79ac68b1ce94f847d5a4308eb3c6abcb37a74f5a3691a1a57313b57c3d1a1f39"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveTokens carries whenCanSwap and canSwap is 0 at the block, so nothing is released; only the owner restarts swaps. LOW per step 1."
  claims: "d0b9d628d70a4e3c842cbeadc52596e0ed1c640d05ba045491c04e0e5bfaf528"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at 26,700,000; guard (canSwap 0) and owner-only startSwap are read, nobody-waits is not shown (record leaves unrecorded transfers unread), so MEDIUM as if open."
  claims: "003bc93eb6bc4a2521ea59f06b0b449967ce7e0c3463e943cebc4dfea3884d2b"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two-ECDSA-key messenger the Allbridge bridge reads; swaps stopped at the block (canSwap 0), live plain-key owner can restart them; MEDIUM fits the #5908 closed-path ruling; 22 checks ok."
  claims: "721fd963fd19533a5dcc7f5e391445289cc11e94a06970f393dbc870cf348310"
related:
- messenger-203e8785-rotate-signer-before-migrating
---

## What happens

Allbridge's bridge pays out on messages that this contract marks as received. It needs the primary validator's ECDSA signature and one secondary validator's. A quantum attacker who derives both keys can fake a message once swaps are on again.

## Evidence

- [receiveMessage](https://etherscan.io/address/0x203e8785b4d4312c4152d0c42ba3fa8bd79086da#code) recovers both signatures with ecrecover; the owner can replace either validator.
- The [Allbridge bridge](https://etherscan.io/address/0x609c690e8f7d68a59885c9132e812eebdaaf0c9e#code) reads this messenger and has swaps stopped; its owner can start them again.

## Reviewer notes

### Mechanism

The bridge pays out only when this messenger has recorded the message, and only while swaps are on: receiveTokens carries whenCanSwap, and canSwap is 0 at the block, so the path is dormant. The owner, a live key account that also owns the bridge, can start swaps and replace the validators with other keys. receiveMessage has no pause; the primary validator is a key without code. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): the stop also refuses the payout of a transfer already sent. All 262 messages recorded here from block 25,500,000 to the stop in July 2026 were paid out. Whether a transfer was sent on another chain and never recorded here is not known; none was found. A read of every other chain's transfers to Ethereum before the stop, each recorded here, would make it LOW. The owner can only name other ECDSA validators here; the fix is a new messenger that the bridge points to.

Who can reopen it: the bridge's owner 0x01a49407, a plain account that also owns this messenger. Whoever derives its key can start swaps and name other validators, or another messenger (set-messenger), so the action moves the ownership (bowner-hand).

### Checks

- eth_getCode at block 26,700,000: 3,977 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x01a494079dcb715f622340301463ce50cd69a4d0
- Sourcify for 0x203e8785b4d4312c4152d0c42ba3fa8bd79086da: verified, name Messenger
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the swap flag, the receive guard, the primary validator and the owner read at the block; re-rated MEDIUM to LOW (exposure rubric, step 1): swaps are stopped, so a forged message releases nothing at the block; impact set to liveness.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): nothing shows that no transfer is waiting; none was found. skylenet's earlier lead (#1435) added as a source.
- 2026-12-28: the owner's plain key added to the action (the census's clarification of 05:04 UTC on #5908).
