---
id: vote-023d7404-fixed-signer
format: 2
title: Signed calls compare against a stored address assigned in initialize
status: candidate
severity: INFORMATIONAL
justification: A recovered address is compared with one stored address; the runtime code lacks the ERC-1271 selector.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  name: Vote
  code: verified
  code_url: https://etherscan.io/address/0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925#code
  copies: 2
  family: 4310e96f1202bfb8bc31e7a6f9ea7a18
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: rec1
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 401
  has: address recoverAddress = messageHash.toEthSignedMessageHash().recover(
  says: first signed check recovers an address from the signature
  for:
  - what
- id: rec2
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 421
  has: address recoverAddress = messageHash.toEthSignedMessageHash().recover(
  says: second signed check recovers an address from the signature
  for:
  - what
- id: rec3
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 441
  has: address recoverAddress = messageHash.toEthSignedMessageHash().recover(
  says: third signed check recovers an address from the signature
  for:
  - what
- id: rec4
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 461
  has: address recoverAddress = messageHash.toEthSignedMessageHash().recover(
  says: fourth signed check recovers an address from the signature
  for:
  - what
- id: cmp1
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 405
  has: bool res = recoverAddress == superAdminAddress;
  says: first check compares the recovered address with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 425
  has: bool res = recoverAddress == superAdminAddress;
  says: second check compares the recovered address with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: cmp3
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 445
  has: bool res = recoverAddress == superAdminAddress;
  says: third check compares the recovered address with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: cmp4
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 465
  has: bool res = recoverAddress == superAdminAddress;
  says: fourth check compares the recovered address with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 27
  has: address private superAdminAddress;
  says: the stored address is a private variable
  for:
  - notes
- id: initfn
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 37
  has: function initialize() public initializer {
  says: initialize is the function that assigns it
  for:
  - what
- id: assign
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 39
  has: superAdminAddress = 0x0Be3957E303A37372927D0030AC5C2F6B3525836;
  says: initialize assigns the stored address
  for:
  - what
- id: name
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 15
  has: contract Vote is IVote, AccessControl, Initializable {
  says: contract name
  for:
  - name
- id: incr
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 407
  has: sigNonce++;
  says: a matching signature increments the signature counter
  for:
  - notes
- id: noncedecl
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 26
  has: uint256 public sigNonce;
  says: the signature counter is public
  for:
  - what
- id: slot
  storage: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  slot: '0x2'
  is: '0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836'
  says: slot 2 holds the stored address
  for:
  - what
- id: signer-code
  code: '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  is: empty
  says: the stored address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  min: 1
  says: the stored address has sent transactions
  for:
  - what
- id: sig-nonce
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: sigNonce()(uint256)
  args: []
  is: '0'
  says: the signature counter reads 0
  for:
  - what
- id: init-reverts
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: initialize()
  args: []
  reverts_with: '0xf92ee8a9'
  says: initialize reverts with the initializer's error
  for:
  - notes
- id: no1271
  selector: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code lacks the ERC-1271 selector
  for:
  - justification
- id: bridge-read
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: Bridge()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: Bridge reads 0x0000000000000000000000000000000000000000
  for:
  - what
- id: total-relayer
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: totalRelayer()(uint256)
  args: []
  is: '0'
  says: totalRelayer reads 0
  for:
  - what
- id: threshold
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: relayerThreshold()(uint256)
  args: []
  is: '0'
  says: relayerThreshold reads 0
  for:
  - what
- id: total-proposal
  call: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: totalProposal()(uint256)
  args: []
  is: '0'
  says: totalProposal reads 0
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
- who: r-0x023d7404, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A recovered address is compared with one stored address; the runtime code
    lacks the ERC-1271 selector. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: four source checks (rec1-4, cmp1-4) show recovered address == superAdminAddress; assign/initfn show initialize sets it; slot 2, signer-code (empty), signer-nonce (29) and the five zero reads match the What happens text; no1271 backs the justification. Live/dormant is left as a stated open question (admin role holder unread), acceptable for a candidate."
  claims: "46b803fe1c5650cf58bad3f0ee1c266ae2da21b44bd6a961e87067f0e262b5c9"
related: []
---

## What happens

Four checks compare a recovered address with a stored address. Initialize assigns it; it has no code and has sent transactions. Bridge reads the zero address; totalRelayer, relayerThreshold, totalProposal and sigNonce read 0.

## Evidence

- [Vote source](https://etherscan.io/address/0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925#code) compares each recovered address with the stored address.

## Reviewer notes

### Mechanism

rec1-rec4 recover an address; cmp1-cmp4 compare it with the stored address (decl); assign sets it in initfn; slot reads it; signer-code and signer-nonce read that account; no1271 shows the selector absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A differential for ERC-1271 was not run; the check on that point is no1271.

### Questions

- Which account holds the admin role the signed calls require is not read here: it shows only in role-grant logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
