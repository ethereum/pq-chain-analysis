---
id: contract-e30b5dfa-rotate-signer-before-migrating
format: 2
title: Public NFT mints stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner, a live account, can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  code: bytecode
  code_url: https://etherscan.io/address/0xe30b5dfa8678e52e28200919ca027b62c02efd05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x582130092df45b713d2a1dd52866705c6dca2045'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer key with setSignerAddress, as the owner, before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 60006001878787876040516000815260200160405260405161345294939291906148c5565b6020604051602081039080840390855afa15
  says: the recovery calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff16601660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161461149c57
  says: the mint requires the recovered address to equal the address in slot 0x16, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a000000000000
  says: the mint hashes an Ethereum Signed Message
  for:
  - what
- id: price
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b60105434101561127157
  says: the mint requires msg.value at least slot 0x10
  for:
  - what
  - whose
- id: pricev
  storage: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  slot: '0x10'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: the price in slot 0x10 is 0.1 ETH
  for:
  - what
- id: signer
  storage: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  slot: '0x16'
  is: '0x000000000000000000000000377f22642849d23b0d3284e6c08433a4aa0371e8'
  says: the stored signer is 0x377f2264...
  for:
  - what
- id: scode
  code: '0x377f22642849d23b0d3284e6c08433a4aa0371e8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: no1271
  selector: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
- id: set
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b610863611aab565b80601660006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSignerAddress runs the owner check at 0x1aab, then writes the new signer to slot 0x16
  for:
  - action
  - evidence-1
  - justification
- id: selset
  selector: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  fn: setSignerAddress(address)
  says: the contract has setSignerAddress(address)
  for:
  - action
  - evidence-1
- id: onlyowner
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b611ab3611d0a565b73ffffffffffffffffffffffffffffffffffffffff16611ad16114c4565b73ffffffffffffffffffffffffffffffffffffffff1614611b2757
  says: the owner check at 0x1aab requires the caller to equal the owner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  fn: owner()(address)
  is: '0x582130092df45b713d2a1dd52866705c6dca2045'
  says: the owner is 0x58213009...
  for:
  - action
  - justification
- id: ocode
  code: '0x582130092df45b713d2a1dd52866705c6dca2045'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ononce
  nonce: '0x582130092df45b713d2a1dd52866705c6dca2045'
  is: 34
  says: the owner has sent 34 transactions, so it is live
  for:
  - action
  - justification
- id: paused
  call: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: cap
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b60115460145411156112b857
  says: the mint requires slot 0x14 at most slot 0x11
  for:
  - what
- id: counter
  storage: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  slot: '0x14'
  is: '0x00000000000000000000000000000000000000000000000000000000000002c3'
  says: the next public token id is 707
  for:
  - what
- id: capv
  storage: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  slot: '0x11'
  is: '0x00000000000000000000000000000000000000000000000000000000000015b3'
  says: the cap is 5,555
  for:
  - what
- id: withdraw
  bytecode: '0xe30b5dfa8678e52e28200919ca027b62c02efd05'
  has: 5b6000479050601560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166108fc829081150290604051600060405180830381858888f1
  says: withdraw sends the whole balance to the fund manager in slot 0x15
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e30b5dfa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract read from bytecode: the public mint (0x7faa90fe, 0.1 ETH, open at the
    block: not paused, next id 707 of 5,555) requires a message whose ECDSA recovery equals the stored signer (slot
    0x16), an account without code; no ERC-1271 path; the owner''s own mint covers only reserved ids. setSignerAddress,
    owner-only, replaces it; the owner is a live account without code. A signer that takes real code stops public
    mints until replaced: PQ-17, INFORMATIONAL (was LOW), liveness. Candidate on bytecode evidence. Refuter agreed,
    no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp ties the paid mint to the signer in slot 0x16; set/onlyowner with a live owner allow rotation; paused false and 707 of 5,555 show minting is open"
  claims: "0e0941f9ebb2e6a022066d0bf5cfb2afd3404e61e4a22bd3f3976d354ce7ff1e"
related: []
---

## What happens

This NFT contract mints a public token for 0.1 ETH only with a message signed by one stored signer key. If that key's account takes real code, every public mint reverts; an EIP-7702 delegation keeps working. Minting is open at the block.

## Evidence

- [The mint code](https://etherscan.io/address/0xe30b5dfa8678e52e28200919ca027b62c02efd05#code) compares the recovered address with the stored signer; the owner replaces it with setSignerAddress.

## Reviewer notes

### Mechanism

Unverified ERC-721 code, read from its disassembly. The payable mint (selector 0x7faa90fe, args address, uint256, bytes, bytes) requires msg.value >= slot 0x10 (0.1 ETH), slot 0x14 <= slot 0x11 (707 and 5,555 at the block) and the token id above slot 0x12 (500). It hashes an Ethereum Signed Message, recovers it with the OpenZeppelin ECDSA library (precompile 1 by STATICCALL with all remaining gas) and requires the result to equal the address in slot 0x16, else 'Unauthorized mint'. The mint then requires the token id to equal slot 0x14, increments it and mints; minting checks the pause flag (slot 0x0d byte 0, false). setSignerAddress (0x046dc166) writes slot 0x16 behind onlyOwner, which compares the caller with the owner in slot 0x0d (0x5821..., an account without code that has sent 34 transactions). The stored signer 0x377f... has no code. Slots 0x10, 0x11 and 0x12 are only read at runtime. withdraw sends the whole balance to the fund manager (slot 0x15) behind onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector, its only STATICCALL is the recovery, and the recovered address is compared directly with slot 0x16.
- Ruled out: a direct path for public mints: the owner's mint (0x9a86e2e0) requires the token id at or below slot 0x12 (500), a value no function writes, so token ids above 500 need the signature.
- Ruled out: a closed path: not paused, the counter (707) is below the cap (5,555), and the owner can pause or unpause.
- Ruled out: a fault under EIP-8151 alone: the recovery gets all remaining gas, not a fixed amount; the dossier lists no replays for this code.
- Ruled out: the one transaction in the last 90 days is a holder's batch that revoked operator approvals on several NFT contracts, not a mint; the last signed mint on record in the dossier is from block 16,790,325 and was not re-read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
