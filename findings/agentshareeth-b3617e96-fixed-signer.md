---
id: agentshareeth-b3617e96-fixed-signer
format: 2
title: AGI share mint stops if its fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  name: AgentShareEth
  code: verified
  code_url: https://etherscan.io/address/0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep the gate signer free of real code until the shares sell out or the pool launches; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  lines:
  - 76
  - 77
  has: got == gateSigner
  says: mint requires the ECDSA-recovered voucher signer to be gateSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  line: 31
  has: address public immutable gateSigner;
  says: the gate signer is immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  line: 51
  has: gateSigner = gateSigner_;
  says: the gate signer is set in the constructor
  for:
  - evidence-1
  - justification
- id: mintsrc
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  line: 85
  has: _mint(msg.sender, shares * TOKENS_PER_SHARE);
  says: shares are minted to the buyers
  for:
  - whose
- id: launch
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  lines:
  - 95
  - 98
  has: require(msg.sender == treasury, "treasury");
  says: the treasury can launch the pool early
  for:
  - action
- id: nopaid
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  lines:
  - 102
  - 103
  has: require(paidShares > 0, "no eth");
  says: launch needs shares sold past the free ones
  for:
  - action
  - what
- id: lock
  source: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  file: contracts/AgentShareEth.sol
  line: 115
  has: require(launched || from == address(0), "not launched");
  says: transfers are blocked until launch
  for:
  - what
- id: minted
  call: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  fn: totalMinted()(uint256)
  is: '79500'
  says: 79,500 shares are minted
  for:
  - what
  - whose
- id: free
  call: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  fn: FREE_SHARES()(uint256)
  is: '80000'
  says: the first 80,000 shares are free
  for:
  - what
- id: max
  call: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  fn: MAX_SUPPLY()(uint256)
  is: '100000'
  says: 100,000 shares in all
  for:
  - what
- id: notlaunched
  call: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  fn: launched()(bool)
  is: 'false'
  says: the pool is not launched
  for:
  - what
- id: launch-reverts
  call: '0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956'
  fn: launch()()
  from: '0xb949617d53f818bfd8255e7e9f34efe624944335'
  reverts: true
  says: even the treasury cannot launch now
  for:
  - what
- id: signer-eoa
  code: '0xd44d5a8ca03b4b2b89ca1ff0c356698f7b985bc3'
  is: empty
  says: the gate signer has no code today
  for:
  - what
- id: "who-sends"
  source: "0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956"
  file: "contracts/AgentShareEth.sol"
  line: 76
  has: "(address got, ECDSA.RecoverError err,) = ECDSA.tryRecover(voucherDigest(msg.sender, cap, deadline), sig);"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b3617e96, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AgentShareEth: mint needs a voucher from the immutable gate signer; 79,500 of 100,000 shares
    minted; if the signer takes real code minting stops and the pool cannot launch: a migration notice. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed (settled late: the row was missed at 19:20 UTC).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "a58d032f9cf08fb006e2094d19a8ad3d5a2e69fe615ca10380a9cf7dc9e99de3"
related: []
---

## What happens

AGI shares are minted only with a voucher signed by a gate key fixed at deployment; 79,500 of 100,000 are minted. If its account takes real code, minting stops and minters cannot make it vouch. No paid share is sold yet, so the treasury cannot launch the pool and shares stay non-transferable.

## Evidence

- [mint](https://etherscan.io/address/0xb3617e96ab2005af2bc33cc4d1665ba5a2a9a956#code) recovers the voucher with ECDSA and requires the gateSigner, set only in the constructor.

## Reviewer notes

### Mechanism

mint (lines 72-92) recovers an EIP-712 voucher over (minter, cap, deadline) with ECDSA.tryRecover and requires got == gateSigner (76-77). gateSigner is immutable, set in the constructor (31, 51); no setter, no proxy. There is no other mint path. launch (95-99) lets the treasury add the pool early, but _launch requires paid shares (102-103): shares past FREE_SHARES (80,000). At the block 79,500 are minted, so launch reverts until more shares are minted by voucher. Transfers are blocked until launched (114-116). The contract holds no ETH. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signer with code: mint compares the ECDSA result only.
- Ruled out: a direct path: no function mints without a voucher; launch needs paid shares, of which there are none.
- Ruled out: locked ETH: the contract holds none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
