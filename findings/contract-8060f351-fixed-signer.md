---
id: contract-8060f351-fixed-signer
format: 2
title: Red packet claims stop if the packet's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A packet's key is fixed when it is made; with real code there, nobody can claim, and the creator takes the rest back.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/266d1a7a6a2b6f918f8197359966922617d68ed9dcbd1c05e35b3147c66a0d00.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Sign red packets with a key that never takes real code, and let open packets run out before that key migrates.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a049-5ce3-744a-80ff-e5aa27452d0a, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim recovers the packet key's signature over the claimer; the creator names that key at creation and alone refunds after expiry, so a claimer cannot make the key vouch."
  claims: "d8af7cdd7bda6a0e3ef014f9fbce1baf8134d5ab9fee7d0c220e0659f1706e36"
- who: "skylenet:T-01a2a049-5ce3-744a-80ff-e5aa27452d0a, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim recovers the packet key's signature over the claimer; the creator names that key at creation and alone refunds after expiry, so a claimer cannot make the key vouch."
  claims: "8508f29a1e1ba8f31ad2c7f9a024fbeddc514b47ade215f5b1220db833e0732b"
related: []
unfixed: third-party
checks:
- id: claim-tx
  tx: '0x65db5050bf6363df745f64a1b9bb49aaef0979c51e3a069c96ff2ecbc1433fb5'
  to: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  ok: true
  says: a claimer sent the claim of packet 2 itself and was paid
  for:
  - what
  - evidence-1
  - notes
- id: create-tx
  tx: '0xa874be48878a94f52e053cb92389cf986f5654a457197e9784f90eabf83c4269'
  to: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  ok: true
  says: the creator made packet 2 and named its signing key
  for:
  - what
  - evidence-2
  - whose
  - justification
  - notes
- id: refund-tx
  tx: '0xfcbfc204a12d0de1ab3ce413d6ac7b11121a3ed501a80c886698fa8e667d3622'
  to: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  ok: true
  says: the creator took back an expired packet's rest with a direct call
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: recovered
  call: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  data: '0x97aba7f9accbd6b7fadbfc0b1e602c7cca5f00da14943917e04c748653fc95304c6377c4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417e11e6c0e028b038264a27234788c18be7fcfc96863abde73ed3651b33b7b58377c2b265e031a132905c53e7eb618ea727e7a6eed4558fabbba7d9ac434433561b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000079f3d44068c4ad4a71474437186ae295440d9196'
  says: the claimer's signature recovers to that key, 0x79f3d44068c4ad4a71474437186ae295440d9196
  for:
  - what
  - evidence-1
  - action
  - notes
- id: claim-altered
  call: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  data: '0xad68a843000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cd3f0ca69721c985a9e21bf654e81b7d85aeaf15000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417e11e6c0e008b038264a27234788c18be7fcfc96863abde73ed3651b33b7b58377c2b265e031a132905c53e7eb618ea727e7a6eed4558fabbba7d9ac434433561b00000000000000000000000000000000000000000000000000000000000000'
  at: 26605003
  reverts: true
  from: '0xcd3f0ca69721c985a9e21bf654e81b7d85aeaf15'
  says: a claim with another signature is refused as invalid
  for:
  - what
  - justification
  - notes
- id: claim-call
  call: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  data: '0xad68a843000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cd3f0ca69721c985a9e21bf654e81b7d85aeaf15000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417e11e6c0e028b038264a27234788c18be7fcfc96863abde73ed3651b33b7b58377c2b265e031a132905c53e7eb618ea727e7a6eed4558fabbba7d9ac434433561b00000000000000000000000000000000000000000000000000000000000000'
  at: 26605003
  is: 0x
  from: '0xcd3f0ca69721c985a9e21bf654e81b7d85aeaf15'
  says: the real claim passes one block before it was mined
  for:
  - notes
- id: no-1271
  bytecode: '0x8060f351b94c74991267eecf9c8238b858052a5a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8060f351b94c74991267eecf9c8238b858052a5a'
  is: '18000'
  says: the contract holds 0.018 USDC, the expired packet 3
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

A creator puts tokens in a red packet and names a signing key for it. A claimer needs that key's signature on its own address and sends the claim itself. If the key's account takes real code, the claims fail. The creator takes back what is left once the packet expires.

## Evidence

- A [claimer](https://etherscan.io/tx/0x65db5050bf6363df745f64a1b9bb49aaef0979c51e3a069c96ff2ecbc1433fb5) was paid with a signature that recovers to the packet's key.
- The [creator](https://etherscan.io/tx/0xa874be48878a94f52e053cb92389cf986f5654a457197e9784f90eabf83c4269) named that key when it made the packet; the [decompiled code](code/266d1a7a6a2b6f918f8197359966922617d68ed9dcbd1c05e35b3147c66a0d00.sol) has no function that replaces it.
- The [creator](https://etherscan.io/tx/0xfcbfc204a12d0de1ab3ce413d6ac7b11121a3ed501a80c886698fa8e667d3622) took back an expired packet's rest with a direct call.

## Reviewer notes

### Mechanism

9470eb3f creates a packet: token, kind, total, count, expiry, signing key. ad68a843 is the claim: the caller must not have claimed, the packet must be open, and ecrecover over the EIP-191 hash of (packet id, caller) must give the packet's key; it pays msg.sender. claimRefund (0x5b7baf64) pays the rest to the creator after the expiry, with no signature. A claimer submits a signature that is not its own, so only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 5,445 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x8060f351b94c74991267eecf9c8238b858052a5a: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $0
- Packets 0 to 3 exist at the block and all have expired; packet 3 still holds 0.018 USDC, which its creator can take.
- Ruled out: an ERC-1271 path, a setter for a packet's key, an upgrade, an owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: read the decompiled code and the transactions for #4657 and filed.
