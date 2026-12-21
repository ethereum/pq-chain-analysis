---
id: contract-fdbbac8e-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before moving accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an owner's account takes real code, and the wallet can replace that owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  code: bytecode
  code_url: https://etherscan.io/address/0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3#code
  copies: 12
  family: 09b82a53924dc679dd608caeb0a58734
  upgradeable: 'no'
value:
  usd: 2535
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner with removeSigner and addSigner before that owner's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: exec
  selector: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: executeTransaction(address,uint256,bytes,bytes[])
  says: executeTransaction(address,uint256,bytes,bytes[]) is in the code
  for:
  - what
- id: add
  selector: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: addSigner(address,uint256)
  says: addSigner(address,uint256) is in the code
  for:
  - action
  - justification
- id: remove
  selector: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: removeSigner(address,uint256)
  says: removeSigner(address,uint256) is in the code
  for:
  - action
  - justification
- id: no1271
  bytecode: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: required
  call: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: signaturesRequired()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - evidence-2
  - what
  - whose
- id: count
  call: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: owners(uint256)(address)
  args:
  - '5'
  is: '0x2dDC12E691F44f12A4BF5650317321fd996fB2F2'
  says: the owner list has a sixth entry
  for:
  - what
- id: owner1
  call: '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  fn: isOwner(address)(bool)
  args:
  - '0xc1470707Ed388697A15B9B9f1f5f4cC882E28a45'
  is: 'true'
  says: an EOA that signed past transactions is an owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3'
  is: '1404835090504000000'
  says: the wallet holds 1.40 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fdbbac8e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-6 multisig wallet: owners sign by ECDSA (all gas, no ERC-1271); addSigner/removeSigner
    run only when the wallet calls itself, so 2 owners signing a wallet transaction can replace an owner (the factory
    still accepts this wallet). Four owners are plain, two hold EIP-7702 delegations. Re-rated from LOW to INFORMATIONAL
    PQ-17. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every displayed claim (ECDSA-only recovery with no ERC-1271 path, 2-of-6 owners, 1.40 ETH, owner-replacement functions) is backed by checks the node re-ran; a stored owner set compared with recovered addresses is PQ-17, migration-notice, INFORMATIONAL, and liveness fits because other owners remain."
  claims: "5f4dee939b3521366743f42323bd7ec3dabe61f6f1380263f403fa888d3620ae"
related: []
---

## What happens

This multisig wallet runs a transaction only when two of its six owners sign it with ECDSA. An owner whose account takes real code no longer counts as a signer; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3#code) recovers each signature with ECDSA and asks no signer contract.
- [The wallet](https://etherscan.io/address/0xfdbbac8ea37efbab5e776e74e01a47a57d2d2ed3#code) needs 2 signatures and holds 1.40 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation. executeTransaction (selector 0xd1fbffa0) is callable by an owner; it hashes the call with the nonce, recovers each signature with OpenZeppelin ECDSA (staticcall to precompile 1 forwarding all gas), and counts the recovered addresses that are owners against signaturesRequired (2 at the block). addSigner (0x65af1bed), removeSigner (0x3bad5426) and updateSignaturesRequired require msg.sender == the wallet itself, so the owners change the set through a signed executeTransaction. Owners at the block: 6, two of them with EIP-7702 delegations (still recovered under EIP-8151).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 forwards GAS (all remaining gas).
- Ruled out: a closed path: signaturesRequired is 2 and the owners are EOAs or EIP-7702 accounts with nonces above 100; the nonce of the wallet is 23.
- Ruled out: 11 other addresses run the same code with their own owners; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
