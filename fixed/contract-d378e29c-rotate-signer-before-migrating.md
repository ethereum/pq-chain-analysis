---
id: contract-d378e29c-rotate-signer-before-migrating
format: 2
title: Red packet claims stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd378e29cf06804641203c493a1230c63201d8503'
  code: bytecode
  code_url: https://etherscan.io/address/0xd378e29cf06804641203c493a1230c63201d8503#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf51548cfb4dee5a7dfe0e7723577021beaa26087'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPublicKey before moving its account to real code; packets made earlier keep the
  old key.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 5b600384015473ffffffffffffffffffffffffffffffffffffffff16610c8187828b8b336116ae565b610ccd57
  says: claim passes the packet's stored signer to the recover-and-compare routine and reverts on a mismatch
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: copy
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff168160030160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: creating a packet copies the key in slot 5 into the packet's fourth word
  for:
  - action
  - evidence-2
  - what
- id: setter
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 5b6103c96114a3565b600580547fffffffffffffffffffffffff00000000000000000000000000000000000000001673ffffffffffffffffffffffffffffffffffffffff92909216919091179055
  says: setPublicKey runs the owner check, then writes the new address into slot 5
  for:
  - action
  - evidence-2
  - justification
- id: setter-sel
  selector: '0xd378e29cf06804641203c493a1230c63201d8503'
  fn: setPublicKey(address)
  says: the code dispatches setPublicKey(address)
  for:
  - evidence-2
- id: onlyowner
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 5b60005473ffffffffffffffffffffffffffffffffffffffff163314610f7d57
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xd378e29cf06804641203c493a1230c63201d8503'
  fn: owner()(address)
  is: '0xf51548cfb4dee5a7dfe0e7723577021beaa26087'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xf51548cfb4dee5a7dfe0e7723577021beaa26087'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: signer
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: 5
  is: '0x16178b55b663fa065f8054391c15cda30b700add'
  says: the contract's signer key at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x16178b55b663fa065f8054391c15cda30b700add'
  is: empty
  says: the signer is an account without code, controlled by an ECDSA key
  for:
  - evidence-3
  - justification
  - what
- id: packet-signer
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0x42c2513d24ebc7911a8f64afb67a300cc1749f448b0a0ce29494d72d0390b6'
  is: '0x16178b55b663fa065f8054391c15cda30b700add'
  says: the first packet stores the same signer key
  for:
  - evidence-3
- id: count
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: 1
  is: 5
  says: the list of packets created holds five ids
  for:
  - what
- id: exp-1
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0x0042c2513d24ebc7911a8f64afb67a300cc1749f448b0a0ce29494d72d0390b3'
  is: '0x64b10f7300000000000000000003c99c00000000000000000000000000000000'
  says: packet 0xd906… expires at 0x64b10f73 (2023-07-14)
  for:
  - what
- id: exp-2
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0x1634882b6ecebb52907f49d63688cca320c4d30664bdb6c24d322461a9e03ffb'
  is: '0x65140a1b0000000000071afd498d000000000000000000000000000000000000'
  says: packet 0xbefc… expires at 0x65140a1b (2023-09-27)
  for:
  - what
- id: exp-3
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0x29f262967a521eb42bb6d8a7730db45ec16108c0396b94a6ecf0212ab400aaa3'
  is: '0x6514d633000000000000b5e620f4800000000000000000000000000000000000'
  says: packet 0x3e22… expires at 0x6514d633 (2023-09-28)
  for:
  - what
- id: exp-4
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0x662c8c372578fbc32fb41a27fabcce1fcafcb9a467f5fc56b049cf5f62121411'
  is: '0x6527bf97000000000000000000030d4000000000000000000000000000000000'
  says: packet 0x3c9b… expires at 0x6527bf97 (2023-10-12)
  for:
  - what
- id: exp-5
  storage: '0xd378e29cf06804641203c493a1230c63201d8503'
  slot: '0xefef55ed0431fed75c6874a2601e3b53450f1ea0fbddedacd51b594bff397466'
  is: '0x6527cfc300000000000000000000271000000000000000000000000000000000'
  says: packet 0x6024… expires at 0x6527cfc3 (2023-10-12)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is 1794969479 (November 2026), after every expiry
  for:
  - what
