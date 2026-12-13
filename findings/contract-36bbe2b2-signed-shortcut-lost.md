---
id: contract-36bbe2b2-signed-shortcut-lost
format: 2
title: Partners lose relayed signed withdrawals if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A partner whose account takes real code loses only the relayed signed withdrawal; direct withdrawal
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  code: bytecode
  code_url: https://etherscan.io/address/0x36bbe2b204a5b339c7d9499ecf68703290ff275c#code
  copies: 2
  family: 98f359f56a6db5c6b7cddbc8dfdb9ce1
  upgradeable: 'no'
  admin: '0xbe95fd9a7747607d4eb4d0d71a2432f3c011247e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Withdraw by calling withdraw or withdrawPartial directly, not by a relayed signature, once a partner's account
  takes real code.
evidence_level: bytecode
checks:
- id: partner-a
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: partnerA()(address)
  is: '0x7d2fafcd8d529ed73be36cca5ff1c4092fb8a684'
  says: partnerA at the block
  for:
  - what
- id: partner-b
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: partnerB()(address)
  is: '0x618a090dbe7c85307958c619248b39085faf6451'
  says: partnerB at the block
  for:
  - what
- id: tok0
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: allowedTokensList(uint256)(address)
  args:
  - 0
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: USDC is the first allowed token
  for:
  - what
- id: tok1
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: allowedTokensList(uint256)(address)
  args:
  - 1
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: USDT is the second allowed token
  for:
  - what
- id: paused
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: no-relayer
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x7d9f5c2c0000000000000000000000007d2fafcd8d529ed73be36cca5ff1c4092fb8a684000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000413b7946821b7e1a8c35c39fec45d537e67ce70dba88f03d43711cc82e717e53d66d4566d99470b17df405adbdd35b466cdbe230195f750dd57f140ed499ad32221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not authorized relayer
  says: the signed withdrawal is refused unless the caller is an approved relayer
  for:
  - what
- id: sig-bad
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x36bbe2b204a5b339c7d9499ecf68703290ff275c':
      stateDiff:
        '0xe211e23e74ee2556989cb624831cd15e4324ec0f5e5d9a1c3ec21f309f497c8c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  data: '0x7d9f5c2c0000000000000000000000007d2fafcd8d529ed73be36cca5ff1c4092fb8a684000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000413b7946821b7e1a8c35c39fec45d537e67ce70dba88f03d43711cc82e717e53d66d4566d99470b17df405adbdd35b466cdbe230195f750dd57f140ed499ad32221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: with a stubbed relayer, a withdrawal for partnerA signed by another key is refused at the signature check
  for:
  - evidence-1
  - justification
  - what
- id: sig-ok
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x36bbe2b204a5b339c7d9499ecf68703290ff275c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0xe211e23e74ee2556989cb624831cd15e4324ec0f5e5d9a1c3ec21f309f497c8c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  data: '0x7d9f5c2c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041fd7ecb53f4a0311e34738ac674360ecbdaed6cea4463fee3e830416569f3c0af4ec62e8d85e553611d6c5fdba9dcc75146a43c66b50e0f9fec3e826d1ecdcbe91c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient balance
  says: with a stubbed relayer and partnerA set to a test key, that key's signature passes and reaches the balance
    check
  for:
  - evidence-1
  - justification
  - what
- id: direct-partner
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x7d2fafcd8d529ed73be36cca5ff1c4092fb8a684'
  fn: withdrawPartial(address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  reverts_with: Insufficient balance
  says: partnerA's direct call passes the partner check, needs no signature, and stops only at its zero balance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x1111111111111111111111111111111111111111'
  fn: withdrawPartial(address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  reverts_with: Not partner
  says: a direct withdrawal by anyone else is refused
  for:
  - action
  - evidence-2
  - justification
- id: setrelayer-owner
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0xbe95fd9a7747607d4eb4d0d71a2432f3c011247e'
  data: '0xecd8dc3a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can approve a relayer (setRelayer)
  for:
  - what
- id: setrelayer-other
  call: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  from: '0x7d2fafcd8d529ed73be36cca5ff1c4092fb8a684'
  data: '0xecd8dc3a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setRelayer is owner-only
  for:
  - what
- id: owner-eoa
  nonce: '0xbe95fd9a7747607d4eb4d0d71a2432f3c011247e'
  min: 278
  says: the owner is a used key
  for:
  - notes
- id: no1271
  selector: '0x36bbe2b204a5b339c7d9499ecf68703290ff275c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-36bbe2b2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified two-partner payout contract, read from bytecode and simulated calls: the relayed withdrawal
    (an approved relayer, USDC or USDT) recovers the partner''s ECDSA signature with all gas and refuses any other
    key; no ERC-1271. A partner can withdraw directly without a signature. The card states it is not paused and
    that the live owner can approve relayers. A partner whose account takes real code loses only the relayed shortcut:
    migration notice, LOW to INFORMATIONAL, same pattern. Refuter agreed; no corrections. Candidate: bytecode evidence;
    relayers, whose and other token holdings are open questions.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With a stubbed relayer a partner's own signature passes and another key's reverts 'Invalid signature' (sig-ok, sig-bad); partnerA's direct withdrawPartial needs no signature (direct-partner)"
  claims: "cab551c1687f6d16d8122ce695e6fee9451d14ca8412fcc932cacda95505767e"
related: []
---

## What happens

It pays two partners their USDC or USDT balance when an approved relayer submits the partner's ECDSA-signed withdrawal. A partner whose account takes real code loses this path; an EIP-7702 delegation still works, and direct withdrawal stays open. It is not paused, and the owner can approve relayers.

## Evidence

- [Bytecode](https://etherscan.io/address/0x36bbe2b204a5b339c7d9499ecf68703290ff275c#code): the relayed withdrawal accepts a partner's own signature and refuses another key's.
- [Bytecode](https://etherscan.io/address/0x36bbe2b204a5b339c7d9499ecf68703290ff275c#code): withdrawPartial lets a partner withdraw by a direct call and refuses anyone else.

## Reviewer notes

### Mechanism

Selector 0x7d9f5c2c takes (partner, token, to, amount, nonce, deadline) and a signature. It requires msg.sender in the relayer mapping (slot 5), the token allowed, partner equal to partnerA (slot 2) or partnerB (slot 3), deadline not passed and the nonce unused, then hashes an EIP-712 struct (typehash 0xb3feaed0...) under a fixed domain separator, recovers the signer with one STATICCALL that forwards all gas, and requires it to equal partner ('Invalid signature'). It marks the nonce, debits the partner's balance and transfers the token to 'to'. withdraw(address) and withdrawPartial(address,uint256) let partnerA or partnerB withdraw their own balance by direct call. setRelayer(address,bool) is owner-only; the owner 0xbe95...247e is an EOA with 278 transactions. Simulations with a stubbed relayer: a signature by the key of an address placed as partnerA passes the signature check (reverts later on 'Insufficient balance'); a signature by another key reverts 'Invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for partners with real code: the code has no isValidSignature selector and a single STATICCALL (the recovery).
- Ruled out: a fixed gas amount: the STATICCALL is preceded by GAS, so it forwards all gas.
- Ruled out: a closed path: not paused, and the owner (an EOA) can approve a relayer (simulated setRelayer from the owner succeeds).

### Questions

- Which relayers are approved, and when was the signed withdrawal last used? Only RelayerSet and Withdrawn logs show it.
- Whose money passes through it (the two partners' own, or users' deposits split between them)? The code is unverified and the contract holds no USDC or USDT at the block.
- Does it hold any token other than USDC and USDT? Only the transfer history shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
