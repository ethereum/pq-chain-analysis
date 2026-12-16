---
id: contract-a5646ba7-claim-signer
format: 2
title: Claim contract pays signed ETH and token claims on one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim; the fix is an upgrade by the proxy admin, one plain account.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa5646ba7f8fa7339f3de65d08d9667451abcb024#code
  proxy_of: "0x843e8d29dea53b29fb9815237579b246c887f601"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
value:
  usd: 19738
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the claim check to a post-quantum signature scheme, or move the assets out until then.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 63ce77c573
  says: the implementation has the signed claim function 0xce77c573
  for: [what]
- id: recover
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for: [what, evidence-1]
- id: cmp
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 6008549091506001600160a01b03808316911614
  says: the recovered address is compared with the key stored in slot 8
  for: [what, evidence-1, justification]
- id: no1271
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so the signer is an ECDSA key
  for: [justification, evidence-1]
- id: signer
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  fn: signOwner_()(address)
  is: "0xb25c8c93869bef9508b83eb254763f63530c631d"
  says: the stored signing key at the block
  for: [what, notes]
- id: signer-code
  code: "0xb25c8c93869bef9508b83eb254763f63530c631d"
  is: empty
  says: the signing key is a plain account
  for: [notes]
- id: paused
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  fn: isPaused_()(bool)
  is: "false"
  says: claims are not paused
  for: [notes]
- id: tx
  tx: "0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269"
  to: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  ok: true
  says: a real signed claim paid ETH, a token and USDC to its caller
  for: [what, evidence-2]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xa5646ba7f8fa7339f3de65d08d9667451abcb024"]
  is: "1798748624830405106"
  says: the contract holds 1.80 ETH
  for: [what]
- id: pa-code
  code: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
  is: empty
  says: the proxy admin is a plain account
  for: [evidence-3, justification]
- id: upgrade-admin
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x3659cfe6000000000000000000000000843e8d29dea53b29fb9815237579b246c887f601"
  from: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
  is: "0x"
  says: the proxy admin can upgrade the implementation at the block
  for: [action, justification, evidence-3]
- id: upgrade-other
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x3659cfe6000000000000000000000000843e8d29dea53b29fb9815237579b246c887f601"
  from: "0x000000000000000000000000000000000000beef"
  reverts: true
  says: another account cannot upgrade
  for: [evidence-3]
- id: set-admin
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0xfe1977f9000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  is: "0x"
  says: the contract's admin can replace the signing key, with another key
  for: [evidence-3]
- id: set-other
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0xfe1977f9000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Auth failed
  says: another account cannot replace the signing key
  for: [evidence-3]
- id: claimed-record
  storage: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  slot: "0x377af8d840ccd023a1f42a483d2cef49eb40b147d00e7bf43077a0a1d0a9f05d"
  is: "0x0000000000000000000000000000000000000000000000000015aef2d9a56c8a"
  says: the contract records per caller and token what it paid; the 2023 claimant's ETH entry equals the ETH that claim signed
  for: [notes]
- id: withdraw-eth
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x059f3159000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000018f67058173d19f2"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  is: "0x"
  says: the contract's admin can send all 1.80 ETH to any address at the block, with no claim window
  for: [whose, notes]
- id: withdraw-eth-over
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x059f3159000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000018f67058173d19f3"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  reverts_with: Coin send failed
  says: one wei more than it holds fails, so the call really sends the ETH
  for: [whose, notes]
- id: withdraw-usdc
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x059f315900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000331844061"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  is: "0x"
  says: the contract's admin can send all its USDC to any address at the block
  for: [whose, notes]
- id: withdraw-usdc-over
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x059f315900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000331844062"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  reverts_with: "ERC20: transfer amount exceeds balance"
  says: one unit more than it holds fails, so the call really moves the USDC
  for: [whose, notes]
- id: withdraw-other
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x059f3159000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000018f67058173d19f2"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Auth failed
  says: another account cannot withdraw
  for: [notes]
- id: fund-usdc-proxy
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 16063887
  to: 16063887
  topics:
  - "0x0000000000000000000000004d9a62de9b3e6135d21cebbc8e7882094f43fcf2"
  - "0x000000000000000000000000a5646ba7f8fa7339f3de65d08d9667451abcb024"
  has: "00000000000000000000000000000000000000000000000000000001505958c0"
  min: 1
  says: 0x4d9a…fcf2 sent the contract 5,643 USDC
  for: [whose, notes]
- id: fund-usdt-proxy
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 21166687
  to: 21166687
  topics:
  - "0x0000000000000000000000004d9a62de9b3e6135d21cebbc8e7882094f43fcf2"
  - "0x000000000000000000000000a5646ba7f8fa7339f3de65d08d9667451abcb024"
  has: "00000000000000000000000000000000000000000000000000000000b984aac0"
  min: 1
  says: 0x4d9a…fcf2 sent the contract 3,112 USDT
  for: [whose, notes]
