---
id: contract-4dac8619-rotate-signer-before-migrating
format: 2
title: Bridge pool signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Releases need 2 of 3 signer keys; one that takes real code stops counting, and the owner can add
  another.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x4dac8619dfc77361a0752faaba24f5df7a82e8f2#code
  copies: 2
  family: 4bd26e0b9e973745e8bf59a3892cfaba
  upgradeable: 'no'
  admin: '0xd79ee932cae422adb5df10ac5590d8205de63395'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Add a replacement signer with updateSigner before any signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas; it is called once, on the signed
    release path
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  selector: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: signers
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: getSigners()(address[])
  is:
  - '0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2'
  - '0xf9dd704b12701f93f6411c52faaef1367ce7c395'
  - '0xd69249093b55c45c2dfb5ad52640d757e2b1d291'
  says: three signers are stored
  for:
  - justification
  - what
- id: threshold
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - justification
  - what
- id: paused
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - what
- id: s1code
  code: '0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s2code
  code: '0xf9dd704b12701f93f6411c52faaef1367ce7c395'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s3code
  code: '0xd69249093b55c45c2dfb5ad52640d757e2b1d291'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: release
  tx: '0x5749e83f8e374cec7cb1eeb29f0cc67aaebbeee045ecfec10819b98ce25831d9'
  to: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  ok: true
  says: a relayer's release with two signer signatures succeeded on 2026-11-14 and paid bridged DAI to the recipient
  for:
  - evidence-2
  - what
- id: relayed
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0x8e208caf0000000000000000000000001b012fa06a2487351b6c7a9e1ff0334e25613318000000000000000000000000000000000000000000000000000000000000017100000000000000000000000000000000000000000000022385a827e81550000000000000000000000000000012d9fe4c9494dc363c6290bfdbb2bd9ed6358c130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000051d23d63b70f5bfabdb76cea68696c900f29438980891ceeaf7301fb85da7f44000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000415c19589448ca3c922fe9374794db27fc65dd184def13f9da2bfd7cfe31ebb3db0167aba9406d00fb97919ef1c8b26ebe99b132b547903fa03855398796e78fbf1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041af6ec1bb4009fcdb31336e691660c7ff9415f3233cc2bc97083e0acaf9f26f0c2d9bbec7bce708465f37bf21555a9024764032f6945db74454b4ffd8feea88fe1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd81aad0c4e1e7a38257339f1abf62b7162bba8de'
  at: 26410862
  is: 0x
  says: the same release input runs from a listed relayer the block before it was mined
  for:
  - evidence-2
  - what
- id: relayonly
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0x8e208caf0000000000000000000000001b012fa06a2487351b6c7a9e1ff0334e25613318000000000000000000000000000000000000000000000000000000000000017100000000000000000000000000000000000000000000022385a827e81550000000000000000000000000000012d9fe4c9494dc363c6290bfdbb2bd9ed6358c130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000051d23d63b70f5bfabdb76cea68696c900f29438980891ceeaf7301fb85da7f44000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000415c19589448ca3c922fe9374794db27fc65dd184def13f9da2bfd7cfe31ebb3db0167aba9406d00fb97919ef1c8b26ebe99b132b547903fa03855398796e78fbf1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041af6ec1bb4009fcdb31336e691660c7ff9415f3233cc2bc97083e0acaf9f26f0c2d9bbec7bce708465f37bf21555a9024764032f6945db74454b4ffd8feea88fe1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  at: 26410862
  reverts_with: '0x17fb2066'
  says: the same release from an address that is not a relayer reverts
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: owner()(address)
  is: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  says: the owner is this address
  for:
  - action
  - evidence-3
  - what
- id: ownerlive
  nonce: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  min: 426
  says: the owner key has sent at least 426 transactions
  for:
  - action
- id: owneroa
  code: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: addsigner
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0xf460590b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can add a signer with updateSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addsignerno
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0xf460590b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as an unauthorized account
  for:
  - what
- id: added
  tx: '0xe6bb5d00045b4c4dc6ca841ad81a120dda247d81c2468d5642b5c8ea59ed3607'
  to: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  ok: true
  says: signer 0xf9dd…c395 was added by an updateSigner(address,true) call at deployment
  for:
  - evidence-3
- id: setthr
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0xbbde53740000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can change the threshold
  for:
  - evidence-3
- id: operator
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: getOperators()(address[])
  is:
  - '0x2d27241351649ba6e491bb1e220c898528ba868e'
  says: one operator is listed
  for:
  - what
- id: setop
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  data: '0x558a7297000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner sets operators
  for:
  - notes
