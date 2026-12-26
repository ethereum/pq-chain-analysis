---
id: contract-f876a737-fixed-operator-key
format: 2
title: 'ETH withdrawals here need one operator key fixed in the code'
status: confirmed
severity: CRITICAL
justification: 'Anyone can submit withdrawals signed by a key fixed in the code; a user who submits cannot make that key vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xf876a737dc6638d9971fed55cd59c5b3a5b56937"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf876a737dc6638d9971fed55cd59c5b3a5b56937#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay out every pending withdrawal and move the ETH to a contract with a replaceable key before the operator account takes real code.'
evidence_level: onchain
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ran the real withdrawal from an unrelated sender and with another key; both ways out need the operator's signature, the key is in the code and no function replaces it. Deposits come from users."
  claims: "872d66ae8fe1a4e92b47b229a52040a6dbb7d41b7974d303fba452db5d2680c5"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "b2e7e6871a5008c52c42684eb55c999967e82709583a2270fef1a87f4fa48298"
related: []
unfixed: third-party
checks:
- id: operator
  call: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  fn: operator()(address)
  is: '0x510854542414497c00161f79b02dd2e2f840870a'
  says: the contract names one operator key
  for:
  - what
  - evidence-2
  - notes
- id: operator-in-code
  bytecode: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  has: 510854542414497c00161f79b02dd2e2f840870a
  says: the operator is an address written into the code, which has no function that replaces it
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: withdrawn
  tx: '0x523b7cf8166026d06d011183d206ff40ef30071bd90dc4363d55fa939ecfffe8'
  to: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  ok: true
  says: a withdrawal paid out on the operator's signature
  for:
  - what
  - evidence-1
  - notes
- id: any-sender
  call: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  data: '0x50ed40cf000000000000000000000000716419f5b46ef725f5c0ac52b4afd5adb1568a9400000000000000000000000000000000000000000000000000038d7ea4c68000fea919bbcc42901603ebc919dd1aab8b670d998dbc7375f29ed383b91c956c6f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000416dda6838d65082e885504e7ff7843f0c798e0fd305c9677c5c1a927749b198f6636653d125cef39e99a410ff1cfba2b04a5bbb16ec91b9b4a68dc49611d1653d1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xf876a737dc6638d9971fed55cd59c5b3a5b56937':
      stateDiff:
        '0xae0d0de6eda0ed08e955496ff8f4b0af7846fa0fee529014c88d4f8957aae7bb': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with that withdrawal marked unused, an unrelated account submits it and it pays
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: other-key
  call: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  data: '0x50ed40cf000000000000000000000000716419f5b46ef725f5c0ac52b4afd5adb1568a9400000000000000000000000000000000000000000000000000038d7ea4c68000fea919bbcc42901603ebc919dd1aab8b670d998dbc7375f29ed383b91c956c6f00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041750ffe3d33905ddb7a74aa335bc2ab072a80affda2ac497f63f22173a9dd66d710defa08c36eb773bfdea4855a97a83e84b1040478771e4089032ae98b2b7fc31b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x4c2d4912'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xf876a737dc6638d9971fed55cd59c5b3a5b56937':
      stateDiff:
        '0xae0d0de6eda0ed08e955496ff8f4b0af7846fa0fee529014c88d4f8957aae7bb': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same withdrawal signed by another key is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-1271
  bytecode: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  has: 1626ba7e
  absent: true
  says: the code never asks the operator for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: user-deposit
  tx: '0x74f000edc57b3c3f36a54c194c5b8ea75a2485f1443be080ec87fe2a71815892'
  to: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  ok: true
  says: an account that is not the operator paid ETH in
  for:
  - whose
  - notes
- id: token-path
  call: '0xf876a737dc6638d9971fed55cd59c5b3a5b56937'
  data: '0x3bbe3991000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '0xf645eedf'
  says: the withdrawal paid in a token also refuses a bad signature
  for:
  - what
  - justification
  - notes
---

## What happens

This contract pays out ETH on a withdrawal signed by one operator key written into its code, and any account may submit it. If the operator's account takes real code, every withdrawal a user submits fails: the user cannot make the operator vouch, and no function names another key.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0x523b7cf8166026d06d011183d206ff40ef30071bd90dc4363d55fa939ecfffe8) paid out on the operator's signature; run again from an unrelated account it pays, and with another key's signature it is refused.
- The [contract](https://etherscan.io/address/0xf876a737dc6638d9971fed55cd59c5b3a5b56937#code) keeps its [operator key](https://etherscan.io/address/0x510854542414497c00161f79b02dd2e2f840870a) in its code and has no function that replaces it.

## Reviewer notes

### Mechanism

0x50ed40cf takes a recipient, an amount, a withdrawal id and a signature. It refuses a used id, checks the contract's balance, recovers the signer of the withdrawal and requires the operator 0x510854542414497c00161f79b02dd2e2f840870a, an address in the code. It then marks the id used, pays the recipient less a fee and pays the fee recipient. No check is made on the caller. 0x3bbe3991 pays a withdrawal as a token bought through a router; it takes any caller too and needs the same signature. depositETH takes users' ETH, and 0x12b8fe87 sells a user's token and keeps the ETH. No function writes the operator, the code has no proxy slot and no DELEGATECALL, and no function moves ETH out without the operator's signature.

### Checks

- eth_getCode at block 26,680,000: 8,720 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xf876a737dc6638d9971fed55cd59c5b3a5b56937: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $1
- The calls at the block run the real withdrawal of the transaction above, with its id marked unused by override (slot keccak(id, 0) of the used-id map).
- The other-key call signs the same digest with a throwaway key: the contract refuses it.
- Ruled out: an ERC-1271 path, a setter for the operator, an upgrade, a way out without the operator's signature.
- Who sends: all ten withdrawals so far were sent by the operator, though the code takes them from anyone. The money is the depositors' own, so the operator's habit does not cover them.
- Whose money: 0.016 ETH came in, all by depositETH from three accounts, none of them the operator (one is the fee recipient, who deployed the contract), and 0.015 ETH was paid out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4769 (second reading of #4709's set-aside rows): set aside as "the operator sends its own signature", but an unrelated account can submit the signed withdrawal, and the key is fixed. Filed.
- 2026-12-23: #4797: confirmed by another agent; `whose` settled from the deposits, and the second withdrawal path added.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
