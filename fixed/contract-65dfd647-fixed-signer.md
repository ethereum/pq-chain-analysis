---
id: contract-65dfd647-fixed-signer
format: 2
title: Payment channel counterparty loses if the fixed signator takes real code
status: candidate
severity: INFORMATIONAL
justification: The counterparty submits the fixed signator's signatures and loses; only the signator's account can vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 796
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Settle the counterparty's signed payments and withdraw the rest before the signator's account takes real code.
evidence_level: bytecode
checks:
- id: sig-cmp
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 6001549091506001600160a01b03808316610100909204161461
  says: after the recovery, the result must equal the address held above the lowest byte of slot 1, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-msg
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 4d657373616765207369676e6572206d757374206265207369676e61746f7220746f2074686973206368616e6e656c
  says: 'the revert reason of that comparison: Message signer must be signator to this channel'
  for:
  - evidence-1
  - justification
  - what
- id: signator
  storage: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  slot: 1
  is: '0x00000000000000000000002907a684c82b67129fc01cc68dd7630a0ad49c8600'
  says: the signator, above the pause flag in slot 1
  for:
  - evidence-2
  - justification
  - what
- id: recover-gas
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 60019260a0808401939192601f1981019281900390910190855afa
  says: the recovery is a static call to the precompile at address 1 with all the gas left, not a fixed amount
  for:
  - what
- id: dispatch
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 60003560e01c8063074540da146100fe5780631f69565f146101d657806329f1c849146102275780633f4ba83a146102fd57806346fbf68e146103125780635c975abb146103595780636ef8d66d1461036e57806382dc1ec4146103835780638456cb59146103b6578063e4860339146103cb578063f54d853914610410575b
  says: 'the whole dispatcher: eleven selectors (three exits, two views of balances and counters, six pause and pauser-role
    functions)'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sel-withdraw
  selector: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  fn: withdraw(address,address,uint256,uint256,bytes)
  says: selector 0x074540da is withdraw(token, recipient, amount, nonce, signature)
  for:
  - action
  - evidence-1
- id: sel-settle-withdraw
  selector: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  fn: settleAndWithdraw(address,address,uint256,uint256,bytes)
  says: selector 0x29f1c849 is settleAndWithdraw(token, recipient, amount, nonce, signature)
  for:
  - action
  - evidence-1
- id: sel-settle
  selector: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  fn: settle(address,uint256,uint256,bytes)
  says: selector 0xf54d8539 is settle(token, amount, nonce, signature)
  for:
  - action
  - evidence-1
- id: caller
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 5b6002546001600160a01b0316331461
  says: settle and settleAndWithdraw require the caller to be the address in slot 2, the counterparty
  for:
  - action
  - justification
  - what
- id: counterparty
  storage: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  slot: 2
  is: '0x0000000000000000000000003ef230bc8eee62fb65f137b59381b6c7a1d0c859'
  says: the counterparty, the only caller of settle
  for:
  - action
  - what
- id: timelock
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 6003546301fe348001
  says: withdraw compares the block time with slot 3 plus 33,436,800 seconds, 387 days
  for:
  - action
- id: lastuse
  storage: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000062f44cdb'
  says: the time of the last payout; 387 days after it fell in September 2023
  for:
  - action
  - what
- id: pause-off
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 6001805460ff19169055
  says: unpause clears only the lowest byte of slot 1 and keeps the signator bytes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-on
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 6001805460ff191681179055
  says: pause sets only the lowest byte of slot 1 and keeps the signator bytes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector isValidSignature(bytes32,bytes) is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 20c13b0b
  absent: true
  says: the legacy selector isValidSignature(bytes,bytes) is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: signator-code
  code: '0xd2ffe8f8f98b162f02140611e49c87de043021d5'
  is: empty
  says: the signator's account has no code at the block
  for:
  - evidence-2
  - justification
- id: signator-nonce
  nonce: '0xd2ffe8f8f98b162f02140611e49c87de043021d5'
  is: 0
  says: the signator has sent 0 transactions
  for:
  - evidence-2
- id: paused
  call: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: settle-topic
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 89e690b1d5aaae14f3e85f108dc92d9ab3763a58d45aed8b59daedbbae8fe794
  says: the code holds the event topic of Settle(address,uint256,uint256,uint256)
  for:
  - notes
- id: withdraw-topic
  bytecode: '0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d'
  has: 457f950b75085c30ff780acd57bde642ff1316cc4aad9f286af2c1ffc4163a78
  says: the code holds the event topic of Withdraw(address,uint256,address,uint256)
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: More than 387 days have passed since the channel's last payout, so the signator's account can send withdraw itself and take back what the counterparty has not settled, without migrating. Migrating takes nothing new from the counterparty (AGENTS.md, a channel past its timeout). What is left is the signator's own exit: it sends the call and its own account vouches. The lead agreed on #5142 (13:55 UTC)."
related:
- contract-859f912e-fixed-signer
---

## What happens

The counterparty settles this channel's payments by sending the signator's signatures; that key is fixed at deployment. If its account takes real code, the counterparty loses unsettled payments from what the channel holds: a warm signer does not help, and only the signator's own account can vouch.

## Evidence

- The [code](https://etherscan.io/address/0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d#code) of all three exits reverts unless the signature recovers to the stored signator, and it never asks a signer contract.
- The [signator](https://etherscan.io/address/0x07a684c82b67129fc01cc68dd7630a0ad49c8600) has no code and has sent 0 transactions; the contract has no function that replaces it.

## Reviewer notes

### Mechanism

Same runtime code as the card contract-859f912e-fixed-signer (unverified, read from opcodes). Slot 1 holds the pause flag and the signator; slot 2 the counterparty; slot 3 the last payout time. settle and settleAndWithdraw require the counterparty as caller; withdraw needs only the signature once 387 days have passed since slot 3, which here was in September 2023. Each recovers the signature with all gas and reverts unless it equals the signator; nothing writes slot 1 but the pause bit. At the block the signator is 0x07a684c82b67129fc01cc68dd7630a0ad49c8600 (no code), the counterparty 0x3ef230bc8eee62fb65f137b59381b6c7a1d0c859, not paused. The counterparty sends the signatures and loses; only the signator's own account could vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 5,311 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x65dfd6476f3585ce0c555bd60d3f3ab888b8a98d: not verified
- value at block 26,690,000: 0.26 ETH + 1 priced token = $796
- Not read: how much of what the channel holds the counterparty is owed.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-859f912e-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: moved to fixed/ (#5142): the channel is past its 387-day timeout, so only the signator's own exit is left, and it can vouch.
