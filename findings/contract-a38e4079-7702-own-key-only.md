---
id: contract-a38e4079-7702-own-key-only
format: 2
title: This batch account's signed batches stop if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  code: bytecode
  code_url: https://etherscan.io/address/0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep this account's EIP-7702 delegation, or move it to logic that accepts another key, before it takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: delegation
  target: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  says: the account's code is an EIP-7702 delegation to 0x65a7...13b6
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: logic
  code: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  is: contract
  bytes: 1538
  says: the logic is 1,538 bytes of contract code
  for:
  - notes
- id: nonce
  nonce: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: 880
  says: 'the account has sent 880 transactions: an EOA in use'
  for:
  - evidence-2
  - whose
- id: bnonce
  call: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  fn: nonce()(uint256)
  is: '2'
  says: the logic's batch counter reads 2 for this account
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: '60998600992'
  says: the account holds 60,998,600,992 wei
  for:
  - evidence-2
  - what
- id: ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: '51136979921065755'
  says: the account holds 0.051136979921065755 APE
  for:
  - evidence-2
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xb0a6952b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181756a23baaadceea0c431ee7e5008182544fe58095f838fcd2a6a3df5baed010f7bd3f10cccc9fd32bdde0de89c21a8f5dc71c013ffa1f5addff6118dc901c71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010065a7d6d30e22d11374c85008a487bbed713413b6'
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a test account given the delegation to this logic runs a batch signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xb0a6952b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c104691665f775376a9f57bb877ce55fabbad7110d41d5ff3ef4c78daa17236a3d150e1bc7aeea972d29b96e13c8b7d9285f8d807de09308d1d5ddbdf696df981b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010065a7d6d30e22d11374c85008a487bbed713413b6'
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad sig
  says: the same batch signed by one other key reverts with bad sig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: '62616420736967'
  says: the logic's runtime code holds the revert text bad sig
  for:
  - evidence-1
- id: dispatch
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: 8063affed0e014610036578063b0a6952b1461005c575f80fd
  says: the logic's dispatcher matches only nonce() and 0xb0a6952b, then reverts
  for:
  - notes
- id: gas
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: 5afa
  says: the logic's STATICCALL is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
  pattern: PQ-20
reviews:
- who: r-a38e4079, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account in use (nonce 880, batch counter 2) delegating to unverified batch logic 0x65a7d6d3,
    whose row is removed: its signed batch runs only when the signature recovers the account''s own address, with
    no ERC-1271 path. INFORMATIONAL PQ-20, funds-locked: it holds ETH and APE. Refuter agrees; card checked and
    stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, own and other show 7702 logic that accepts only the account's own key (bad sig otherwise); dispatch and no1271 show no other key path; counter 2 and balances read at block"
  claims: "508f27ead66b1b96d091bd1cb2f477cd6fe94f6bed6c6ee55e4032f0eb0c4f19"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "a7fda3f48f624854fa13b3c2f14b34b888fa54687381ed2b446010eba815f8ac"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok, 1 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "a009b462de8348b8e7b532232e828fe72cabb5ab7f4290cc5366b3d2e7044c39"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working under EIP-8151. Run as a test account's logic, it executed a batch signed by that account's key and reverted with "bad sig" for another key. Its batch counter here reads 2; it holds ETH and APE.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x65a7d6d30e22d11374c85008a487bbed713413b6#code) executed a batch signed by the account's own key and reverted with "bad sig" for another key.
- The [account](https://etherscan.io/address/0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31) delegates to this logic, has nonce 880, a batch counter of 2, and holds 60,998,600,992 wei and 0.0511 APE.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x65a7d6d30e22d11374c85008a487bbed713413b6 (unverified, 1,538 bytes). The logic's dispatcher matches only nonce() (0xaffed0e0) and the signed batch 0xb0a6952b, then reverts. The batch recovers the signer through the ecrecover precompile, with GAS before the STATICCALL, and its code holds the revert text "bad sig". The logic has no ERC-1271 isValidSignature selector. Under the delegation placed at test account 0x7e5f...5bdf with its counter slot set to zero, a batch to 0x...dEaD signed by that account's key returned, and the same batch signed by another key reverted with "bad sig"; the calldata differs only in the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the logic has no isValidSignature(bytes32,bytes) selector, and its dispatcher matches only nonce() and the signed batch.
- Ruled out: breaks-by-itself: the logic's STATICCALL is preceded by GAS, so the recovery gets all remaining gas, and an EIP-7702 delegation keeps recovering.
- Ruled out: unused-implementation: this is the delegating account in use (nonce 880, batch counter 2), not the logic.
- Ruled out: direct-path: the logic's dispatcher matches only nonce() and the signed batch, so the logic offers no second function that moves value.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
