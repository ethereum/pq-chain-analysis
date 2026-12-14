---
id: contract-d234d4b2-rotate-signer-before-migrating
format: 2
title: Token buyback stops paying approved callers if its operator takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator's account moves to real code; the owner can set a new operator key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  code: bytecode
  code_url: https://etherscan.io/address/0xd234d4b25985e84b8411ce1ac5815965eb6f00cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbcee77614e771471a3056a4539bf737313624fe9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Set a new operator key with setBuybackOperator before the current operator's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-buyback
  selector: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: executeBuyback(uint256,bytes)
  says: the contract has executeBuyback(uint256,bytes)
  for:
  - evidence-1
  - what
- id: sel-set
  selector: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: setBuybackOperator(address)
  says: the contract has setBuybackOperator(address)
  for:
  - action
  - evidence-3
- id: sig-hash
  bytecode: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  has: 6005546201000090046001600160a01b0316610fa6610f9f33604080513060208083019190915246828401526001600160a01b0393909316606080830191909152825180830390910181526080820183528051908401207f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: executeBuyback reads the operator from slot 5 and hashes this contract, the chain id and the caller as an
    Ethereum signed message
  for:
  - evidence-1
  - justification
  - what
- id: sig-compare
  bytecode: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  has: 5b6001600160a01b031614610fe6576040517faca9361e00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b5033
  says: the recovered address must equal the operator, else the call reverts; on a match the caller becomes the
    recipient
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  has: 600580547fffffffffffffffffffff0000000000000000000000000000000000000000ffff16620100006001600160a01b03841690810291909117909155
  says: setBuybackOperator writes a new operator into slot 5
  for:
  - action
  - evidence-3
  - justification
- id: owner-check
  bytecode: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  has: 5b5f546001600160a01b03163314611763576040517f118cdaa7
  says: the owner check compares slot 0 with the caller
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: owner()(address)
  is: '0xbcee77614e771471a3056a4539bf737313624fe9'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: operator
  call: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: buybackOperator()(address)
  is: '0xbcee77614e771471a3056a4539bf737313624fe9'
  says: the buyback operator is the same account as the owner
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: operator-slot
  storage: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  slot: '0x5'
  is: '0x00000000000000000000bcee77614e771471a3056a4539bf737313624fe90101'
  says: slot 5 holds the operator and the enabled flags
  for:
  - notes
- id: enabled
  call: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: buybackEnabled()(bool)
  is: 'true'
  says: buybacks are enabled at the block
  for:
  - notes
- id: operator-code
  code: '0xbcee77614e771471a3056a4539bf737313624fe9'
  is: empty
  says: the operator and owner is a plain account with no code today
  for:
  - action
  - evidence-3
  - what
- id: operator-nonce
  nonce: '0xbcee77614e771471a3056a4539bf737313624fe9'
  is: 34
  says: the operator has sent 34 transactions
  for:
  - notes
- id: tax
  call: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  fn: totalTaxCollected()(uint256)
  is: '11273509519555056'
  says: the contract has collected 0.0113 ETH of tax
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: tx-signed
  tx: '0xf4c59773b13c209610f2c86c98265ee65017ffe34d6f19e2fd9ed7956e1236a3'
  to: '0xd234d4b25985e84b8411ce1ac5815965eb6f00cc'
  ok: true
  says: a signed executeBuyback succeeded
  for:
  - evidence-2
  - what
- id: tx-transfer
  logs: '0x8439b0e30726e1fb8f3cfbde83eb49837c798dcc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90'
  - '0x000000000000000000000000bca50564d3fcf3883c7a1a1e1dd7328a7f4a380a'
  from: 26285711
  to: 26285711
  min: 1
  says: in that block the pool manager sent the token to the caller of the signed buyback
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d234d4b2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap v4 buyback hook (bytecode evidence, candidate): executeBuyback pays the bought
    tokens to the caller only when the stored buyback operator (slot 5) has ECDSA-signed over this contract, the
    chain id and the caller; without that signature the tokens stay in the contract. The owner-only setBuybackOperator
    replaces the operator, and owner and operator are the same account (no code, 34 transactions). Migration notice
    under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). No ERC-1271 path (no 1626ba7e or 0b135d3f in the
    code), no fixed gas. It holds 0 ETH at the block. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-hash/sig-compare bytecode compare recovered address with slot-5 operator; setBuybackOperator owner-gated; owner = operator, an EOA; enabled true; no 1271 forms in code"
  claims: "10c792ad8b63091b668beb6bcc8c094e79f65800293140f1db84626839f7a63c"
related: []
---

## What happens

This contract buys back its token with the ETH tax it collects and sends the tokens to a caller the buyback operator approved with an ECDSA signature. If the operator's account moves to real code, those approvals fail; an EIP-7702 delegation keeps working. It holds no ETH at this block.

## Evidence

- [executeBuyback](https://etherscan.io/address/0xd234d4b25985e84b8411ce1ac5815965eb6f00cc#code) recovers the operator's signature over this contract, the chain and the caller, then pays the caller.
- [A signed buyback](https://etherscan.io/tx/0xf4c59773b13c209610f2c86c98265ee65017ffe34d6f19e2fd9ed7956e1236a3) succeeded and the bought tokens went to its caller.
- [setBuybackOperator](https://etherscan.io/address/0xd234d4b25985e84b8411ce1ac5815965eb6f00cc#code) lets the owner, the same plain account as the operator, set a new operator.

## Reviewer notes

### Mechanism

executeBuyback(uint256,bytes) (selector 0x3aed1ccd) first requires the enabled flag (byte 0 of slot 5). With a non-empty signature it builds keccak256(abi.encode(address(this), chainid, msg.sender)), wraps it in the Ethereum signed message prefix, recovers it (precompile 0x01, all remaining gas forwarded) and requires the result to equal the operator stored in slot 5 bits 16-175, else it reverts with 0xaca9361e; the recipient is then msg.sender. With an empty signature the recipient is the contract itself. It then requires a non-zero ETH balance at least slot 1, sizes the buy in chunks (slot 2, at most slot 3 per call) and calls PoolManager.unlock with (recipient, amount, chunks); the callback swaps ETH for the token and pays the recipient. setBuybackOperator (0x3cdc32f8) passes the owner check (slot 0 == msg.sender), rejects zero and rewrites the operator bits of slot 5. The owner and the operator are the same plain account at the block, so after migrating it can still call setBuybackOperator directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the signed branch only compares the recovered address with slot 5 and reverts otherwise (bytes at 0xfa6-0xfe8).
- Ruled out: a closed path: the enabled flag is set (buybackEnabled() is true) and the operator is set; the contract holds no ETH at the block, so a buyback reverts until tax arrives, and swaps through the hook add tax.
- Ruled out: a direct path for the same act: an empty signature lets anyone run a buyback, but the tokens then stay in the contract, not with the caller.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS (bytes 0x21c5-0x21db); no replay is recorded for this code, and the signed transaction used 129,351 of a 163,222 gas limit.
- Ruled out: signer-upgrade-only: the operator is a storage value replaced by setBuybackOperator; the contract has no proxy and no upgrade path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
