---
id: contract-075af085-signer-quorum
format: 2
title: "ETH vault pays anyone its validators' forgeable ECDSA signatures name"
status: candidate
severity: CRITICAL
justification: "Forged validator keys empty the vault; nobody can change its code, its validators or their weights."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x9cb45eefd8975965993b57a456ee5d2c7c30fa51f3dfa0ac655038ca3e57fa71.sol"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
value:
  usd: 334859
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators sign the funds over to a new vault that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "tvw"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "totalVoteWeight()(uint256)"
  is: "445000000"
  says: "total vote weight is 445,000,000"
  for:
  - what
  - evidence-1
- id: "half"
  bytecode: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  has: "6002600354811515610fc357fe5b04811115"
  says: "the summed weight of recovered signers must exceed totalVoteWeight (slot 3) divided by 2"
  for:
  - what
  - evidence-1
  - justification
- id: "wtx"
  tx: "0x6976f6f3a800fc73fc7dc7be614f0569f28de2ed2f39fdce69d0b1261612c2a6"
  to: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  ok: true
  says: "a real withdrawal by validator signatures succeeded"
  for:
  - evidence-2
- id: "owner"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "owner()(address)"
  is: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  says: "the owner is an EOA-held address"
  for:
  - notes
  - admin
- call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x075af08596c26a81384e1f06757f96c96bb1e896"]
  is: "212383119391114815295"
  says: "the vault holds about 212.38 ETH"
  id: "bal"
  for:
  - what
  - evidence-3
- id: "caller-is-payee"
  bytecode: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  has: "3373ffffffffffffffffffffffffffffffffffffffff16141515610c38"
  says: "the withdrawal compares the caller with the named recipient and reverts unless they are equal"
  for:
  - what
  - notes
  - justification
- id: "w0"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x8931622ac74bc681a71f487d2876f39b6656a1b9"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w1"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x094b8ca5a999732d1eb5be05fa879ed768b5a1fd"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w2"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x162bf73f67589c2f2963bb872d1b3624fe972a50"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w3"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5a432590efa0e69bbe5e005f0275439be8bdf77d"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w4"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x113e5ddf16acab15b1a677136a25da4faab30ca0"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w5"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x34875a4539ff75f52f6189c9753bf663c79dcad2"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w6"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x3d5da9b05bc7b5ae0b71d9709f29e91e1b408b8f"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w7"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x11683984df6c4eb544c99222109fe6b350ff191a"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w8"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5293d47154a7c7b08fdb950a2fa2a624a6b6b230"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w9"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x948761924cca06338b71efde1108a15808da3dea"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w10"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0xa933a35c87d988a9fc1fb49016bd876bf5dfc467"]
  is: "45000000"
  says: "validator weight"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-075af085-fixed-signer
---

## What happens

This vault holds 212 ETH. It pays the caller when validators with more than half of a fixed vote weight sign the withdrawal with ECDSA. A quantum attacker who derives six of their keys can sign withdrawals to itself until the vault is empty. No function changes the validators.

## Evidence

- [The code](https://etherscan.io/address/0x075af08596c26a81384e1f06757f96c96bb1e896#code) adds up the vote weight of the recovered signers and compares it with half of the total.
- [A withdrawal](https://etherscan.io/tx/0x6976f6f3a800fc73fc7dc7be614f0569f28de2ed2f39fdce69d0b1261612c2a6) went through on validator signatures.
- The vault holds [212 ETH](https://etherscan.io/address/0x075af08596c26a81384e1f06757f96c96bb1e896) at the block.

## Reviewer notes

### Mechanism

Unverified code. withdrawBySigns (0x3dc17a52) takes arrays of signers, r, s and v, recovers each with ecrecover, adds voteWeight of the recovered addresses and requires more than totalVoteWeight / 2 (445,000,000 in all: ten validators at 40,000,000, one at 45,000,000; six are enough). The caller must be the recipient. No function writes the weights; the owner can only transfer ownership. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check or the validators, users leave only on the validators' signatures, and the last withdrawal ran in August 2023 (block 17,949,669 at the latest), so nothing shows they still sign.

### Checks

- eth_getCode at block 26,700,000: 7,221 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xecba1d33b889f66ad426535f970d1e033ba5c79c
- Sourcify and Etherscan for 0x075af08596c26a81384e1f06757f96c96bb1e896: not verified
- value at block 26,700,000: 212.38 ETH + 3 priced tokens = $334,859
- Ruled out: an owner path to the funds: the dispatcher has only ownership, deposits and withdrawBySigns.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