- id: expired
  bytecode: '0xd378e29cf06804641203c493a1230c63201d8503'
  has: 429060e01c11610bf657
  says: claim requires the packet's expiry (top 32 bits) to be later than the block time
  for:
  - what
- id: claim-expired
  call: '0xd378e29cf06804641203c493a1230c63201d8503'
  data: '0x5eddd157d9069415c6fe5ff7272b8b3c8d72c8b8b082a6baecda6d1bea3ed4ca0181a60400000000000000000000000000000000000000000000000000000000001abae4000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414eb2175638e74dc08857986fe5e4c6203b84df66b58e294107af85a3270fbd2e55ae2cc400cb8ad8e6afa4486c7bc53424d4726c81da9a53379256c32fdf88d01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3aa2b6a66d12861b415489f2992b4c5790ed2d70'
  reverts_with: Expired
  says: the claim that once succeeded now reverts Expired
  for:
  - what
- id: open
  call: '0xd378e29cf06804641203c493a1230c63201d8503'
  data: '0x510be06b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Wrong ETH
  says: an unrelated address creating a packet passes every owner check and stops only at the payment check
  for:
  - what
- id: claim-tx
  tx: '0xfde116ebc06d363b082cac68a7b65340741502d41c14ab883102b4f3ee586d8b'
  to: '0xd378e29cf06804641203c493a1230c63201d8503'
  ok: true
  says: a claim of the first packet succeeded in block 17,683,580
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d378e29c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified ''FinToken RedPacket'': claims pay only against an ECDSA signature from the key
    stored in each packet, which a new packet copies from slot 5; the owner can replace slot 5 with setPublicKey,
    which helps only packets made afterwards, as the action says. All five packets expired, but anyone can create
    a new one: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Bytecode evidence, a candidate;
    the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover vs packet signer copied from slot 5, owner-only setPublicKey; five packet expiries all 2023 (last 2023-10-12) and a create with 1 wei succeeds, so anyone can make one"
  claims: "0abdc7a78f772a3053ec5f7a98d1822f17dfc53a9d555beff03aa2168de26292"
related: []
---

## What happens

Claims pay out only with an ECDSA signature from the signer key that each packet copies from the contract when it is made. All five packets expired by October 2023; anyone can make a new one. If that key moves to real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xd378e29cf06804641203c493a1230c63201d8503#code) recovers each claim signature with ecrecover and compares it with the packet's stored signer; it never asks that account.
- [setPublicKey](https://etherscan.io/address/0xd378e29cf06804641203c493a1230c63201d8503#code) lets the owner replace the signer key; packets made earlier keep the key they copied.
- The signer at the block is [0x1617…0add](https://etherscan.io/address/0x16178b55b663fa065f8054391c15cda30b700add), an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. claim (0x5eddd157) loads the packet, requires its expiry (top 32 bits of its first word) to be later than the block time, else reverts Expired, then recovers the signature over a 'FinToken RedPacket Signed Message' hash with ecrecover (staticcall to 0x01 with all gas) and compares it with the signer stored in the packet's fourth word; a mismatch reverts 'Verification failed'. Creating a packet (0x510be06b, payable, no owner check) copies the contract's key from slot 5 into the packet and the caller into the fifth word. setPublicKey (0x097eb759) writes slot 5 behind the Ownable check. Slot 5 holds 0x16178b55b663fa065f8054391c15cda30b700add, an account without code; every packet stores the same key. The owner 0xf51548cfb4dee5a7dfe0e7723577021beaa26087 has no code and has sent no transaction; a key that has never sent is presumed live. Five packets exist; the last expired on 2023-10-12. A claim of the first packet succeeded in block 17,683,580. Under EIP-8151 an account with real code recovers nothing, so a claim signed by it is refused; packets already made keep their stored key, so a rotation helps only packets made after it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas to the precompile.
- Ruled out: path closed for good: all five packets are expired, but a call from an unrelated address passes every owner check and reaches the payment check, so a new packet reopens claims under the current key.
- Ruled out: a signature another party relies on: no packet can be claimed at the block (all expired), so no claimant holds a usable signature that migration would void.
- Ruled out: an owner that cannot act: the owner has no code; it has sent no transaction, which leaves it presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
