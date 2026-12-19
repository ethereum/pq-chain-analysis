---
id: contract-fa53fd95-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks its ETH once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  code: bytecode
  code_url: https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code
  copies: 2
  family: 37e160756bfaa553809076bf07f22063
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 806342cde4e8146101855780639e4e73181461019a578063a0ab9653146101af578063a0e67e2b1461040c578063affed0e014610471578063ba9a91a5146104865761009c565b806304622c2e146100d85780631279991b146100ff5780631ed23c8c146101145780632f54bf6e146101295780633644e5151461017057
  says: the dispatcher's eleven functions; none sets owners or the threshold
  for:
  - what
- id: executor
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 600160a01b03821633148061059457506001600160a01b038216155b61059d57600080fd
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: ecrec
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 6020604051602081039080840390855afa15
  says: each signature is recovered by a STATICCALL forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: order
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 826001600160a01b0316816001600160a01b031611801561074657506001600160a01b03811660009081526002602052604090205460ff165b61074f57600080fd
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  fn: getOwners()(address[])
  is:
  - '0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4'
  - '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4'
  - '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  says: the wallet has three owners
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  is: '500000000000000'
  says: the wallet holds 0.0005 ETH
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 1626ba7e
  says: the code never asks an owner through ERC-1271
  absent: true
  for:
  - what
- id: no1271b
  bytecode: '0xfa53fd95cc839363e8aacbd205ce39509be0ef0f'
  has: 20c13b0b
  says: nor through the legacy ERC-1271 selector
  absent: true
  for:
  - what
- id: c0
  code: '0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fa53fd95, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig (0.0005 ETH): execute compares the caller only with the executor argument;
    authorization is the ascending ecrecover and isOwner loop; threshold 2 of 3 owners. Locks once two owners take
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. The row stands for 2 copies; only this address was reviewed.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.0005 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, isOwner mapping slot 2), read from the disassembly. The dispatcher has eleven entries: execute (0xa0ab9653), getOwners, isOwner, threshold, nonce, DOMAIN_SEPARATOR and constant views. execute requires the executor argument to be msg.sender or zero (a restriction on who sends, not an approval), hashes the typed transaction with the nonce, then for each signature calls precompile 1 by STATICCALL with all remaining gas and requires each recovered address to exceed the previous one and be flagged in isOwner. The only SSTORE increments the nonce; no DELEGATECALL. The other CALLER reads are in events. threshold is 2 and getOwners returns three empty accounts; nonce is 0, so no payout has run.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the only storage write is the nonce increment; no delegatecall.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
