---
id: contract-4c13eb8c-7702-own-key-only
format: 2
title: Account's signed requests stop if it takes guardian logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x4c13eb8cf5f526d627784205e396dddb2cd88ace'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x4c13eb8cf5f526d627784205e396dddb2cd88ace#code
  proxy_of: null
  copies: 1
  family: '0x2c621a3d431b3704093a78e1e8caf1be12f7396f1057c6bf03c91117a2d8f654'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at the block: the account delegates to 0x11c22299; own/other show its signed entry accepts the account's own key and refuses another; the logic has no ERC-1271 selector; the account has nonce 13 and 0.00000623 ETH; as real code its key recovers nothing and it cannot send, so its funds lock. Candidate with no open question."
  claims: "d09229dacbcc7ec09ca4b23e634c1bc654004e98491c61be13220392d3932bc2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other (account's key accepted, another key reverts 0x30cd7471), deleg, no1271, bal and nonce pass at the block; EIP-8151 ref backs that its signed requests stop as real code"
  claims: "b0d16a0adf9b56bd793ae29c20c806eaab6e5473687ab3d851e37d7e9992af39"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (6 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "9360adca4f90a371dc7349b8667a26067b18f76b222f0892d9a18a2c4452d858"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other show the signed entry takes only the account's key; deleg, no1271, bal and nonce pass; title, text and liveness agree that signed requests stop."
  claims: "2e5f7622597385dce8c9ad9eda38c01d7b72c2b0d1b3ffee16300ac28292b782"
related: []
checks:
- id: own
  call: '0xd5d74081d8ee86e2f336b44c331936fe0e69180e'
  data: '0xb5893d42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412389d5af69e951493540e61f4386ec006f61090e58117d32f97e43e89098a8b25c74db42d59f836f1c0023afeac046b8c5611e7fb3eb1515ef4f1b77cc4ad1161c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xd5d74081d8ee86e2f336b44c331936fe0e69180e':
      code: '0xef010011c222991bfb46a14653babf3bea028405cbd584'
  says: a signed call with the account's own key does not revert on the account given the delegation
  for:
  - evidence-1
  - justification
  - what
  - action
- id: other
  call: '0xd5d74081d8ee86e2f336b44c331936fe0e69180e'
  data: '0xb5893d4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbe058e67fd6ef8867d95c7cc77bd8c455d19ee165dff6f66b3638074d10467c769c07f26798314cd57c388c9793044eeab3a67df8e00554334b918c91b5ddfc1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x30cd7471'
  override:
    '0xd5d74081d8ee86e2f336b44c331936fe0e69180e':
      code: '0xef010011c222991bfb46a14653babf3bea028405cbd584'
  says: the same call signed by another key reverts on the same account
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x11c222991bfb46a14653babf3bea028405cbd584'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - what
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0x4c13eb8cf5f526d627784205e396dddb2cd88ace'
  is: delegation
  target: '0x11c222991bfb46a14653babf3bea028405cbd584'
  says: the account's code is an EIP-7702 delegation to the logic at 0x11c2…d584
  for:
  - what
  - justification
  - action
  - evidence-2
  - name
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c13eb8cf5f526d627784205e396dddb2cd88ace'
  is: '6232279307280'
  says: the account holds 0.00000623 ETH
  for:
  - evidence-2
- id: nonce
  nonce: '0x4c13eb8cf5f526d627784205e396dddb2cd88ace'
  is: 13
  says: the account has a nonce of 13
  for:
  - evidence-2
  - notes
---
## What happens

This account delegates to unverified guardian logic at 0x11c22299 through EIP-7702, which keeps working. Its signed request accepts only the account's own key. As real code the account's own key recovers nothing, so its signed requests stop.

## Evidence

- The [logic](https://etherscan.io/address/0x11c222991bfb46a14653babf3bea028405cbd584#code) accepts a signed request from the account's own key and refuses another key's signature.
- The [account](https://etherscan.io/address/0x4c13eb8cf5f526d627784205e396dddb2cd88ace) delegates to this logic, has a nonce of 13 and holds 0.00000623 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0x11c222991bfb46a14653babf3bea028405cbd584, unverified guardian logic. Its signed entry 0xb5893d42 accepts a 65-byte signature that recovers to address(this): the call checks own and other differ only in the signing key, and another key reverts 0x30cd7471. The logic has no ERC-1271 selector. As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; as real code the account's own key would recover nothing, and EIP-3607 stops it sending; whether its funds lock is the open question below.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $0 (0.00000623 ETH; value.usd rounds to 0); nonce 13. The logic's call checks were re-run at the block. The study's delegate scan lists 1 account delegated to this logic at the block; this card is it and has no copies. Ruled out: an ERC-1271 path (no isValidSignature selector).

### Questions

- Reviewer (#3522): performUpkeep (0x4585e33b) has no caller check and, while the guardian is active (it expires 2027-06-16), sweeps the listed tokens and ETH above 0.001 to the destination the account stored (0xc770f2ee1d4730b5a724574421be077a81c90334), with no signature. Until then the funds do not lock if the account takes real code; after expiry they would. Is the card's impact funds-locked, or liveness until expiry? It needs a call check of performUpkeep from a stranger and a read of the expiry before it can be confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
