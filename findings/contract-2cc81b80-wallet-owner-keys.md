---
id: contract-2cc81b80-wallet-owner-keys
format: 2
title: 'Wallet with five fixed ECDSA signers: forging three of their keys moves its ETH'
status: candidate
severity: CRITICAL
justification: Three of five forged signer keys take everything; nothing changes the signers, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code
  copies: 31
  family: daae40664b3ee8373c01a402cdc2362c
  upgradeable: 'no'
value:
  usd: 47979732
  basis: held
activity:
  txs_90d: 14
impact: funds-loss
action: Have three signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop
  using this one.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 600186828585604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1
  says: each signature is recovered by a call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 6041955085600354028a51141515610cd357600080fd5b
  says: the signatures must be exactly the number in slot 3 times 65 bytes
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 600354841015610e8e57
  says: one signature is recovered per unit of the number in slot 3
  for:
  - evidence-1
  - what
- id: signer-check
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 610e0c8b846110a4565b9050610e1781610519565b1515610e2257600080fd5b610e2c8186611171565b15610e3657600080fd5b
  says: each recovered address must pass isSigner and must not repeat, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer-list
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 600080600090505b6000805490508110156105b157
  says: isSigner walks the address array in slot 0
  for:
  - evidence-1
- id: sender-check
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 600061098533610bca565b151561099057600080fd5b
  says: a send requires its caller to pass isSender, else it reverts; it skips nothing
  for:
  - action
  - what
- id: dispatch
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 80632079fb9a146101335780637df73e27146101a0578063959f9114146101fb57806397f6c4481461021257806398f44b9a146102f25780639977c78a146103b9578063a0b7967b14610426578063abe3219c14610451578063e384346314610480575b
  says: the code dispatches nine functions and otherwise falls to its fallback
  for:
  - evidence-2
  - what
- id: safe-store
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 6001600460006101000a81548160ff021916908315150217905550
  says: the safe-mode switch only sets the flag byte of slot 4 to one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seq-store
  bytecode: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  has: 82600583600a8110151561109a57fe5b0181905550
  says: the other write stores a sequence id in one of slots 5 to 14
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-signers
  selector: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)
  says: a read of the signer list
  for:
  - evidence-2
- id: sel-senders
  selector: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)
  says: a read of the sender list
  for:
  - evidence-2
- id: sel-setsafe
  selector: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: setSafeMode()
  says: the safe-mode switch
  for:
  - evidence-2
- id: no1271a
  selector: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: n-signers
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: 0
  is: 5
  says: the signer list holds five addresses
  for:
  - justification
  - what
- id: n-senders
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: 1
  is: 11
  says: the sender list holds eleven entries
  for:
  - evidence-2
  - what
- id: n-needed
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: 3
  is: 3
  says: three signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: safe-off
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: 4
  is: 0
  says: safe mode is off
  for:
  - notes
- id: no-proxy
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2cc81b80a293408a89084c77a0983de0730f731a'
  is: '26588050000061000000000'
  says: the wallet holds 26,588.05 ETH
  for:
  - what
- id: deposit
  tx: '0x0ea1a66a9efdf88e1a38c124946c989f77ea33dc576bc232587ad4bef51dbb37'
  to: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  ok: true
  says: a 2,590 ETH deposit to the wallet succeeded at block 26,404,393
  for:
  - evidence-3
- id: seq-7
  storage: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  slot: 7
  is: 3
  says: 'sequence id 3 is used: at least three signed sends ran'
  for:
  - notes
- id: signer-0
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xcac178f2fed6a02208dcf8057cf76632d8a39065'
  says: signer 0 of the five
  for:
  - evidence-2
  - evidence-3
- id: plain-0
  code: '0xcac178f2fed6a02208dcf8057cf76632d8a39065'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-3
- id: nonce-0
  nonce: '0xcac178f2fed6a02208dcf8057cf76632d8a39065'
  is: 0
  says: signer 0 has sent 0 transactions
  for:
  - notes
- id: signer-1
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xed90af46e440f83fff0a9270c6e09402a2a92e6c'
  says: signer 1 of the five
  for:
  - evidence-2
  - evidence-3
- id: plain-1
  code: '0xed90af46e440f83fff0a9270c6e09402a2a92e6c'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-3
