---
id: contract-3fb9f0ad-signed-shortcut-lost
format: 2
title: 'Users with real code could not have their USDC swapped without gas here'
status: confirmed
severity: INFORMATIONAL
justification: 'Only a user''s own move to real code breaks its signed swap; it can still swap the USDC itself.'
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3fb9f0ad173998fff2926e437744302458e5f759"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0260567367926a692b964e344b6af354c960d459a0e5689f95e79a358045a1be.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Tell users with real code to swap directly, or deploy a version that lets the user send the swap or asks its code.'
evidence_level: bytecode
unfixed: no-vouch
checks:
- id: works
  call: '0x3fb9f0ad173998fff2926e437744302458e5f759'
  data: '0xcc72ef2d0000000000000000000000001510410a52e7b9d8fabc32c0dacf4422806934dc000000000000000000000000747d30ee7a57bbdd1307eb3e49bab6bfc3678ca700000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b25b00f00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b25b00f000000000000000000000000000000000000000000000000000000000000001cd528313b19260f646cf4bf42b2d6a29831896c311edde635ded1172131fe29995f1f8f573e6957bbdbb1929abcb221207545b17abbed2567f9d155d479104f7400000000000000000000000000000000000000000000000000000000000000410fea733cf77bddab1348fe491d1331e4bd646735085484bbadd0b6b7d74b2b27355ddb25ebc2385c2ff4d3a63aef0a4ec01adf664856e1ea9cc1c6f87a4818fc1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xafd05e4d5c90d4fb3a88f977045f696a9eff8f58a8bf8648a1d190ee7e9a99e8': '0x00000000000000000000000000000000000000000000000000000000004c4b40'
  is: '0x000000000000000000000000000000000000000000000000000bd311249bfd45000000000000000000000000000000000000000000000000000bd311249bfd45'
  says: 'the relayer can swap a fresh account''s 5 USDC on its signature at the block'
  for: [what, evidence-1, notes]
- id: bad-signature
  call: '0x3fb9f0ad173998fff2926e437744302458e5f759'
  data: '0xcc72ef2d0000000000000000000000001510410a52e7b9d8fabc32c0dacf4422806934dc000000000000000000000000747d30ee7a57bbdd1307eb3e49bab6bfc3678ca700000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b25b00f00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b25b00f000000000000000000000000000000000000000000000000000000000000001cd528313b19260f646cf4bf42b2d6a29831896c311edde635ded1172131fe29995f1f8f573e6957bbdbb1929abcb221207545b17abbed2567f9d155d479104f7400000000000000000000000000000000000000000000000000000000000000410fea733cf77bddab1348fe491d1331e4bd646735080484bbadd0b6b7d74b2b27355ddb25ebc2385c2ff4d3a63aef0a4ec01adf664856e1ea9cc1c6f87a4818fc1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xafd05e4d5c90d4fb3a88f977045f696a9eff8f58a8bf8648a1d190ee7e9a99e8': '0x00000000000000000000000000000000000000000000000000000000004c4b40'
  reverts_with: '0x8baa579f'
  says: 'with one digit of the signature changed the call is refused'
  for: [what, evidence-1, justification, notes]
- id: user-sends
  call: '0x3fb9f0ad173998fff2926e437744302458e5f759'
  data: '0xcc72ef2d0000000000000000000000001510410a52e7b9d8fabc32c0dacf4422806934dc000000000000000000000000747d30ee7a57bbdd1307eb3e49bab6bfc3678ca700000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b25b00f00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b25b00f000000000000000000000000000000000000000000000000000000000000001cd528313b19260f646cf4bf42b2d6a29831896c311edde635ded1172131fe29995f1f8f573e6957bbdbb1929abcb221207545b17abbed2567f9d155d479104f7400000000000000000000000000000000000000000000000000000000000000410fea733cf77bddab1348fe491d1331e4bd646735085484bbadd0b6b7d74b2b27355ddb25ebc2385c2ff4d3a63aef0a4ec01adf664856e1ea9cc1c6f87a4818fc1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1510410a52e7b9d8fabc32c0dacf4422806934dc'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xafd05e4d5c90d4fb3a88f977045f696a9eff8f58a8bf8648a1d190ee7e9a99e8': '0x00000000000000000000000000000000000000000000000000000000004c4b40'
  reverts_with: '0x3c20627b'
  says: 'the same call is refused when the user sends it'
  for: [what, evidence-2, justification, action, notes]
- id: relayer
  call: '0x3fb9f0ad173998fff2926e437744302458e5f759'
  data: '0x8406c079'
  is: '0x0000000000000000000000004e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  says: 'the relayer is a constant'
  for: [what, evidence-2, notes]
- id: relayer-code
  code: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  is: empty
  says: 'the relayer has no code, so no call to the user''s code precedes the check'
  for: [what, justification, notes]
- id: relayer-live
  nonce: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  min: 71
  says: 'the relayer is an account that sends transactions'
  for: [notes]
- id: test-key-code
  code: '0x1510410a52e7b9d8fabc32c0dacf4422806934dc'
  is: empty
  says: 'the test account has no code at the block'
  for: [what, evidence-1, notes]
- id: test-key-nonce
  nonce: '0x1510410a52e7b9d8fabc32c0dacf4422806934dc'
  is: 0
  says: 'the test account has sent no transaction'
  for: [notes]
- id: no-1271
  bytecode: '0x3fb9f0ad173998fff2926e437744302458e5f759'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for: [justification, notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a367-4ce7-70b8-b63a-8c3a18ad84d3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer's swap passes with a test key's signature and 5 USDC set; an altered digit reverts, the user's call reverts, and the relayer has no code, so the signer cannot vouch."
  claims: "517b5d583ef0167690037722c378b710eec5ce0149bf804d671f0a72cf4af935"
related:
- contract-69886d67-signed-shortcut-lost
---

## What happens

This helper can swap a user's USDC for ETH on the user's signature, so the user needs no ETH for gas. Only one relayer can submit it. If the user's account takes real code, the signature is refused, and the user cannot send the call to vouch in it. It can still swap its USDC itself.

## Evidence

- [The contract](https://etherscan.io/address/0x3fb9f0ad173998fff2926e437744302458e5f759#code) swaps a fresh account's USDC on its signature when the relayer sends the call; with one digit of the signature changed, it refuses.
- Its [decompiled code](code/0260567367926a692b964e344b6af354c960d459a0e5689f95e79a358045a1be.sol) names one relayer, a constant, and refuses every other sender, the user included.

## Reviewer notes

### Mechanism

The runtime code is byte for byte that of contract-69886d67, which is in use and has a confirmed card. 0xcc72ef2d wants the constant relayer 0x4e9d55f1 as caller (0x3c20627b), recovers an EIP-712 swap intent with ecrecover and compares it with the user (0x8baa579f). It takes the USDC by a permit, swaps it in a Uniswap v3 pool and pays the recipient in ETH.

State: usable at the block, with nothing to set up.

### Checks

- eth_getCode at block 26,660,000: 6,542 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x3fb9f0ad173998fff2926e437744302458e5f759: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The swap was run as a read-only call with the signature of test account 0x1510410a (no code, no transactions); only its USDC balance was set in the call.
- Ruled out: a setter for the relayer, a pause, an upgrade: the code has none.
- The relayer deployed this copy in block 26,045,425; Xatu's traces show no call to it from its creation on.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4853: #4793 had set this copy aside because nothing called it. The lead's ruling on #4844: that nothing has called an address is no reason to leave it out.
- 2026-12-23: confirmed for #4857: the signed swap passes at this address with a test key and its USDC balance set; only the constant relayer can send it, and it has no code.
