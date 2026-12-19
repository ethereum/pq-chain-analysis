---
id: balladrminter-d9801daf-rotate-signer-before-migrating
format: 2
title: Balladr's ticket signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if the ticket signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  name: BalladrMinter
  code: verified
  code_url: https://etherscan.io/address/0xd9801daf8d930e8b39af28cf172b17d7afb5a645#code
  copies: 2
  family: e1de58bca76ee0ff349e8e0c09a2c362
  upgradeable: 'no'
  admin: '0xc738101939c4525c189dcb7ea3f02c67ab547826'
value:
  usd: 230
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the ticket signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ticket
  source: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  file: contracts/BalladrMinter.sol
  lines:
  - 162
  - 163
  has: require(_signer == signer, "BAD TICKET");
  says: mint requires the ticket signature to recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  file: contracts/BalladrMinter.sol
  lines:
  - 235
  - 236
  has: return ECDSA.recover(digest, ticket.signature);
  says: the ticket signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  file: contracts/BalladrMinter.sol
  lines:
  - 281
  - 284
  has: signer = _signer;
  says: setSigner lets the owner replace the ticket signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  slot: '0x2'
  is: '0x00000000000000000000000084f04eb92dbfcfcdb51af3497d4a918020255159'
  says: the ticket signer is set
  for:
  - what
- id: owner-eoa
  call: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  fn: owner()(address)
  args: []
  is: '0xc738101939c4525c189dcb7ea3f02c67ab547826'
  says: the owner who can call setSigner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xc738101939c4525c189dcb7ea3f02c67ab547826'
  is: 23
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorized
  call: '0x8cdfcf535bc267623e0d433385c3be573153c77c'
  fn: authorizedContracts(address)(bool)
  args:
  - '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  is: true
  says: the Balladr ERC-1155 still lets this minter mint
  for:
  - what
- id: payout
  source: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  file: contracts/BalladrMinter.sol
  line: 193
  has: ticket.minter.transfer((ticket.price - ticket.fees) * amount);
  says: the creator is paid at once; only the fees stay in the contract
  for:
  - whose
- id: withdraw
  source: '0xd9801daf8d930e8b39af28cf172b17d7afb5a645'
  file: contracts/BalladrMinter.sol
  lines:
  - 96
  - 99
  has: require(msg.sender == owner);
  says: only the owner withdraws what the contract holds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9801daf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Balladr minter needs a ticket from a stored backend key, recovered with ECDSA only, which
    the owner (a live key) replaces with setSigner: INFORMATIONAL under PQ-17 (was LOW); whose operator. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and cancelTicket require ECDSA.recover to equal the stored signer (BalladrMinter.sol:162-163, 235-236), with no ERC-1271 branch; owner (nonce 23) can call setSigner (281-284)"
  claims: "a2351d2eedd68ccdd48ff1bf873549b29729c8f44be1d21c76c17745ad26ed2c"
related: []
---

## What happens

Balladr's minter sells NFTs only with a ticket signed by a stored backend key, checked with ECDSA. If that key's account takes real code, every ticket fails and minting stops; an EIP-7702 delegation works. The owner, a live account, can replace the key; the NFT contract still lets this minter mint.

## Evidence

- [mint](https://etherscan.io/address/0xd9801daf8d930e8b39af28cf172b17d7afb5a645#code) recovers the ticket signature with ECDSA and requires it to match the stored signer.
- [setSigner](https://etherscan.io/address/0xd9801daf8d930e8b39af28cf172b17d7afb5a645#code) lets the owner install a new ticket signer.

## Reviewer notes

### Mechanism

mint (BalladrMinter.sol, lines 153-194) calls _verifyTicket (lines 230-237), which recovers an EIP-712 signature over the ticket with OpenZeppelin ECDSA.recover, and requires the result to equal the stored signer (line 163), then the creator's own signature over requestId (lines 166-167). cancelTicket (lines 83-91) checks the same stored signer. setSigner (lines 281-284) replaces signer when the owner calls it. Storage slot 2 holds the signer 0x84f04eb92dbfcfcdb51af3497d4a918020255159, an account with no code and nonce 0 (a backend key that has never sent a transaction, presumed live). The owner (slot 0) 0xc738101939c4525c189dcb7ea3f02c67ab547826 has no code and nonce 23. The Balladr ERC-1155 at slot 1 (0x8cdfcf535bc267623e0d433385c3be573153c77c) still lists this minter in authorizedContracts. Recoveries in real transactions were seen up to block 14,359,837 (2022); no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the ticket signer: _verifyTicket only calls ECDSA.recover (lines 230-237).
- Ruled out: a closed path: the signer is set, the owner is a live EOA, and the minter is still authorized on the Balladr ERC-1155, so minting can resume.
- Ruled out: a direct mint without the backend ticket: mint is the only call to mintWrapper here and it always checks the ticket (lines 160-190).
- Ruled out: a separate notice for creators: mint also requires the creator's own ECDSA signature over requestId (lines 166-167), so a creator whose account takes real code can no longer sell through tickets; that is another issue for the reader.
- Ruled out: a separate notice for the owner: withdraw sends ETH to the owner with a 2,300-gas transfer (line 99); that is another issue for the reader.
- Ruled out: a copy: the family has one other address; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
