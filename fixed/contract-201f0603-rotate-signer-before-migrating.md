---
id: contract-201f0603-rotate-signer-before-migrating
format: 2
title: Presale NFT mint refuses its signing key if that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Matters only if the signer's account takes real code; the owner can replace the key, and the sale
  is closed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  code: bytecode
  code_url: https://etherscan.io/address/0x201f06030a86d463bf4b2ce64cb7bc006f483d4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9d72c1c585e78d5810589991b8524f276becb5e'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to address 1 (the ecrecover precompile) that forwards all gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 600b546001600160a01b03908116911614
  says: the address in storage slot 0x0b is compared for equality with another address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: authorizedSigner()(address)
  is: '0x7d3117779eA19B2134B3646bE9817B6D3A12C301'
  says: the stored signer key (the setter below writes the same slot 0x0b)
  for:
  - what
- id: live-recover
  call: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: mint(bytes)()
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x0000000000000000000000000000000000001234'
  at: 25390000
  reverts_with: '0xf645eedf'
  says: during the sale (block 25,390,000), a 65-byte junk signature reaches the ECDSA recovery and reverts with
    ECDSAInvalidSignature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the contract has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is absent too
  for:
  - notes
- id: setter
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 5b610e12611021565b600b80546001600160a01b0319166001600160a01b0383169081179091
  says: setAuthorizedSigner runs the owner check, then overwrites storage slot 0x0b with its argument
  for:
  - evidence-2
  - justification
  - what
- id: gate
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 5b6006546001600160a01b03610100909104163314610924
  says: the owner check compares the caller with the owner stored in slot 6 and reverts otherwise
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: owner()(address)
  is: '0xB9d72c1C585e78d5810589991B8524f276Becb5e'
  says: the owner
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0xb9d72c1c585e78d5810589991b8524f276becb5e'
  min: 2
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
- id: closed
  call: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: mint(bytes)()
  args:
  - 0x
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x1eb1561f'
  says: at the block, mint reverts with PresaleEnded
  for:
  - justification
  - what
- id: end
  call: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  fn: endTimestamp()(uint256)
  is: 1782839375
  says: the sale's end time is 2026-06-30 17:09:35 UTC
  for:
  - what
- id: endset
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 5b610cb4611021565b600e819055
  says: setEndTimestamp runs the owner check, then overwrites the end time in slot 0x0e
  for:
  - what
- id: withdraw
  bytecode: '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  has: 5b61095a611021565b6001
  says: withdraw(address) runs the owner check first and then sends out the contract's balance
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x201f06030a86d463bf4b2ce64cb7bc006f483d4d'
  is: 407090485349482
  says: the contract holds 0.000407 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-201f0603, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: card leaves it empty although the owner can replace the key with setAuthorizedSigner
    (owner-gated, live owner); it should tell the signer holder to rotate the key through the owner before the account
    takes code (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Presale NFT mint refuses its signing key if that account takes real code. This presale NFT contract
    mints for a buyer who brings an ECDSA signature from its stored signer key. The presale ended on 2026-06-30,
    so minting is closed; the owner can reopen it. If the signer''s account takes real code, its signatures stop
    counting until the owner replaces the key. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    disagree, objections kept as the reader''s notes, none a failing part: action: card leaves it empty although
    the owner can replace the key with setAuthorizedSigner (owner-gated, live owner); it should tell the signer
    holder to rotate the key through the owner before the account takes code. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
related: []
---

## What happens

This presale NFT contract mints for a buyer who brings an ECDSA signature from its stored signer key. The presale ended on 2026-06-30, so minting is closed; the owner can reopen it. If the signer's account takes real code, its signatures stop counting until the owner replaces the key.

## Evidence

- [Contract code](https://etherscan.io/address/0x201f06030a86d463bf4b2ce64cb7bc006f483d4d#code) (unverified): mint recovers the signature with ECDSA and compares it with the stored signer.
- [Owner](https://etherscan.io/address/0xb9d72c1c585e78d5810589991b8524f276becb5e) alone can call setAuthorizedSigner, which replaces the signer key.

## Reviewer notes

### Mechanism

mint(bytes) (selector 0x7ba0e2e7) first checks the pause flag, the start and end times, that the caller has not minted and the supply cap, then recovers the signer of its signature argument with the ecrecover precompile (OpenZeppelin ECDSA shape: s bound, v, zero result is an error) and compares it with storage slot 0x0b, the value authorizedSigner() returns. Nothing asks the signer through ERC-1271: the selectors 0x1626ba7e and 0x20c13b0b are absent. setAuthorizedSigner (0xd279b0ca) overwrites slot 0x0b and is gated by the owner check in slot 6. Under EIP-8151 a signer account with real code recovers to nothing, so every mint is refused until the owner sets another key. Read from bytecode (heimdall output and a hand disassembly), no verified source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the only staticcalls are the precompile, the price feed and a decimals read.
- Ruled out: a path closed for good: the sale ended on 2026-06-30 and mint reverts with PresaleEnded at the block, but setEndTimestamp is owner-only and the owner is a live externally owned account (nonce 2), so it can reopen.
- Ruled out: a signer already holding real code: the signer 0x7d31... has no code and has never sent a transaction (nonce 0), so it is presumed live.
- Ruled out: a failure under the change with nobody migrating: the recovery gets all gas (GAS before STATICCALL), no fixed amount.
- Ruled out: use: no call to this address in the 90 days before the block (dossier), no recoveries in its traces, and it holds 0.0004 ETH (about 0.73 USD); the reader decides whether that is enough to keep the card.

### Questions

- Who holds the signer key 0x7d3117779eA19B2134B3646bE9817B6D3A12C301? Nothing on chain says; the action is left empty until the owner or team says.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: owner-gated setAuthorizedSigner re-confirmed, owner live (nonce ≥ 2). Holds.
