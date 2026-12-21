---
id: messenger-203e8785-rotate-signer-before-migrating
format: 2
title: Allbridge messenger validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves to real code; the owner can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  name: Messenger
  project: allbridge
  code: verified
  code_url: https://etherscan.io/address/0x203e8785b4d4312c4152d0c42ba3fa8bd79086da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01a494079dcb715f622340301463ce50cd69a4d0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's key with setPrimaryValidator or setSecondaryValidators before that validator's account
  takes real code.
evidence_level: source
checks:
- id: primary
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  line: 106
  has: 'require(ecrecover(hashedMessage, uint8(v1v2 >> 8), r1, s1) == primaryValidator, "Messenger: invalid primary");'
  says: the first signature must recover to the stored primary validator
  for:
  - evidence-1
  - justification
  - what
- id: secondary
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  line: 107
  has: 'require(secondaryValidators[ecrecover(hashedMessage, uint8(v1v2), r2, s2)], "Messenger: invalid secondary");'
  says: the second signature must recover to a listed secondary validator
  for:
  - evidence-1
  - justification
  - what
- id: recorded
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  line: 111
  has: receivedMessages[message] = 1;
  says: the message is then recorded as received
  for:
  - what
- id: setprim
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  lines:
  - 126
  - 128
  has: primaryValidator = value;
  says: the owner can replace the primary validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsec
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  lines:
  - 133
  - 151
  has: secondaryValidators[newValidators[index]] = true;
  says: the owner can remove and add secondary validators
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  fn: owner()(address)
  is: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  says: the messenger's owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownereoa
  code: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  min: 1000
  says: the owner has sent over a thousand transactions, so it is live
  for:
  - justification
- id: primslot
  storage: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  slot: 4
  is: '0x0000000000000000000000008bcf20def78f3b564894db99d95db43aab76631a'
  says: the primary validator is set at the block
  for:
  - notes
- id: primcode
  code: '0x8bcf20def78f3b564894db99d95db43aab76631a'
  is: empty
  says: the primary validator has no code today
  for:
  - notes
- id: open
  call: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  fn: receiveMessage(bytes32,uint256,bytes32,bytes32,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Messenger: invalid primary'
  says: receiveMessage is not paused and stops at the primary signature check
  for:
  - notes
- id: slot
  storage: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  slot: 8
  is: '0x000000000000000000000000203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  says: the bridge's Allbridge messenger is this address
  for:
  - evidence-2
- id: hasmsg
  source: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  file: contracts/MessengerGateway.sol
  line: 77
  has: return allbridgeMessenger.receivedMessages(message) != 0;
  says: the bridge asks this messenger whether a message was received
  for:
  - evidence-2
- id: canswap
  call: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  fn: canSwap()(uint8)
  is: 0
  says: swaps on the bridge are stopped at the block
  for:
  - evidence-2
- id: start
  source: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  file: contracts/Router.sol
  line: 112
  has: function startSwap() external onlyOwner {
  says: the bridge's owner can start swaps again
  for:
  - evidence-2
- id: bowner
  call: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  fn: owner()(address)
  is: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  says: the bridge has the same owner as the messenger
  for:
  - evidence-2
- id: team
  source: '0x203e8785b4d4312c4152d0c42ba3fa8bd79086da'
  file: contracts/Messenger.sol
  line: 11
  has: This contract implements the Allbridge messenger cross-chain communication protocol.
  says: the verified source names Allbridge
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-203e8785, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Allbridge Messenger: a message counts as received only with plain-ecrecover signatures of the stored
    primary validator and a listed secondary validator, no ERC-1271; the live owner (over 1,000 transactions) can
    replace either with setPrimaryValidator or setSecondaryValidators. Migration notice, PQ-17, INFORMATIONAL. Refuter
    agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveMessage needs ecrecover of the primary and a secondary validator (Messenger.sol:106-107), both owner-settable (126,133) by a live EOA owner; open call shows the path live"
  claims: "f6056d1e71d69ff521d2cc41784c72adc26ceca05e9d4c2edaa5e2c382262bbc"
related: []
---

## What happens

Allbridge's messenger marks a message received only with ECDSA signatures of its primary validator and a listed secondary one. A validator whose account takes real code stops counting until the owner replaces its key; an EIP-7702 delegation keeps working.

## Evidence

- [receiveMessage](https://etherscan.io/address/0x203e8785b4d4312c4152d0c42ba3fa8bd79086da#code) recovers both signatures with ecrecover; the owner can replace either validator.
- The [Allbridge bridge](https://etherscan.io/address/0x609c690e8f7d68a59885c9132e812eebdaaf0c9e#code) reads this messenger and has swaps stopped; its owner can start them again.

## Reviewer notes

### Mechanism

receiveMessage (Messenger.sol 97-114) hashes the message, requires ecrecover of the first signature to equal the stored primaryValidator (line 106, storage slot 4, 0x8bcf20de at the block, an account with no code and nonce 0) and ecrecover of the second to be in the secondaryValidators mapping (line 107), checks the destination chain byte and sets receivedMessages[message] = 1. Nothing else writes receivedMessages and there is no pause: a call with empty signatures reverts with 'Messenger: invalid primary'. setPrimaryValidator (126) and setSecondaryValidators (133) are onlyOwner; the owner 0x01a49407 is an account with no code and nonce 1637. Bridge 0x609c690e reads receivedMessages through hasReceivedMessage (MessengerGateway 77) before paying in receiveTokens; its slot 8 holds this messenger and canSwap is 0 at the block, which its owner (the same account) can lift with startSwap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: receiveMessage has none (lines 106-107).
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards the remaining gas.
- Ruled out: a direct path: the contract's functions are sendMessage, receiveMessage, withdrawGasTokens, setPrimaryValidator, setSecondaryValidators, setOtherChainIds, setGasUsage, setGasOracle, getTransactionCost and Ownable's; none marks a message received without the two signatures.
- Ruled out: the secondary validators are a mapping and were not listed; listing them needs the SecondaryValidatorsSet logs and the constructor arguments.
- Ruled out: the bridge's exposure to forged validator keys is carded separately (bridge-609c690e-validator-signatures); the bridge's Wormhole messenger is a second path not judged here.
- Ruled out: copies: none at the block in the copies table.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