- id: funder-proxy-admin
  storage: "0x4d9a62de9b3e6135d21cebbc8e7882094f43fcf2"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000da427b8522f319f1b56cb496466f5aa9ca6e161b"
  says: the funding contract is a proxy under the same proxy admin as this contract
  for: [whose, notes]
- id: funder-admin
  storage: "0x4d9a62de9b3e6135d21cebbc8e7882094f43fcf2"
  slot: "0x0"
  is: "0x000000000000000000000000b23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  says: the funding contract's slot 0 holds the same admin as this contract's
  for: [whose, notes]
- id: fund-usdc-eoa
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 22039044
  to: 22039044
  topics:
  - "0x000000000000000000000000dee48ab42ceeb910c8c61a8966a57dcf3e8b6706"
  - "0x000000000000000000000000a5646ba7f8fa7339f3de65d08d9667451abcb024"
  has: "00000000000000000000000000000000000000000000000000000001ebfa0b80"
  min: 1
  says: the plain account 0xdee4…6706 sent the contract 8,254 USDC
  for: [whose, notes]
- id: fund-usdt-eoa
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 22039102
  to: 22039102
  topics:
  - "0x000000000000000000000000dee48ab42ceeb910c8c61a8966a57dcf3e8b6706"
  - "0x000000000000000000000000a5646ba7f8fa7339f3de65d08d9667451abcb024"
  has: "00000000000000000000000000000000000000000000000000000000835e5f00"
  min: 1
  says: the plain account 0xdee4…6706 sent the contract 2,204 USDT
  for: [whose, notes]
- id: funder-eoa-code
  code: "0xdee48ab42ceeb910c8c61a8966a57dcf3e8b6706"
  is: empty
  says: 0xdee4…6706 is a plain account
  for: [notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation recovers with ecrecover against slot 8, no 1271; real claim ran; proxy admin upgrade succeeds; whose kept open as a question"
  claims: "9bde229a932414272f1e13a056ef3db46be33a9e0ec955772b3d1cb585110bc3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose operator: top-ups from a sister proxy (same admin slots) and a plain account (logs), admin_ withdraw calls succeed"
  claims: "276d19b7ab35fd342b3eb6c4b69452003095b62a67331ad9ff7796decb448826"
related:
- contract-a5646ba7-rotate-signer-before-migrating
---

## What happens

This contract pays ETH and tokens to a caller who presents a list of claims signed by one stored key, checked with ecrecover only. It holds 1.80 ETH. A quantum computer that recovers that key could sign claims in its name.

## Evidence

- The [implementation](https://etherscan.io/address/0x843e8d29dea53b29fb9815237579b246c887f601#code) recovers the claim signature with ecrecover and pays only when it equals the key in slot 8; it never asks ERC-1271.
- [A real claim](https://etherscan.io/tx/0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269) paid ETH, a token and USDC to its caller.
- The [proxy admin](https://etherscan.io/address/0xda427b8522f319f1b56cb496466f5aa9ca6e161b), a plain account, can upgrade the contract; its own admin can only swap in another signing key.

## Reviewer notes

### Mechanism

Transparent proxy of unverified implementation 0x843e…f601. claim (0xce77c573) takes a list of (token, amount) and a signature, reverts while paused, hashes the chain id, the caller and the list, wraps it as an Ethereum signed message, recovers it with ecrecover and requires the key in slot 8 (signOwner_). It then pays the caller only the part above what slot 7 records as already paid to that caller in that token. No allocation is stored before a claim and there is no claim window. setSignOwner (0xfe1977f9) checks the caller against slot 0 (admin_) and writes slot 8. Function 0x059f3159 checks the caller against admin_ and sends listed (token, recipient, amount) entries, ETH or tokens, out of the contract.

### Checks

- Block 26,638,000: signOwner_ 0xb25c…631d (no code), the same key as at the 2023 claim; admin_ 0xb230…04f6 (no code, nonce 269); proxy admin 0xda42…161b (no code, nonce 23); isPaused_ false.
- upgradeTo from the proxy admin and setSignOwner from admin_ succeed as calls; from 0x…beef they revert.
- The exact digest was not rebuilt: several encodings of (chain id, caller, list) did not recover the stored key from the 2023 claim, so no forged claim was built and the card claims none.
- Team: no check names one, so project stays empty.
- Withdrawal: 0x059f3159 from admin_ sends all 1.80 ETH and all USDC to 0x…dead; one unit more reverts; from 0x…beef it reverts Auth failed.
- whose operator: the USDC and USDT came in lump top-ups from 0x4d9a…fcf2, a proxy under the same proxy admin and admin_ as this contract, and from the plain account 0xdee4…6706; a search of all transfers in to the block found no other USDC or USDT funder and ETH only from 0x4d9a…fcf2. Nothing records an amount owed to a named user before the signer signs it, and admin_ can take the balance back at any time.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999); stays a candidate while whose is open.
- 2026-12-16: whose set to operator from the funding transfers and the admin withdrawal by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
