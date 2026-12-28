---
id: contract-06291eee-signer-quorum
format: 2
title: "PulseChain bridge pool would pay out on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys empty the pool once it is unpaused; 103 payout requests aren't marked paid, so users may be waiting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x534aa140680d4fc72905b32d9b8a85b8dcb43c7a1fc32f44986623cea0aee048.sol"
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Leave this pool closed and use one that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "tx-release"
  tx: "0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c"
  to: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  ok: true
  says: "a real signed release sent to this pool by a relayer succeeded"
  for:
  - evidence-1
- id: "relayer"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "isRelayer(address)(bool)"
  args: ["0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"]
  is: "true"
  says: "that sender 0xd8d979cc...ef95 is a relayer"
  for:
  - evidence-1
- id: "paused"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "paused()(bool)"
  is: "true"
  says: "the pool is paused at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x06291eee038e94e8dec2b3bfb6e030c0b5615506"]
  is: "0"
  says: "it holds 0 FiatTokenProxy -> 0x43506849d7c04f9138d1a2050bbf3a0c054402dd FiatTokenV2_2 at the block"
  for:
  - evidence-2
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x06291eee038e94e8dec2b3bfb6e030c0b5615506"]
  is: "0"
  says: "the pool holds no ETH"
  for:
  - evidence-2
- id: "unpause-owner"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x3f4ba83a"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: "the owner can unpause the pool"
  for:
  - evidence-2
- id: "relayer-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "336000908152600a60205260409020549094915060ff16156118f757"
  says: "0x7ae07c7f first requires the caller to hold the relayer flag (mapping slot 10)"
  for:
  - what
- id: "thresh-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "6116b393898988612b4f565b6006541161188257"
  says: "it counts valid signatures and reverts when slot 6, the threshold, exceeds the count"
  for:
  - what
- id: "rec"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "60015afa15610e17576000516001600160a01b0316801561331857"
  says: "each signature is recovered by a call to address 1 given all remaining gas; a zero result jumps to a revert"
  for:
  - what
- id: "signers"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x94cf795e"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000ef9ca24badc9f1d47a97485c2e77637fd2dd6a2000000000000000000000000f9dd704b12701f93f6411c52faaef1367ce7c395000000000000000000000000d69249093b55c45c2dfb5ad52640d757e2b1d291"
  says: "getSigners lists three signers at the block"
  for:
  - what
- id: "threshold"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "signatureThreshold()(uint256)"
  is: "2"
  says: "the signature threshold is 2"
  for:
  - what
- id: "pause-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "60ff6010541661090f57"
  says: "it then reverts with EnforcedPause while the pause flag in slot 16 is set"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "owner()(address)"
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "zero-revert"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "5b638baa579f60e01b60005260046000fd"
  says: "that jump target reverts with InvalidSignature, failing the whole call"
  for:
  - notes
  - justification
- id: "signer-map"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "60ff6040600083815260086020522054161561330f57"
  says: "a recovered address counts only if it holds the signer flag in mapping slot 8"
  for:
  - notes
  - justification
- id: "slot6"
  storage: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "slot 6, read by the release, holds the threshold 2"
  for:
  - notes
  - justification
- id: "token"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x7c66d1420000000000000000000000000000000000000000000000000000000000000001"
  is: "000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the pool's token on this chain is USDC"
  for:
  - notes
  - justification
- id: "owner-code"
  code: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "empty"
  says: "the owner is a key without code"
  for:
  - notes
  - justification
- id: "owner-nonce"
  nonce: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner has nonce 426, a live key"
  for:
  - notes
  - justification
  min: 426
- id: "tx-pause"
  tx: "0xee89e886cb8d7bb37a545060f84d5ec873bd1e3ef681086cc3bb9babd9dec5b1"
  to: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  ok: true
  says: "the owner's pause of 2026-08-20 succeeded"
  for:
  - notes
  - justification
- id: "code-0ef9ca"
  code: "0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2"
  is: "empty"
  says: "signer 0x0ef9ca24 has no code"
  for:
  - notes
  - justification
- id: "code-f9dd70"
  code: "0xf9dd704b12701f93f6411c52faaef1367ce7c395"
  is: "empty"
  says: "signer 0xf9dd704b has no code"
  for:
  - notes
  - justification
- id: "code-d69249"
  code: "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"
  is: "empty"
  says: "signer 0xd6924909 has no code"
  for:
  - notes
  - justification
- id: "paid-id"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x4ff66ca8fbb876c82e6912abed779ff83dc7b5b9dc80778887dfd1dc1b1c30a33b4788ee"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a request the pool paid is marked as used"
  for: [notes]
- id: "unpaid-id"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x4ff66ca857ac867d6fba135f394c23f1c345c6420bb946755647f15f3675e079eb6ede82"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the largest open request, for 8,000.22 USDC, is not marked as used"
  for: [justification, notes]
- id: "waiting-read"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f0baaad0dbed19e4e348d6274daa06848970e996/closed-paths/README.md"
  says: "the record of the count: 7,041 requests, 103 of them not marked as paid"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: payout reverts while paused, paused at the block, owner key can unpause; 2-of-3 signer keys. LOW per step 1."
  claims: "869459dfc7ad0908de31a15ad176fa41845df0574d56aaded1c80883d7272e93"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: unpaid-id and the cited count show requests not marked paid, so condition 3 fails; the owner only changes ECDSA signers, so the fix is a new pool."
  claims: "e820ebf59fc12eeb3be68e351a0cf3d5eb7d6a2778367b98e663d9d81b9bbf4d"
related:
- contract-06291eee-rotate-signer-before-migrating
---

## What happens

This bridge pool pays out when a relayer brings ECDSA signatures from two of its three signers. The owner emptied and paused it in August 2026. If it is used again, a quantum attacker who derives those keys can take what it holds.

## Evidence

- [A payout](https://etherscan.io/tx/0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c) sent by a relayer succeeded; none of the three signers has code.
- [The owner paused the pool](https://etherscan.io/tx/0xee89e886cb8d7bb37a545060f84d5ec873bd1e3ef681086cc3bb9babd9dec5b1) on 2026-08-20; it holds nothing at the block, and the owner can unpause it.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. 0x7ae07c7f (pc 0x1597) requires the caller's relayer flag (mapping slot 10, pc 0x1605), reverts with EnforcedPause while slot 16's flag is set (pc 0x1621), then builds a digest and calls the signature routine (pc 0x2b4f -> 0x0c68 -> 0x31d1). The routine walks the 65-byte signatures, recovers each by STATICCALL to address 1 with all remaining gas (pc 0x3275), reverts with InvalidSignature (0x8baa579f) when the result is zero (pc 0x3318), skips addresses without the signer flag (mapping slot 8, pc 0x328d) and counts distinct signers. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): of the 7,041 requests to be paid here that PulseChain's pool logged, 103 from 31 accounts, for 100,395 USDC, are not marked as paid in this pool at the block. Whether they were paid or refunded elsewhere is not known; a record that all were would make it LOW. The owner can only change ECDSA signers; the fix is a new pool that checks a post-quantum signature.

### Checks

- eth_getCode at block 26,700,000: 13,559 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xd79ee932cae422adb5df10ac5590d8205de63395
- Sourcify and Etherscan for 0x06291eee038e94e8dec2b3bfb6e030c0b5615506: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the signers, the threshold, the relayer, the balances and the owner read at the block; re-rated MEDIUM to LOW (exposure rubric, step 1): the pool is paused, so nothing can be taken at the block; impact set to liveness.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): payout requests are not marked as paid.