- id: nonce-1
  nonce: '0xed90af46e440f83fff0a9270c6e09402a2a92e6c'
  is: 0
  says: signer 1 has sent 0 transactions
  for:
  - notes
- id: signer-2
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6'
  says: signer 2 of the five
  for:
  - evidence-2
  - evidence-3
- id: plain-2
  code: '0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-3
- id: nonce-2
  nonce: '0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6'
  is: 0
  says: signer 2 has sent 0 transactions
  for:
  - notes
- id: signer-3
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)(address)
  args:
  - 3
  is: '0x7e9445753f67662d49d78d8beb37951b51cec080'
  says: signer 3 of the five
  for:
  - evidence-2
  - evidence-3
- id: plain-3
  code: '0x7e9445753f67662d49d78d8beb37951b51cec080'
  is: empty
  says: signer 3 has no code
  for:
  - evidence-3
- id: nonce-3
  nonce: '0x7e9445753f67662d49d78d8beb37951b51cec080'
  is: 0
  says: signer 3 has sent 0 transactions
  for:
  - notes
- id: signer-4
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: signers(uint256)(address)
  args:
  - 4
  is: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  says: signer 4 of the five
  for:
  - evidence-2
  - evidence-3
- id: plain-4
  code: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  is: empty
  says: signer 4 has no code
  for:
  - evidence-3
- id: nonce-4
  nonce: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  is: 4
  says: signer 4 has sent 4 transactions
  for:
  - notes
- id: sender-0
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 0
  is: '0xcac178f2fed6a02208dcf8057cf76632d8a39065'
  says: sender entry 0 is signer 0
  for:
  - evidence-2
  - what
- id: sender-1
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 1
  is: '0xed90af46e440f83fff0a9270c6e09402a2a92e6c'
  says: sender entry 1 is signer 1
  for:
  - evidence-2
  - what
- id: sender-2
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 2
  is: '0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6'
  says: sender entry 2 is signer 2
  for:
  - evidence-2
  - what
- id: sender-3
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 3
  is: '0x7e9445753f67662d49d78d8beb37951b51cec080'
  says: sender entry 3 is signer 3
  for:
  - evidence-2
  - what
- id: sender-4
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 4
  is: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  says: sender entry 4 is signer 4
  for:
  - evidence-2
  - what
- id: sender-5
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 5
  is: '0xcac178f2fed6a02208dcf8057cf76632d8a39065'
  says: sender entry 5 is signer 0
  for:
  - evidence-2
  - what
- id: sender-6
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 6
  is: '0xed90af46e440f83fff0a9270c6e09402a2a92e6c'
  says: sender entry 6 is signer 1
  for:
  - evidence-2
  - what
- id: sender-7
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 7
  is: '0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6'
  says: sender entry 7 is signer 2
  for:
  - evidence-2
  - what
- id: sender-8
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 8
  is: '0x7e9445753f67662d49d78d8beb37951b51cec080'
  says: sender entry 8 is signer 3
  for:
  - evidence-2
  - what
- id: sender-9
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 9
  is: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  says: sender entry 9 is signer 4
  for:
  - evidence-2
  - what
- id: sender-10
  call: '0x2cc81b80a293408a89084c77a0983de0730f731a'
  fn: senders(uint256)(address)
  args:
  - 10
  is: '0x21fa44ac18448b6f4fda577579f02e597a436929'
  says: sender entry 10 is signer 4
  for:
  - evidence-2
  - what
- id: from-gate
  logs: "0x2cc81b80a293408a89084c77a0983de0730f731a"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 26404393
  to: 26404393
  has: "0xc882b111a75c0c657fc507c04fbfcd2cc984f071"
  says: "0xc882b111 paid 2,590 ETH into this wallet"
  for: [whose, notes]
- id: back-to-hot
  logs: "0x2cc81b80a293408a89084c77a0983de0730f731a"
  topic: "0xef086cd9254f3e0e91fdf7c0a8fee684f3cdd9cedfef870b4d55ce1a300dd762"
  from: 24869367
  to: 24869367
  has: "0x0d0707963952f2fba59dd06f2b425ace40b492fe"
  says: "the wallet sent 1,000 ETH to 0x0d070796"
  for: [whose, notes]