- id: opout
  logs: '0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000004dac8619dfc77361a0752faaba24f5df7a82e8f2'
  - '0x0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e'
  from: 26438607
  to: 26438607
  count: 1
  says: the operator's rebalanceWithdraw call moved bridged DAI from the pool to the operator without any signature
  for:
  - what
  - whose
- id: opin
  logs: '0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e'
  - '0x0000000000000000000000004dac8619dfc77361a0752faaba24f5df7a82e8f2'
  from: 25887063
  to: 25887063
  count: 1
  says: the operator's rebalanceDeposit funded the pool with its own bridged DAI
  for:
  - whose
- id: lp
  call: '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  fn: getLiquidity(address,uint256)(uint256)
  args:
  - '0x2bc3ae0a4f2d91471c3484996d2d690348f91a59'
  - 1
  is: '95100878900000000000000'
  says: a liquidity provider that is neither the owner nor the operator is credited with liquidity in the pool
  for:
  - whose
- id: held
  call: '0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  is: '1838652591323311000000000'
  says: the pool holds 1,838,652.591323311 bridged DAI (18 decimals)
  for:
  - whose
- id: pdai
  call: '0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13'
  fn: name()(string)
  is: Dai Stablecoin from PulseChain
  says: the token is DAI bridged from PulseChain
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4dac8619dfc77361a0752faaba24f5df7a82e8f2'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4dac8619, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified DAI bridge pool from PulseChain: releases need ECDSA signatures from 2 of 3 stored signers,
    submitted only by listed relayers, with no ERC-1271 path. Candidate INFORMATIONAL PQ-17 (not PQ-15: no user
    holds a signature checked later), live: not paused, last release 2026-11-14. The owner can add signers and change
    the threshold. whose mixed: it holds 1,838,652.59 bridged DAI from a liquidity provider and the operator. The
    refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored 2-of-3 ECDSA signers with no ERC-1271 path, owner-only updateSigner, live release path (not paused, release 2026-11-14), and mixed funds all match the checks run at the block."
  claims: "ae79acdf041ec1c3130618fc237dbc9ffb18c2454b42ced755f0026b6fc3c6f6"
related: []
---

## What happens

This bridge pool pays out DAI bridged from PulseChain when a relayer submits ECDSA signatures from 2 of its 3 signers; it is not paused and paid out on 2026-11-14. A signer whose account takes real code stops counting. The owner can add signers; the operator can move tokens out unsigned.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x4dac8619dfc77361a0752faaba24f5df7a82e8f2#code) recovers each signature with the ecrecover precompile and has no ERC-1271 call for signers with code.
- A [release](https://etherscan.io/tx/0x5749e83f8e374cec7cb1eeb29f0cc67aaebbeee045ecfec10819b98ce25831d9) sent by a relayer with two signer signatures paid out bridged DAI.
- The [owner](https://etherscan.io/address/0xd79ee932cae422adb5df10ac5590d8205de63395) can add signers and set the threshold; [signers were added](https://etherscan.io/tx/0xe6bb5d00045b4c4dc6ca841ad81a120dda247d81c2468d5642b5c8ea59ed3607) this way.

## Reviewer notes

### Mechanism

Unverified code; judged from the disassembly. The relayer-only release (selector 0x8e208caf, args: recipient, source chain, amount, token, ..., swap id, bytes[] signatures) loops over the signatures: each must be 65 bytes and v 27 or 28 (else InvalidSignatureVValue), is recovered by STATICCALL to address 1 with all gas, reverts with InvalidSignature() (0x8baa579f) if the recovered address is zero, and counts it once if the signer mapping holds it; the count must reach signatureThreshold. Under EIP-8151 a signer with real code recovers nothing, so its signature reverts the call; the relayer can leave it out while two other signers sign. updateSigner(address,bool), setSignatureThreshold and setOperator are owner-only (OZ v5 OwnableUnauthorizedAccount 0x118cdaa7 for others). Operator-only rebalanceWithdraw(token,to,amount) moves pool tokens without signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code.
- Ruled out: a paused or closed path: paused() is false at the block, three signers are stored, threshold 2, a release succeeded on 2026-11-14.
- Ruled out: a signer already with code: all three signers have no code at the block.
- Ruled out: a rated issue: ecrecover gets all remaining gas, so no fixed-gas failure; the study's replay of this release under EIP-8151 alone succeeded, but it is not in the published replay record, so it is not cited.
- Ruled out: the other address with the same code (the family has 2) is not this card's; it gets its own row.

### Questions

- The code is unverified; a second check (a review of the disassembly) is needed to confirm. Who holds the three signer keys (the team or outside parties) is not shown on chain.
- Owner-only emergencyWithdraw(address,uint256) (selector 0x95ccea67) runs from the owner at the block; where it sends the tokens is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
