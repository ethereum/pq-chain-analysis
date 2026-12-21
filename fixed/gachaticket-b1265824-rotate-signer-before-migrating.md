---
id: gachaticket-b1265824-rotate-signer-before-migrating
format: 2
title: Ticket mints stop if the signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  name: GachaTicket
  code: verified
  code_url: https://etherscan.io/address/0xb12658244f68c2715f4b0b41a00ed71cc2747161#code
  copies: 2
  family: 42ecd3e4026593e25b62826fd8eed2a7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignatureGenerator before moving the signing key's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  line: 58
  has: function mint(address minter, uint256 tokenId, uint256 amount, uint256 deadline, bytes memory signature)
    external override {
  says: mint is an external function any caller can send
  for:
  - what
- id: ecdsa
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  line: 65
  has: address signer = digest.recover(signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  line: 66
  has: 'require(signer == signature_generator, "GachaTicket: invalid signature");'
  says: the recovered signer must equal the stored signature_generator
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  line: 70
  has: _mint(minter, tokenId, amount, "");
  says: a valid request mints the tickets to the minter
  for:
  - what
- id: setter
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  lines:
  - 106
  - 108
  has: function setSignatureGenerator(address _signature_generator) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of the default admin role can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slotdecl
  source: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  file: contracts/GachaTicket.sol
  line: 21
  has: address private signature_generator;
  says: signature_generator is the contract's second own variable, slot 6 after the inherited slots 0-4 and _DOMAIN_SEPARATOR
  for:
  - notes
- id: signer
  storage: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  slot: '0x6'
  is: '0x00000000000000000000000032af1ff220c871e8a38f42079dc79f86845b45fc'
  says: the stored signing key at the block is 0x32af1ff220c871e8a38f42079dc79f86845b45fc
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x32af1ff220c871e8a38f42079dc79f86845b45fc'
  is: empty
  says: the signing key's account has no code at the block, so it can sign
  for:
  - what
- id: admin
  call: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x32af1ff220c871e8a38f42079dc79f86845b45fc'
  is: true
  says: the signing key's account holds the default admin role at the block, so it can call setSignatureGenerator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: setsel
  selector: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  fn: setSignatureGenerator(address)
  says: the deployed code has the setter
  for:
  - evidence-2
- id: mintsel
  selector: '0xb12658244f68c2715f4b0b41a00ed71cc2747161'
  fn: mint(address,uint256,uint256,uint256,bytes)
  says: the deployed code has the signed mint
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b1265824, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (confirmed): Ticket mints stop if the signing key''s
    account moves to real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA signer == signature_generator (GachaTicket.sol:65-66), no 1271; slot 6 key has no code and holds DEFAULT_ADMIN_ROLE for setSignatureGenerator (106-108)"
  claims: "c9eff5a87f22364999175004e681eb081dbc894759fccb286e7575594e030314"
related: []
---

## What happens

This ERC-1155 ticket contract mints tickets when a request carries an ECDSA signature from one stored key. That key is an account without code at the block, so minting is open. If it moves to real code, mints stop until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xb12658244f68c2715f4b0b41a00ed71cc2747161#code) recovers the signer of the request with ECDSA and requires it to equal the stored signature_generator.
- [setSignatureGenerator](https://etherscan.io/address/0xb12658244f68c2715f4b0b41a00ed71cc2747161#code) lets the default admin replace that key; the signing key's account holds that role at the block.

## Reviewer notes

### Mechanism

mint (GachaTicket.sol 58-71) is external and open to any caller. It checks block.timestamp <= deadline (59), builds the request with nonce ++nonces[minter] (79), hashes it EIP-712 style (84-104), recovers the signer with OpenZeppelin's ECDSA.recover (65) and requires it to equal signature_generator (66), then mints amount of tokenId to minter (70). signature_generator is set in the constructor (40) to the deployer's choice and replaced only by setSignatureGenerator (106-108), gated by DEFAULT_ADMIN_ROLE, granted to the deployer in the constructor (35). By the storage layout (ERC1155 slots 0-2, AccessControl 3, ERC1155Supply 4, _DOMAIN_SEPARATOR 5) signature_generator is slot 6. Guards on the path: the caller's deadline, the per-minter nonce (part of the signed digest), and the stored signer; no pause, phase, cap or supply limit exists in the source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the contract imports only ECDSA (line 8) and its runtime code lacks the selector 0x1626ba7e.
- Ruled out: a direct twin of the signed mint: no other function in GachaTicket.sol calls _mint; MINTER_ROLE is granted (line 37) but no function checks it.
- Ruled out: an implementation not in use here: the contract is not a proxy target; it is set up by its own constructor at this address and its signer slot is set.
- Ruled out: a pause, sale window or cap on the signed path: none in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
