---
id: contract-d9b20cfe-wallets-fixed-signers
format: 2
title: Wallet holding 15 ETH locks once three of its five fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing replaces a signer; the owners must move the funds before three take real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  code: decompiled
  code_url: code/0xe87399cf8ece0316801a03f240c68d07c89fe538a0f829f6f3ed13e14e5a373f.sol
  copies: 6
  family: 45ff45a3e933966c3196581aa34c515f
  upgradeable: 'no'
value:
  usd: 27068
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a wallet with replaceable signers before a third of the five signers moves its account
  to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  has: 6080604052600436106100615763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e88114610063578063aa5df9e21461008a578063affed0e0146100be578063f12d394f146100d357
  says: the dispatcher lists four functions (threshold, ownersArr, nonce, execute); none writes the signers
  for:
  - action
  - justification
  - what
- id: exec
  selector: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes)
  says: the wallet acts through execute, which takes the signers' v, r, s values
  for:
  - evidence-1
  - what
- id: thr
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: threshold()(uint256)
  is: '3'
  says: three signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: len
  storage: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the signer list has five entries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o0
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: ownersArr(uint256)(address)
  args:
  - '0'
  is: '0x1f16fad5c48617784c751b37f84a41245a5335c9'
  says: signer 1
  for:
  - what
- id: o1
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: ownersArr(uint256)(address)
  args:
  - '1'
  is: '0x32f03c961718edc8fd303a4269d6fd005062d5a8'
  says: signer 2
  for:
  - what
- id: o2
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: ownersArr(uint256)(address)
  args:
  - '2'
  is: '0x4987b8b16ca131a4cbdd4ee7bd8e928438122b7f'
  says: signer 3
  for:
  - what
- id: o3
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: ownersArr(uint256)(address)
  args:
  - '3'
  is: '0x60218acb01ce49dbd2df707f3322c8bab37df4c5'
  says: signer 4
  for:
  - what
- id: o4
  call: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: ownersArr(uint256)(address)
  args:
  - '4'
  is: '0xfe755479e466527ae664482623ead358eb4c0021'
  says: signer 5
  for:
  - what
- id: c0
  code: '0x1f16fad5c48617784c751b37f84a41245a5335c9'
  is: empty
  says: signer 1 holds no code
  for:
  - evidence-2
- id: c1
  code: '0x32f03c961718edc8fd303a4269d6fd005062d5a8'
  is: empty
  says: signer 2 holds no code
  for:
  - evidence-2
- id: c2
  code: '0x4987b8b16ca131a4cbdd4ee7bd8e928438122b7f'
  is: empty
  says: signer 3 holds no code
  for:
  - evidence-2
- id: c3
  code: '0x60218acb01ce49dbd2df707f3322c8bab37df4c5'
  is: empty
  says: signer 4 holds no code
  for:
  - evidence-2
- id: c4
  code: '0xfe755479e466527ae664482623ead358eb4c0021'
  is: empty
  says: signer 5 holds no code
  for:
  - evidence-2
- id: n0
  nonce: '0x1f16fad5c48617784c751b37f84a41245a5335c9'
  is: 0
  says: signer 1 never sent a transaction (presumed live)
  for:
  - notes
- id: used
  storage: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  slot: '0x0'
  is: '0x00000000000000000000000000000000000000000000000000000000000000fc'
  says: the wallet has executed 252 signed calls
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  is: '15000002063577777777'
  says: the wallet holds 15 ETH
  for:
  - evidence-2
- id: tx1
  tx: '0x54ee759a7c7a6171e8243d365e95129602fdeaac6f8a2f35fce79d9136d9bba3'
  to: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  ok: true
  says: a real execute call to this wallet succeeded
  for:
  - evidence-1
- id: no1271a
  selector: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d9b20cfe, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-5 wallet: execute() recovers owners in strictly increasing order against isOwner;
    the only SSTORE is the nonce, so owners are fixed; no ERC-1271, no caller path. It locks once three owners take
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate (bytecode); the row''s value covers 5 other copies
    with their own signers, not reviewed. Refuter agreed with no objection (read the disassembly).'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet runs any call once 3 of its 5 fixed signers sign it with ECDSA; anyone can relay it. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so three signers taking real code lock it.

## Evidence

- [A real execute](https://etherscan.io/tx/0x54ee759a7c7a6171e8243d365e95129602fdeaac6f8a2f35fce79d9136d9bba3) on this wallet passed on its signers' ECDSA signatures.
- [The wallet](https://etherscan.io/address/0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55) holds 15 ETH and needs 3 of 5 signers; none holds code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler's flow is unreliable here). The dispatcher has four functions: threshold() (slot 1, 3 at the block), ownersArr(uint256) (array at slot 3, length 5), nonce() (slot 0, 252) and execute(uint8[],bytes32[],bytes32[],address,uint256,bytes). execute recovers threshold signatures over a hash of this address, the destination, value, data and nonce, with the recovery call forwarding all gas, and requires each recovered address to be flagged in the owner mapping (slot 2) and higher than the previous one; it then increments nonce (the only SSTORE in the runtime) and calls the destination with all gas. The owner flags, the array and the threshold are written only by the constructor, so no signer can be replaced. The five signers hold no code and have sent no transaction (nonce 0), so they are presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a direct-call path for a signer: the runtime has no CALLER opcode; only recovered signatures count, so a signer with real code cannot approve by sending the transaction itself.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a function that replaces a signer or the threshold: the only SSTORE increments nonce.
- Ruled out: an upgrade: no proxy and no DELEGATECALL in the runtime.
- Ruled out: a fixed gas amount for the recovery: both CALLs take GAS, forwarding all remaining gas.
- Ruled out: that this card speaks for the 5 other addresses with this code: each has its own signers and balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
