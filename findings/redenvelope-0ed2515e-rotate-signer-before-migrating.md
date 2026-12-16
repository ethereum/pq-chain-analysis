---
id: redenvelope-0ed2515e-rotate-signer-before-migrating
format: 2
title: Red envelope claims stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  name: RedEnvelope
  code: verified
  code_url: https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: open
  source: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  file: contracts/RedEnvelope.sol
  line: 46
  has: require(recover(signature, unhashedPassword), "signature does not seem to be provided by signer");
  says: openEnvelope requires the signature check to pass before paying out
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  file: contracts/IEnvelope.sol
  lines:
  - 206
  - 207
  has: return (addr == signer_);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  file: contracts/IEnvelope.sol
  lines:
  - 197
  - 199
  has: function setSigner(address signer) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  fn: owner()(address)
  is: '0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: signer
  storage: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  slot: '0x2'
  is: '0x000000000000000000000000fd4ec0090fc665f013e4c5bc6b05822034397c39'
  says: signer_ (slot 2, after Ownable and ReentrancyGuard) is set
  for:
  - what
- id: deposit
  source: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  file: contracts/RedEnvelope.sol
  lines:
  - 37
  - 42
  has: envelope.balance = msg.value;
  says: an envelope holds the ETH its creator deposited
  for:
  - whose
- id: return
  source: '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  file: contracts/RedEnvelope.sol
  lines:
  - 11
  - 19
  has: require(block.timestamp - env.timestamp > 86400, "Need to wait for 1 day for the return!");
  says: the creator takes back an envelope's ETH after a day without a signature
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ed2515e02e049390ea412fc0d3827a2dc0f954c'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0ed2515e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedEnvelope pays out on openEnvelope only when the signature recovers to one stored signer (no
    ERC-1271 path); the owner (no code, 10 transactions) replaces it with setSigner. Creators take their ETH back
    after a day without a signature, so impact is liveness. Re-rated LOW to INFORMATIONAL, PQ-17. Refuter agreed;
    no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openEnvelope (RedEnvelope.sol:46) requires recover()==signer_ (IEnvelope.sol:206-207); onlyOwner setSigner (197-199) and live owner EOA (nonce 10) can rotate it"
  claims: "255df464abe132a2c67714b21a7e84729c7b13d4fa73843410ee2585d4312d8d"
related: []
---

## What happens

Claimants open its ETH envelopes with a password and an ECDSA signature from one stored signer key. If that key's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation still works. Creators reclaim their ETH after a day unsigned. It holds no ETH now.

## Evidence

- [openEnvelope](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) requires that the signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) lets the owner, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

openEnvelope (RedEnvelope.sol line 46) calls recover(signature, unhashedPassword) (IEnvelope.sol lines 201-208), which hashes (msg.sender, password) as an eth_signed message, recovers it with OpenZeppelin ECDSA 4.4.1 (plain ecrecover, all gas forwarded) and compares the result with signer_ (storage slot 2, set to 0xfd4e...7c39, an account with no code and nonce 0). setSigner (lines 197-199, onlyOwner) replaces signer_; the owner 0xa66b...1ed8 has no code and nonce 10. returnEnvelope (RedEnvelope.sol lines 11-20) returns an envelope's balance to its creator after 86,400 seconds with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recover compares the ecrecover result with signer_ only (IEnvelope.sol lines 201-217).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 173).
- Ruled out: an unset signer: slot 2 holds 0xfd4ec0090fc665f013e4c5bc6b05822034397c39.
- Ruled out: a dead owner: owner() is 0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8, an account with no code and 10 transactions sent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
