---
id: simplemultisig-0aa8799e-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: confirmed
severity: CRITICAL
justification: "Two owners' real code locks the third owner's funds; the owners and executor are fixed, so no update exists."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  code: bytecode
  code_url: https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code
  copies: 2
  family: 1962edbaa1555910e20f3a308bd9b75b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Have two owners sign and the executor send funds to a wallet whose owners can change before a second owner's
  account takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 60806040526004361061007e575f3560e01c8063b72a33f21161004d578063b72a33f21461014d578063c0ee0b8a14610177578063c34c08e51461019f578063feae6b39146101c95761007f565b80632f54bf6e1461008157806342cde4e8146100bd578063aa5df9e2146100e7578063affed0e0146101235761007f565b5b
  says: the dispatcher compares exactly eight selectors, execute among them, and stops on any other call
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 5b60045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610341575f5ffd5b
  says: execute requires the caller to equal the address held in slot 4, the executor, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 5b5f548110156105cf575f6001848e848151811061047857610477610df7565b
  says: the signature loop pushes precompile address 1 for each recovery
  for:
  - evidence-1
  - what
- id: staticcall
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 6020604051602081039080840390855afa
  says: each recovery calls the precompile with all remaining gas
  for:
  - what
- id: increasing
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 6020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561057f57
  says: each recovered address must be greater than the previous one, or the call takes the revert path
  for:
  - evidence-1
  - what
- id: owner-map
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 60035f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff165b
  says: the recovered address must be flagged in the owner mapping at slot 3
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 81600582601481106108105761080f610df7565b5b01819055505050
  says: the runtime's only storage write sets the nonce window at slot 5, so owners, threshold and executor are
    fixed after construction
  for:
  - evidence-3
  - justification
  - what
- id: payout
  bytecode: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  has: 5f6040518083038185875af1
  says: the payout calls the destination with all remaining gas, not a fixed stipend
  for:
  - what
- id: executor-sends
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  data: '0xfeae6b390000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000007c74a1dbd7339c8135e4a6165e2c69356e5ad6db0000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000215be46db0ea4a8cba9222365c665263a991a3ff205a6fe10fe1f71cf6cd4a3beb2b48c162f2ac1fe1baadea64d365f39d793c4386503a38e56ae0962e982116e000000000000000000000000000000000000000000000000000000000000000276a3ad7e58a4b03aa1b0d0690b9751caa3f51a67ad3a7cfe2f7d1fab0a7054923371338eebbbed56ecb3ad0dfd27f25ddd2cb6f766a060b9f9b01c5539977ec800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  reverts_with: Too low nonce
  says: the executor passes the caller gate and reaches the nonce check, which rejects the already-used nonce
  for:
  - evidence-1
  - justification
  - what
- id: not-executor
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  data: '0xfeae6b390000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000007c74a1dbd7339c8135e4a6165e2c69356e5ad6db0000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000215be46db0ea4a8cba9222365c665263a991a3ff205a6fe10fe1f71cf6cd4a3beb2b48c162f2ac1fe1baadea64d365f39d793c4386503a38e56ae0962e982116e000000000000000000000000000000000000000000000000000000000000000276a3ad7e58a4b03aa1b0d0690b9751caa3f51a67ad3a7cfe2f7d1fab0a7054923371338eebbbed56ecb3ad0dfd27f25ddd2cb6f766a060b9f9b01c5539977ec800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: the same call from another sender is rejected at the caller gate with no reason
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nown
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: nOwners()(uint256)
  is: 3
  says: the wallet has three owners
  for:
  - what
- id: o0
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x0f6ab7482762c5de53ae09764c858adab025ac8c'
  says: owner 0
  for:
  - action
  - what
- id: o1
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x141ee13cd17188d55878207c0815eed575fe31b4'
  says: owner 1
  for:
  - action
  - what
- id: o2
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x20c31ba0e7b080794798e49433cbd6e624468491'
  says: owner 2
  for:
  - action
  - what
- id: o3
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - what
- id: exec
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: executor()(address)
  is: '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  says: the executor at the block
  for:
  - action
  - what
- id: exnotown
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: isOwner(address)(bool)
  args:
  - '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  is: false
  says: the executor is not an owner
  for:
  - what
- id: ce
  code: '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  is: empty
  says: the executor has no code
  for:
  - action
- id: c0
  code: '0x0f6ab7482762c5de53ae09764c858adab025ac8c'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x141ee13cd17188d55878207c0815eed575fe31b4'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0x20c31ba0e7b080794798e49433cbd6e624468491'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: tx
  tx: '0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be'
  to: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0aa8799e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified SimpleMultisig: 2 of 3 fixed owners (no code) sign with ECDSA; the executor gate is
    separate from the signature check; no setter. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a29996-0694-73da-bc6d-635ac760fed2, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode and the executor/non-executor probes show only the fixed executor can send execute, so the owners' accounts cannot run first to vouch; the only SSTORE is the nonce window, and every check re-ran at the block."
  claims: "1a781d9f9020a5a6411c0a90277b30adb8d200d21df566b1809cd97363c5a891"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "32cad0d79997eeef4f557d6416b83bd326af3f0e5893598483727eb8215957ae"
related: []
---

## What happens

This wallet runs a call only when two of its three fixed owners sign with ECDSA and its executor sends it. Only the executor can send execute, so an owner's account code cannot run first to vouch. Once two owners take real code, the third owner's funds lock. A 7702 delegation still recovers.

## Evidence

- [execute](https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code) recovers two owner signatures with ecrecover and requires the caller to be the executor stored in slot 4.
- [A signed execute](https://etherscan.io/tx/0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be) succeeded; its three owners hold no code.
- The runtime's only [storage write](https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code) sets the nonce window, so owners, threshold and executor are fixed.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly; no explorer serves this contract's source. The dispatcher has eight selectors; execute is 0xfeae6b39. execute requires msg.sender to equal the address in slot 4 (the executor), checks the nonce window, then for two signatures calls ecrecover (precompile 1, all remaining gas) and requires each recovered address to exceed the previous one and be flagged in the owner mapping at slot 3, then calls the destination with the value (CALL with GAS). The only SSTORE writes the nonce window at slot 5, so the owners, threshold and executor are fixed after construction. The executor is not an owner, and only it can send execute, so an owner's account code cannot run first in that transaction to vouch. An owner with an EIP-7702 delegation still recovers.

Rated CRITICAL (R3/R4, the owner, 2026-12-25): two owners' real code locks the third owner's funds, and the fixed code has no update path.

### Checks

- Amended EIP-8151: the owners lose and only the fixed executor sends the call that checks their signatures (gate, executor-sends, not-executor), so their account code cannot run first to vouch: unfixed: no-vouch.
- Source: no explorer serves this contract's source, so this card is judged from bytecode and on-chain checks.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: execute recovers with ecrecover only.
- Ruled out: a way to replace owners, threshold or executor: the runtime's only SSTORE writes the nonce window at slot 5.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS.
- Ruled out: a 2,300-gas lock: the payout CALL forwards all remaining gas to the destination the owners sign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted under the amended EIP-8151: only the fixed executor sends the call that checks the owners' signatures, so their accounts cannot run first to vouch; the card stays with unfixed: no-vouch, judged from bytecode and on-chain checks because no explorer serves the source.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25): two owners' real code locks the third owner's funds; no update path exists.

