---
id: v3automation-bf913d29-signed-shortcut-lost
format: 2
title: V3Automation orders stop for position owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A position owner loses only the signed order path; the position stays theirs and can be moved directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  name: V3Automation
  code: verified
  code_url: https://etherscan.io/address/0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell position owners to manage their positions on the NFT contract once their account takes real code; signed
  orders stop.
evidence_level: source
checks:
- id: code-here
  code: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  is: contract
  bytes: 21954
  says: the address runs its own 21,954 bytes of automation code
  for:
  - notes
- id: cancel-fn
  selector: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  fn: cancelOrder(bytes,bytes)
  says: the deployed code has the signed cancel entry point
  for:
  - notes
- id: exec-body
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/V3Automation.sol
  line: 83
  has: function execute(ExecuteParams calldata params) public payable onlyRole(OPERATOR_ROLE) whenNotPaused {
  says: execute is the entry point the operator submits
  for:
  - what
- id: owner
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/V3Automation.sol
  line: 85
  has: address positionOwner = params.nfpm.ownerOf(params.tokenId);
  says: the order is checked against the position owner
  for:
  - notes
- id: validate
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/V3Automation.sol
  lines:
  - 429
  - 437
  has: address userAddress = _recover(abiEncodedUserOrder, orderSignature);
  says: the order signature is recovered
  for:
  - notes
- id: recover
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/EIP712.sol
  lines:
  - 19
  - 21
  has: return ECDSA.recover(digest, signature);
  says: the recovery is ECDSA over the EIP-712 digest
  for:
  - evidence-1
  - evidence-2
  - what
- id: match
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/V3Automation.sol
  line: 435
  has: require(userAddress == actor);
  says: the recovered address must equal the position owner, so a code account's failed recovery reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel-body
  source: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  file: src/V3Automation.sol
  line: 439
  has: function cancelOrder(bytes calldata abiEncodedUserOrder, bytes calldata orderSignature) external {
  says: cancelOrder needs the same signature from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf913d29, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: V3Automation: execute (V3Automation.sol line 83) reads the position owner from the NFT (line 85)
    and validates the order signature (line 86) through _validateOrder, which recovers with _recover (EIP712.sol
    lines 19-21) and requires the recovered address to equal the actor (line 435); cancelOrder (line 439) passes
    msg.sender (line 440). PQ-19, INFORMATIONAL: an owner whose account takes real code loses signed orders and
    the signed cancel, while the position can still be moved on the NFT contract. The refuter agreed with no objection
    and confirmed the path is live (operator role held, a real execute succeeded).'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "841bd1eb4dc6e555fc76e9102ceff4e9e85f480c89d2f2156107a3aa7e784a14"
related: []
---

## What happens

V3Automation executes a position owner's order only with an ECDSA signature that recovers to that owner. The owner cancels an order the same way, by presenting their own signature. An owner whose account takes real code loses both; the position can still be moved on the NFT contract.

## Evidence

- [execute](https://etherscan.io/address/0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a#code) recovers the order signer with ECDSA and requires it to equal the position owner.
- [cancelOrder](https://etherscan.io/address/0xbf913d29365f2a72a995b9573edb0ce8a0f0bd8a#code) requires the same signature from the caller.

## Reviewer notes

### Mechanism

execute (V3Automation.sol line 83) reads the position owner from the NFT (line 85) and validates the order signature (line 86) through _validateOrder (lines 429-437), which recovers with _recover (EIP712.sol lines 19-21, ECDSA.recover) and requires the recovered address to equal the actor (line 435). cancelOrder (line 439) validates the same way for msg.sender and marks the signature cancelled (line 441). An owner with no signature can still move the position on the NFT contract itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover is a Solidity call, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is with the position owner read from the NFT, not a stored key.
- Ruled out: A signature another party holds and the contract checks later: the signature is presented in the same call, and a cancelled one is refused (line 436).
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the only recovery is _recover in EIP712.sol, used for the order signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
