---
id: contract-072f16a3-signer-key
format: 2
title: "Bridge pays withdrawals on one stored key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the tokens users locked; a fix is a new bridge, and the owner can replace the signer."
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
  whose: operator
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
- id: "forge-dojo"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0x9c9b90400000000000000000000000000000000000000000000000000000000000001092000000000000000000000000180dae91d6d56235453a892d2e56a3e40ba81df8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000cf6a9c45b0d802300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b64737ed834e842846204cb7940702be991270759f60c6ea886acb042bf5eb510f686bd4d27efe190163553bad9324256b0b6bcbc87b7632083f690c170267d61b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  is: "0x"
  says: "a withdrawal of all its 0.934 DOJO to another address, signed by a test key set in slot 1, goes through"
  for: [what, evidence-1, justification, notes]
- id: "forge-dojo-refused"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0x9c9b90400000000000000000000000000000000000000000000000000000000000001092000000000000000000000000180dae91d6d56235453a892d2e56a3e40ba81df8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000cf6a9c45b0d802300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b64737ed834e842846204cb7940702be991270759f60c6ea886acb042bf5eb510f686bd4d27efe190163553bad9324256b0b6bcbc87b7632083f690c170267d61b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ChainBridge: signature error"
  says: "the same withdrawal reverts with a signature error while the test key is not the signer"
  for: [what, evidence-1]
- id: "forge-eth"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0x9c9b904000000000000000000000000000000000000000000000000000000000000010920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000007e79515933d2100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ada3927bcd9abfe40c3e5c9ef5002b6f29a01d03b7b5677cc086c1c6f7926a4b3bc6c7f66dbbc22ad6cca28340d1e87df501ef9533a71f8dd9b56f245ac2fffa1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  reverts_with: "ChainBridge: !legal"
  says: "a signed withdrawal of its ETH (token 0) reverts even on the test signer: a signature does not pay out the ETH"
  for: [what, notes]
- id: "dojo-held"
  call: "0x180dae91d6d56235453a892d2e56a3e40ba81df8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"]
  is: 934120633532252195
  says: "the bridge holds 0.934 DOJO, a token with no on-chain price"
  for: [what]
- id: "fee-log"
  logs: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  topic: "0xb0c84de2c97a7659ddcfd3d57ea921291125bbd5c3f842d73bc74f76a29c3b75"
  from: 12952928
  to: 12952928
  has: "000000000000000000000000000000000000000000000000000001d74f502b6a"
  says: "the deposit of block 12,952,928 logs a fee of 2,024,260,250,474 wei, the ETH its transaction sent"
  for: [whose, notes]
- id: "fee-tx"
  tx: "0xcef26809a136bc2d5853f68f441f84661d3a5c327bd6baf526550cf49da17733"
  to: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  ok: true
  says: "that deposit, which sent the fee in ETH, succeeded"
  for: [whose, notes]
- id: "owner-takes-eth"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0xb83c5e5c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e79515933d21"
  from: "0x2200d35c64b7796afcbecb5b14ee0446f5996d7a"
  is: "0x"
  says: "the owner can take all the ETH out with the owner-only function 0xb83c5e5c"
  for: [whose, notes]
- id: "owner-takes-eth-other"
  call: "0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c"
  data: "0xb83c5e5c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e79515933d21"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "another account cannot"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-dojo pays the DOJO on a test signer in slot 1 and forge-dojo-refused reverts otherwise; forge-eth and owner-takes-eth show the ETH is the owner's fees; MEDIUM by step 3 (a new bridge)."
  claims: "fb57abfbb912e62814888e82859b1add781fbe003d01863c72d9f855d9a05906"
related:
- contract-072f16a3-rotate-signer-before-migrating
---

## What happens

This bridge pays a token withdrawal when one stored key signs it with ECDSA. A quantum attacker who derives that key can sign withdrawals of the tokens users locked in it to any address. Its ETH is deposit fees, which only the owner takes out.

## Evidence

- [withdraw](https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code) recovers the signer with ecrecover and reverts unless it is the stored key.
- [A signed withdrawal](https://etherscan.io/tx/0xf144b7b25c9ea789c0bbf25cb5cc1cc6f865258e42d15b18b9123d6314cd3092) paid out in 2021.
- The [owner](https://etherscan.io/address/0x2200d35c64b7796afcbecb5b14ee0446f5996d7a) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. withdraw(uint256,address,address,uint256,uint256,bytes) hashes a 0x02-prefixed message with the chain id and its arguments, recovers with the precompile, requires singer() (slot 1), marks the receipt id and sends the token. setSinger and 0xb83c5e5c, which moves out ETH or a token, are the owner's; a signed withdrawal of token 0 reverts with !legal, so the $3 of ETH, paid as fees with deposits, is the operator's. The signed path takes the 0.934 DOJO, which has no on-chain price. No proxy. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can store a key of its own and pay the funds over.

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
- 2026-12-25: confirmed at MEDIUM; a test key in slot 1 signs a DOJO withdrawal; the ETH is fees, so whose is operator and the text no longer says a signature takes everything.
