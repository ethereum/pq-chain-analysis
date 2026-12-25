---
id: bridgemintertl-d8878a2e-signer-key
format: 2
title: "Bridge minter trusts two fixed keys with forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint the token; the owner can hand the token to a new minter after 48 hours."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  name: "BridgeMinterTL"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x90cf5721a285e71425752b86df434aafe7b259a5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a minter that checks post-quantum signatures and move the token's ownership to it."
evidence_level: source
checks:
- id: "recover"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  line: 134
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "the stored signer is compared with the recovered address"
  for: [evidence-1, what, justification, action, notes]
- id: "ecdsa"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  line: 175
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovery is ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "ctor"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  lines: [38, 39]
  has: "approver = _approver;"
  says: "the constructor assigns the approver, and the notary on the next line"
  for: [what, notes]
- id: "approver-slot"
  storage: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  slot: "0x2"
  is: "0x00000000000000000000000004c55def257624e45ace4520b00cc543ba655dbe"
  says: "slot of approver holds an address"
  for: [what, notes]
- id: "notary-slot"
  storage: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  slot: "0x1"
  is: "0x00000000000000000000000038e21a32ee83e0d56895a08b12e597e3c656eb10"
  says: "slot of notary holds an address"
  for: [what, notes]
- id: "handoff"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  lines: [76, 79]
  has: "function initiateTransferTokenOwnership(address _newOwner) public onlyOwner"
  says: "the owner can start moving token ownership"
  for: [what, justification, notes]
- id: "complete"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  lines: [82, 85]
  has: "tokenAddress.transferOwnership(erc20PendingOwner);"
  says: "the owner completes it after 48 hours"
  for: [justification, notes]
- id: "token-owner"
  call: "0xb2089a7069861c8d90c8da3aacab8e9188c0c531"
  fn: "owner()(address)"
  is: "0xd8878a2eC434D1661940d4B2591b03cbEF486ca8"
  says: "this bridge owns the token at 0xb208"
  for: [what, justification, notes]
- id: "open-submit"
  source: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  file: "BridgeMinterTL.sol"
  lines: [96, 97]
  has: "external checkNonce(nonce) {"
  says: "bridge has no sender restriction"
  for: [what, notes]
- id: "recent"
  tx: "0x778b406a0b15d2d0c9cdb05d0cd545639acf5531a4273bc33976c912b3b68797"
  ok: true
  says: "a signed mint through this contract succeeded in block 26,445,886"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge minter trusts two fixed keys with forgeable signatures."
  claims: "c26a9bffc8e23b5c9869f684a616fa1a3ad170106fedb3291142be56797d3433"
related:
- bridgemintertl-d8878a2e-fixed-signer
---

## What happens

This contract mints its token for bridged transfers when two keys fixed at deployment, an approver and a notary, both sign with ECDSA. Any account can submit the call. A quantum attacker who derives both keys can mint without limit and dilute every holder.

## Evidence

- [checkEncoding](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

bridge() rebuilds a hash from the nonce, the receiver and the amount and calls checkEncoding for the approver and for the notary; each recovers with ecrecover and compares with the stored key. Then it mints. Both keys are written only in the constructor. This contract owns the token; its own owner can start a transfer of that ownership and complete it after 48 hours, and the token's new owner names a new issuer. No proxy. The signed path is live: both keys are set and bridge is open to any account; the owner can transfer the token's ownership after 48 hours. Rated MEDIUM (exposure rubric, step 3): a new minter, by the owner.

### Checks

- eth_getCode at block 26,700,000: 7,464 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x90cf5721a285e71425752b86df434aafe7b259a5
- Sourcify for 0xd8878a2ec434d1661940d4b2591b03cbef486ca8: verified, name BridgeMinterTL
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: both keys are checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