- id: hot-busy
  nonce: "0x0d0707963952f2fba59dd06f2b425ace40b492fe"
  min: 10000000
  says: "0x0d070796 has sent more than ten million transactions, as an account that pays customers does"
  for: [whose, notes]
- id: gate-token
  logs: "0xe66747a101bff2dba3697199dcce5b743b454759"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005a0c161cdd3d3e2a82f3ace2d38a4646c32f96dd", "0x0000000000000000000000000d0707963952f2fba59dd06f2b425ace40b492fe"]
  from: 7726941
  to: 7726941
  count: 1
  says: "the account that deployed Gate's token GT sent 0x0d070796 its whole supply, 300,000,000 GT, 47 blocks later"
  for: [whose, notes]
- id: money-record
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ad44c39915e3a66dd0ea63c2a4e505648a0342c4/money-owners/six-large-wallets.md"
  says: "Gate's customers and Gate itself both have a part in its pool; nothing says how much of either is in this wallet"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cc81b80, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: Quantum exposure (PQ-12): wallet holding 26,588 ETH sends when a listed sender calls it with
    3 of 5 fixed signers'' signatures; every listed sender read is a signer, so three forged keys suffice; no setter.
    Re-rated HIGH to MEDIUM (the owners move funds to a new wallet). Refuter agreed with no objection.'
related: []
---

## What happens

This wallet sends ETH or tokens when a signer calls it with ECDSA signatures of three of its five signers; it holds 26,588 ETH. Nothing replaces the signers, and only signers may send, so forging three signer keys takes everything. A signer that upgrades its own account stays forgeable.

## Evidence

- [Its code](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) recovers each signature with ECDSA, needs three different stored signers and never asks a signer's account.
- Its [nine functions](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) write only a safe-mode flag and sequence ids: no signer change, no upgrade; every allowed sender is one of the five signers.
- It still takes deposits ([2,590 ETH](https://etherscan.io/tx/0x0ea1a66a9efdf88e1a38c124946c989f77ea33dc576bc232587ad4bef51dbb37)), and none of its five signers has real code.

## Reviewer notes

### Mechanism

Unverified, read from the disassembly (offsets are program counters). The two sends (0x97f6c448 ETH, 0x98f44b9a ERC-20) require isSender(msg.sender) (routine 0x0bca, array in slot 1: eleven entries, all five signers, 0x21fa...6929 twice); a caller that fails reverts, and the passing jump continues to the verifier: no CALLER branch skips a recovery (the five CALLER uses are four isSender requires and event fields). The verifier checks expiry, stores the sequence id in slots 5-14, requires exactly slot 3 (3) x 65 bytes of signatures, recovers each with precompile 0x01 and all remaining gas, and requires isSigner (array in slot 0: five) and no repeat. The caller is not excluded from the signers, so three signer keys are enough. The only SSTOREs are the safe-mode flag and the sequence ids; no DELEGATECALL, CREATE or SELFDESTRUCT opcode; EIP-1967 slot empty. Safe mode (off) would only limit destinations to signers, whose addresses a forger controls. Signer keys whose signatures went on chain in the three sends are exposed to a quantum computer.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: a signer change or upgrade: two storage writes only (safe-mode flag, sequence ids), no DELEGATECALL opcode, EIP-1967 slot empty.
- Ruled out: a check of a signer's account (ERC-1271 or code size): neither selector is in the code; the three CALLs are the two transfers and the recovery.
- Ruled out: a sender who is not a signer: senders(0..10) are the five signers.
- Ruled out: safe mode as protection: off at the block, and it only limits destinations to signers.
- Ruled out: signers who already moved: all five accounts are empty; four have nonce 0, the fifth nonce 4; presumed live.
- Ruled out: the EIP-8151 effect: the migration notice on this address (wallets-fixed-signers) carries it; this card is the quantum exposure alone.
- Ruled out: copies: 30 more addresses run this code; this card is this address alone.

### Questions

- Whose money is it? It came from an exchange's pool of customers' money and the exchange's own; nothing shows each part here. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
- 2026-12-29: deposit checks added (#6493): an exchange's pool, so whose stays open; CRITICAL stands.
