---
id: batchcallandsponsor-2a5a816a-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a5a816a0dd8b3fae9d8418a13637799db556943'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf#code
  copies: 6
  family: '0x551e01c4d389fcf7d7f55eb0226c01612e4fd7686cb08f56f956edb59f31e8fd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x2a5a816a0dd8b3fae9d8418a13637799db556943'
  is: delegation
  target: '0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf'
  says: the account's code is an EIP-7702 delegation to 0xe2fb8ede
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x2a5a816a0dd8b3fae9d8418a13637799db556943'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-3
- id: nonceslot
  storage: '0x2a5a816a0dd8b3fae9d8418a13637799db556943'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the logic's batch nonce at this account is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a5a816a0dd8b3fae9d8418a13637799db556943'
  is: '3361132845000'
  says: the account holds 0.0000034 ETH
  for:
  - evidence-3
  - whose
- id: name
  source: '0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf'
  file: contracts/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: rec
  source: '0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf'
  file: contracts/BatchCallAndSponsor.sol
  line: 59
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf'
  file: contracts/BatchCallAndSponsor.sol
  line: 60
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf'
  file: contracts/BatchCallAndSponsor.sol
  line: 72
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - action
  - evidence-2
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a5a816a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x2a5a816a is an account (nonce 3, 0.0000034 ETH) delegated by EIP-7702
    to verified BatchCallAndSponsor 0xe2fb8ede, which runs a signed batch only when the signature recovers to the
    account itself (lines 59-60) or an unsigned batch when the account calls itself (line 72), with no stored key
    and no ERC-1271: if the account took this logic as real code its funds would lock, so PQ-20, INFORMATIONAL;
    the delegation keeps working. The name comes from the delegated code''s verified source. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed execute requires ECDSA.recover == address(this) (BatchCallAndSponsor.sol:59-60), unsigned only msg.sender == this (:72), no other key; node confirms delegation, nonce, balance"
  claims: "8211b6ab97db401dd6a41a353f3966c26378cdb676d9a1bf16e6bead844aee77"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "6cc28628e50aa13dd530cc985c7fa34a2ab772e046faa284900b06b038a8d86e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "e012a0ed3b10d515f8706292332a9b9e2aa4d22e09534c32c0e80d872ecfb65c"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x2a5a816a0dd8b3fae9d8418a13637799db556943) delegates to this logic, has nonce 3 and holds 0.0000034 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xe2fb8ede3e35735388d1b8b1001ba1c3746189cf (verified). execute(calls, signature) hashes the calls with the stored nonce and requires ECDSA.recover of the result to equal address(this) (lines 59-60). execute(calls) requires msg.sender == address(this) (line 72). The logic stores only a nonce (slot 0, 1 at the block: one batch ran) and has no owner, module or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: another key, owner or ERC-1271 path: the logic declares only the nonce and compares the recovered address with address(this) only (lines 26, 59-60, 72).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover calls the precompile with all gas, and the dossier lists no replay of this code family.
- Ruled out: copies: six other addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).
