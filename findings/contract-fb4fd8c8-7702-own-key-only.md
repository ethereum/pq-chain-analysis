---
id: contract-fb4fd8c8-7702-own-key-only
format: 2
title: Signed-swap account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca#code
  proxy_of:
  copies: 2
  family: '0x07bff771110a92fa0c40ad89c5847f2bf946eb1443630d5d5076a40be7d1dae4'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca'
  is: delegation
  target: '0xb6ebf69e3639069122d161625583f24cfe581608'
  says: the account's code is an EIP-7702 delegation to the logic at 0xb6ebf69e
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: entry
  bytecode: '0xb6ebf69e3639069122d161625583f24cfe581608'
  has: 80633c48dcfd1461009457
  says: the dispatch of the logic's signed entry 0x3c48dcfd
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0xb6ebf69e3639069122d161625583f24cfe581608'
  has: 61079357303303610d5e57
  says: ADDRESS and CALLER subtracted, then a branch to 0x0d5e when they differ
  for:
  - action
  - evidence-2
  - what
- id: selferr
  bytecode: '0xb6ebf69e3639069122d161625583f24cfe581608'
  has: 5b7f16cece48000000000000000000000000000000000000000000000000000000005f52336004523060245260445ffd
  says: at 0x0d5e, a revert with error 0x16cece48 carrying CALLER and ADDRESS
  for:
  - evidence-2
- id: own
  bytecode: '0xb6ebf69e3639069122d161625583f24cfe581608'
  has: 5b90612ed1565b90929192612f0b565b16308103610c9d57
  says: the result of routines 0x2ed1 and 0x2f0b masked and subtracted from ADDRESS, then a branch to 0x0c9d on a difference
  for:
  - action
  - evidence-1
  - justification
  - what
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == ADDRESS together with a signature recovering ADDRESS (the account); onMorphoFlashLoan needs CALLER == Morpho and a transient flag the signed entry set; checks ok at 26650000"
  claims: "6e822d73c086b621f5ea201ee3f3f08f234b735e581336183548fce35774ac38"
related: []
---

## What happens

This account runs unverified swap logic through an EIP-7702 delegation, which keeps working. Its swap runs only when the account calls itself with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0xb6ebf69e3639069122d161625583f24cfe581608#code) runs its swap only when the signature recovers the account itself.
- The [same entry](https://etherscan.io/address/0xb6ebf69e3639069122d161625583f24cfe581608#code) also reverts unless the caller is the account itself.
- The [account](https://etherscan.io/address/0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca) delegates to this logic, has nonce 10 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xb6ebf69e3639069122d161625583f24cfe581608, a swap and flash-loan executor. Its signed entry 0x3c48dcfd reverts unless CALLER equals ADDRESS (pc 0x100-0x106, error 0x16cece48), checks a deadline and an unused nonce (usedNonce mapping), then recovers the signer with an ECDSA routine (pc 0x2ed1, 0x2f0b) and requires it to equal ADDRESS (pc 0x470-0x478, error 0xa9a62ec7). onMorphoFlashLoan (0x31f57072) runs only for the Morpho contract during a flash loan this entry started (a transient flag); usedNonce (0x9723fb6d) is a view. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb6ebf69e3639069122d161625583f24cfe581608)
- the delegate 0xb6ebf69e3639069122d161625583f24cfe581608 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca: not verified
- Sourcify/Blockscout/Routescan for 0xb6ebf69e3639069122d161625583f24cfe581608: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): three dispatched selectors; the self-call gate and the signer comparison on the signed entry. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only persistent storage is the usedNonce mapping; the rest is transient.
- Copies: 2 accounts delegate to 0xb6ebf69e3639069122d161625583f24cfe581608 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == ADDRESS together with a signature recovering ADDRESS (the account); onMorphoFlashLoan needs CALLER == Morpho and a transient flag the signed entry set. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
