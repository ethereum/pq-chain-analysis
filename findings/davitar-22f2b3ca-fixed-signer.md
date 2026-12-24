---
id: davitar-22f2b3ca-fixed-signer
format: 2
title: Davitar NFT mints stop if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  name: Davitar
  code: bytecode
  code_url: https://etherscan.io/address/0x22f2b3ca08f0654916044fb58c55d8ae08580d00#code
  copies: 2
  family: 353420f6f702770d6a99682f33248ce1
  upgradeable: 'no'
  admin: '0x94e9a5a128f7b4af0beefe32f411f61d244759ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: name
  call: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  fn: name()(string)
  is: Davitar
  says: the contract's name on chain is Davitar
  for:
  - name
- id: mintsel
  selector: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  fn: mintNewToken(uint32,uint64,bytes)
  says: the contract has the signed mint function mintNewToken (selector 0xaa55aaff)
  for:
  - what
- id: no1271
  selector: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with code is not asked
  for:
  - notes
- id: price
  storage: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  slot: '0xa'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: the mint price in slot 10 is 0.1 ETH
  for:
  - what
- id: signer
  storage: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  slot: '0x9'
  is: '0x0000000000000000000000009025ec9f6e9d744d6a9f2e57a241c73be4521808'
  says: the stored signer key is 0x9025ec9f6e9d744d6a9f2e57a241c73be4521808
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x9025ec9f6e9d744d6a9f2e57a241c73be4521808'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x9025ec9f6e9d744d6a9f2e57a241c73be4521808'
  is: 0
  says: the signer has never sent a transaction, so it is presumed live
  for:
  - notes
- id: owner
  call: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  fn: owner()(address)
  is: '0x94e9a5a128f7b4af0beefe32f411f61d244759ce'
  says: the owner, who can withdraw the ETH balance
  for:
  - notes
- id: read9
  bytecode: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  has: 600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the code loads the address in slot 9 and compares it for equality with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: nostore
  bytecode: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  has: 600960006101000a8154
  absent: true
  says: the code has no store of an address into slot 9
  for:
  - evidence-1
  - justification
  - what
- id: store7
  bytecode: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  has: 600760006101000a8154
  says: the same store pattern exists for the owner in slot 7, so its absence for slot 9 is meaningful
  for:
  - evidence-1
  - justification
  - what
- id: refused
  call: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xaa55aaff0000000000000000000000000000000000000000000000000000000000001e61000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417c65a45ab35c952f66c8cde9e11bd4ea4f689c745d3fc89ef9801fb9ce96df74542a3b9ba58d1d85e9bba69a7001f5851daee3eed96dc86eb238b9b42efe96d91b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x22f2b3ca08f0654916044fb58c55d8ae08580d00':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ERROR: Unauthorized minting requested'
  says: with the price set to zero, a mint signed by a test key (private key 1) is refused while slot 9 holds the
    real signer
  for:
  - evidence-2
  - justification
  - what
- id: who-sends
  call: '0x22f2b3ca08f0654916044fb58c55d8ae08580d00'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xaa55aaff0000000000000000000000000000000000000000000000000000000000001e61000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417c65a45ab35c952f66c8cde9e11bd4ea4f689c745d3fc89ef9801fb9ce96df74542a3b9ba58d1d85e9bba69a7001f5851daee3eed96dc86eb238b9b42efe96d91b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x22f2b3ca08f0654916044fb58c55d8ae08580d00':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: an unrelated account sends the same mint, and it goes through when slot 9 holds the test key's address, so slot 9 is the key the mint trusts and anyone can bring its signature
  for:
  - evidence-2
  - justification
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22f2b3ca, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a migration notice must say what to do first; it should read e.g. ''Keep the
    mint signer a plain or EIP-7702 account; the key cannot be replaced, so deploy a new contract before it migrates.'''
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Davitar (unverified): the NFT mint accepts only a signature from the key in slot 9, which no code
    path writes; a storage-override call shows slot 9 is the key the mint trusts. Moved to fixed-signer, PQ-17,
    INFORMATIONAL; candidate (bytecode). Refuter objected to the empty action; the reader keeps it empty, since
    AUTHOR.md asks for an empty action when nobody can tell who holds the key (an open question here) and AGENTS.md
    allows it.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: read9 and nostore show the mint compares with slot 9 and no code writes it; the storage-override calls show slot 9 is the key the mint trusts"
  claims: "1ea5088ef41a294ebbb317a29b7418d27f79b4c3d5de822ca8e1e2fecf34c2ff"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "85c383908597f5cee300b191d33c838a4a026ff3cdc426aa71d4ee1c9f62f1f8"
related: []
---

## What happens

Davitar is an NFT contract that mints a token to a caller who pays 0.1 ETH and shows a signature from one stored signer key. No function replaces that key. If its account takes real code, new mints are refused until a new contract is deployed. Minters can't make the key vouch.

## Evidence

- The [contract code](https://etherscan.io/address/0x22f2b3ca08f0654916044fb58c55d8ae08580d00#code) compares the recovered address with the signer in storage slot 9, and has no code that writes that slot.
- In a simulated call on the [contract](https://etherscan.io/address/0x22f2b3ca08f0654916044fb58c55d8ae08580d00#code), a mint signed by a test key goes through when slot 9 holds that key and is refused when it holds the real signer.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its bytecode. mintNewToken(uint32 tokenId, uint64 timestamp, bytes signature) (selector 0xaa55aaff) requires msg.value of at least the price in slot 10 (0.1 ETH) and refunds the excess, requires the timestamp to be less than 900 seconds old, hashes the caller, the timestamp and the token id, applies the Ethereum signed message prefix, recovers the signer with ECDSA (OpenZeppelin's checks: length, s, v), and requires the recovered address to equal the address in slot 9, else it reverts with 'ERROR: Unauthorized minting requested'. The push of 0x09 appears once in the whole code, at that read; the store pattern the compiler uses for the owner in slot 7 has no counterpart for slot 9, so only the constructor set the signer. The other functions are ERC-721, Ownable (renounceOwnership, transferOwnership) and withdrawFunds, which the owner uses to send the whole ETH balance to an address. The signer 0x9025ec9f6e9d744d6a9f2e57a241c73be4521808 has no code and has never sent a transaction (presumed live). The owner 0x94e9a5a128f7b4af0beefe32f411f61d244759ce is an account without code. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a replaceable key, as the row claimed: the only address the owner functions write is the owner in slot 7; nothing writes slot 9 (one push of 0x09 in the code, at the read).
- Ruled out: an ERC-1271 path for a signer with code: the mint path recovers with ECDSA and compares; no isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA through a staticcall forwarding all gas; nothing fails under the change with nobody migrating.
- Ruled out: funds locked: the owner can send the ETH balance out with withdrawFunds, and the address held 0 ETH at the block.
- Ruled out: the other address with the same code is a separate deployment and is not described here.

### Questions

- Who holds the signer key 0x9025ec9f6e9d744d6a9f2e57a241c73be4521808 (the team's mint service or someone else), so that the action can be addressed to them?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
