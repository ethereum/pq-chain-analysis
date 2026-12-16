---
id: contract-42a2438c-rotate-signer-before-migrating
format: 2
title: Vault's signed prices stop if its price signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the price signer moves to real code; the operator can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  code: bytecode
  code_url: https://etherscan.io/address/0x42a2438ccab942d836d92a037eb0a0d0b5fab24c#code
  proxy_of: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0b05b4c57e3341b3eb1063a458e4610932c562b9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new price signer with setPriceSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  has: '60006001868686866040516000'
  says: the code pushes the ecrecover precompile address 1 with the four signature inputs
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the price data is hashed with the Ethereum Signed Message prefix before recovery
  for:
  - evidence-1
- id: compare
  bytecode: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  has: 5b6097549091506001600160a01b03166127628260ff606086013516608086013560a0870135613c9b565b600160
  says: the price check loads slot 0x97 and compares it with the address recovered from v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  has: 7f44617461206e6f742066726f6d2074727573746564207369676e6572
  says: a mismatch reverts with the reason Data not from trusted signer
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  slot: '0x97'
  is: '0x5066fa24841fba04b7f3ff289b2d74f277e59d35'
  says: the stored price signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x5066fa24841fba04b7f3ff289b2d74f277e59d35'
  is: empty
  says: the price signer has no code at the block
  for:
  - what
- id: age
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  fn: MAX_PRICE_AGE_SECONDS()(uint256)
  is: 600
  says: a signed price may be at most 600 seconds old
  for:
  - what
- id: no1271
  selector: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a signer with code
  for:
  - what
- id: setter
  bytecode: '0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc'
  has: 609780546001600160a01b0319166001600160a01b0392909216919091179055
  says: setPriceSigner writes the new address into slot 0x97
  for:
  - evidence-2
  - justification
- id: rotate
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb12779d4d00db5b851834b057df2ff6b8e87779a'
  is: 0x
  says: setPriceSigner succeeds when the operator calls it
  for:
  - action
  - evidence-2
  - justification
- id: refused
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Not an Operator
  says: setPriceSigner reverts for a caller without the operator role
  for:
  - evidence-2
- id: operator
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0xb12779d4d00db5b851834b057df2ff6b8e87779a'
  says: the holder of the operator role at the block
  for:
  - action
  - evidence-2
  - justification
- id: operator-count
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 1
  says: the operator role has one member
  for:
  - evidence-2
- id: operator-live
  nonce: '0xb12779d4d00db5b851834b057df2ff6b8e87779a'
  is: 166
  says: the operator account has sent 166 transactions
  for:
  - justification
- id: withdraw-gated
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  data: '0x33bc940700000000000000000000000033d0568941c0c64ff7e0fb4fba0b11bd37deed9f0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001c1829a79369393e29e163c04e3665918a47fdf9daf2d181a8df4857ff8a05471f53616e92ed284b863e15ca16d96f04e4c36e240a3427e408846832e4882c048000000000000000000000000033d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Data not from trusted signer
  says: the RAMP withdrawal with a price signed by another key is refused at the signer check
  for:
  - what
- id: withdraw-live
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  data: '0x33bc940700000000000000000000000033d0568941c0c64ff7e0fb4fba0b11bd37deed9f0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001c1829a79369393e29e163c04e3665918a47fdf9daf2d181a8df4857ff8a05471f53616e92ed284b863e15ca16d96f04e4c36e240a3427e408846832e4882c048000000000000000000000000033d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Nothing to withdraw
  says: with that key stored as signer the withdrawal passes every guard and stops only because the caller has no
    deposit
  for:
  - what
- id: ramp-registered
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  fn: tokenExists(address)(bool)
  args:
  - '0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  is: true
  says: RAMP is a registered token of the vault
  for:
  - what
- id: ramp-pool
  call: '0x42a2438ccab942d836d92a037eb0a0d0b5fab24c'
  fn: getPoolBalance(address)(uint256)
  args:
  - '0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  is: '9737736494437386163670'
  says: the vault reports 9,737.7 RAMP in its RAMP pool
  for:
  - what
- id: ramp-held
  call: '0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca7e4c75c1ceed4a5e3033e8f22d3dab9ff0ea92'
  is: '9737736494437386163670'
  says: the RAMP pool contract holds that RAMP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-42a2438c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RampVault proxy (unverified implementation 0x1b9f08b0, added): signed prices are checked against
    one stored price signer (no code, never sent a transaction), at most 600 seconds old, no ERC-1271; the single
    operator can replace it with setPriceSigner. Migration notice, PQ-17, INFORMATIONAL, candidate on bytecode evidence.
    Refuter agreed. Correction after verify_card asked for the path''s state: the author, at the reader''s request,
    added checks that RAMP is registered with 9,737.7 RAMP in its pool and that a test-signed withdrawal passes
    every guard, and What happens now says the path is live.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare/reject/signer checks show ecrecover against slot 0x97; rotate/refused show operator-only setPriceSigner; withdraw-live shows the signed RAMP path is live"
  claims: "bd5a7e3a94d8c1ef4feaf38e2b3f238a2940c66670220a6ca8f81ef30e58dffd"
related: []
---

## What happens

This vault checks token prices signed with ECDSA by one stored price signer, at most 600 seconds old. The path is live: withdrawing RAMP takes such a price, and the vault's RAMP pool holds 9,737 RAMP. If the signer's account takes real code, those calls revert; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1b9f08b0198f42dbec2c894be04616c9c1ba7dcc#code) recovers the price signature with ecrecover and reverts unless it comes from the stored signer.
- The [operator](https://etherscan.io/address/0xb12779d4d00db5b851834b057df2ff6b8e87779a) can replace the signer with setPriceSigner; other callers are refused.

## Reviewer notes

### Mechanism

Unverified implementation 0x1b9f08b0 behind this EIP-1967 proxy. Three entry points (0x33bc9407, 0x72122826, 0x7cb8777b) call a check (offset 0x2725) that hashes the price data with the Ethereum Signed Message prefix, recovers it through ecrecover with all gas, compares it with slot 0x97 ('Data not from trusted signer') and rejects a timestamp in the future or older than 600 s. 0x33bc9407 is the withdrawal: it requires tx.origin == msg.sender, then the signed price, then that the token is not bridged, that its type allows withdrawing, calls the token's pool, computes the caller's withdrawable amount and reverts 'Nothing to withdraw' when it is zero. No pause flag is read on the way. A simulated call with a test key stored in slot 0x97 passes every guard up to 'Nothing to withdraw' for an account with no deposit; without that override the same call fails at the signer check. 0x72122826 returns the withdrawable amount under a signed price. setPriceSigner (0x63323ddd) needs OPERATOR_ROLE and writes slot 0x97. At the block slot 0x97 holds 0x5066...9d35 (no code, nonce 0); OPERATOR_ROLE has one member, EOA 0xb127...779a (nonce 166). RAMP is registered and getPoolBalance(RAMP) is 9,737.7 RAMP, held by 0xca7e...ea92. The proxy admin 0x0b05...62b9 is owned by contract 0xdac2...5a86.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the implementation.
- Ruled out: a signature another party holds and acts on later: a signed price is rejected once older than 600 seconds, so it is used at once.
- Ruled out: a fixed gas amount: the ecrecover call passes GAS, all remaining gas.
- Ruled out: an unset or replaced key: slot 0x97 holds a non-zero address with no code at the block.
- Ruled out: unused code: the proxy is initialized (slot 0 is 1) and holds roles and addresses in its own storage.

### Questions

- Which tokens besides RAMP are registered, and when was a signed-price function last called before the block?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
