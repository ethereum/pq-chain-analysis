---
id: contract-072f16a3-signer-key
format: 2
title: "Bridge pays withdrawals on one stored key's forgeable ECDSA signature"
status: candidate
severity: MEDIUM
justification: "One forged key pays out all it holds; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2200d35c64b7796afcbecb5b14ee0446f5996d7a"
value:
  usd: 3
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature and move the funds to it."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "wcmp"
  bytecode: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  has: "6001549091506001600160a01b03166107d98284610c54565b6001600160a01b03161461082f"
  says: "withdraw compares the recovered address with storage slot 1, the signer, and reverts on a mismatch"
  for: [what, evidence-1]
- id: "sigerr"
  bytecode: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  has: "436861696e4272696467653a207369676e6174757265206572726f72"
  says: "the mismatch reverts with 'ChainBridge: signature error'"
  for: [evidence-1]
- id: "wsel"
  selector: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  fn: "withdraw(uint256,address,address,uint256,uint256,bytes)"
  says: "the signed withdraw function is in the code"
  for: [what, evidence-1]
- id: "setsel"
  selector: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  fn: "setSinger(address)"
  says: "the code has setSinger"
  for: [evidence-3]
- id: "setbody"
  bytecode: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  has: "5b6000546001600160a01b03163314610aab5760405162461bcd60e51b815260040161031f906116ae565b600180546001600160a01b0319166001600160a01b039290921691909117905556"
  says: "setSinger requires the caller to be the owner (slot 0) and writes the new signer into slot 1"
  for: [evidence-3, justification]
- id: "singer"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  fn: "singer()(address)"
  is: "0x000066955f34137a297a3aeb7e54844028610b4b"
  says: "the stored signer at the block"
  for: [what]
- id: "slot1"
  storage: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  slot: 1
  is: "0x000066955f34137a297a3aeb7e54844028610b4b"
  says: "slot 1, which the recovery is compared with, holds the signer"
  for: [what, evidence-1]
- id: "owner"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  fn: "owner()(address)"
  is: "0x2200d35c64b7796afcbecb5b14ee0446f5996d7a"
  says: "the owner that can call setSinger"
  for: [evidence-3]
- id: "paused"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [what]
- id: "realtx"
  tx: "0xf144b7b25c9ea789c0bbf25cb5cc1cc6f865258e42d15b18b9123d6314cd3092"
  to: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  ok: true
  says: "a real signed withdraw to this address succeeded in block 12,952,363"
  for: [evidence-2]
- id: "set-singer"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0xf25259f60000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2200d35c64b7796afcbecb5b14ee0446f5996d7a"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-3, justification, action]
- id: "set-singer-other"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0xf25259f60000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-072f16a3-rotate-signer-before-migrating
---

## What happens

This bridge holds ETH and tokens and pays a withdrawal when one stored key signs it with ECDSA. A quantum attacker who derives that key can sign withdrawals of everything to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code) recovers the signer with ecrecover and reverts unless it is the stored key.
- [A signed withdrawal](https://etherscan.io/tx/0xf144b7b25c9ea789c0bbf25cb5cc1cc6f865258e42d15b18b9123d6314cd3092) paid out in 2021.
- The [owner](https://etherscan.io/address/0x2200d35c64b7796afcbecb5b14ee0446f5996d7a) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. withdraw(uint256,address,address,uint256,uint256,bytes) hashes a 0x02-prefixed message with the chain id and its arguments, recovers with the precompile, requires singer() (slot 1), marks the receipt id and sends ETH or the token. setSinger and extractFee are the owner's. No proxy. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can store a key of its own and pay the funds over.

### Checks

- eth_getCode at block 26,700,000: 6,059 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x2200d35c64b7796afcbecb5b14ee0446f5996d7a
- Sourcify and Etherscan for 0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $3
- Ruled out: replaying a withdrawal: its receipt id is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
