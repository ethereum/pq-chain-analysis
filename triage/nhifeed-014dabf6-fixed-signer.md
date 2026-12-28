---
id: nhifeed-014dabf6-fixed-signer
format: 2
title: "imdUSD holders can't redeem if its health feed's signer takes real code"
status: candidate
severity: CRITICAL
justification: "If the key takes real code, imdUSD holders can never redeem: the vault can't change its feed."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  name: NhiFeed
  code: verified
  code_url: https://etherscan.io/address/0x014dabf6f940c9c383d9ef48636f70d842f65d7a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 591
impact: funds-locked
unfixed: third-party
action: "Move imdUSD to a vault with another feed, and let holders redeem, before the feed's signing account takes real code."
evidence_level: source
checks:
- id: vault-feed
  call: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  fn: "nhiFeed()(address)"
  is: "0x014dabf6f940c9c383d9ef48636f70d842f65d7a"
  says: "the imdUSD vault reads this feed"
  for: [what, evidence-3, justification, notes, whose]
- id: vault-fixed
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 284
  has: 'ISwarmFeed public immutable nhiFeed;'
  says: "the vault holds the feed as an immutable, so nobody can point it at another"
  for: [what, evidence-3, justification, action, notes]
- id: vault-stale
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 1704
  has: 'return priceFeed.isStale() || nhiFeed.isStale();'
  says: "pricing counts as stale when this feed is stale"
  for: [what, evidence-3, justification, notes]
- id: vault-refuses
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 1550
  has: 'if (_pricingStale()) revert StaleFeed();'
  says: "the check every price action runs: it reverts while pricing is stale"
  for: [what, evidence-3, justification, notes]
- id: vault-cash
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 729
  has: 'uint256 price = _requireFreshFeeds();'
  says: "cash, the redemption of imdUSD, runs that check first"
  for: [what, evidence-3, justification, notes]
- id: vault-free
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  lines: [510, 517]
  has: 'if (debt != 0) {'
  says: "a borrower without debt withdraws with no fresh feed"
  for: [what, notes]
- id: vault-wipe
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 599
  has: 'uint256 price = _pace();'
  says: "wipe, the repayment, does not need a fresh feed"
  for: [what, notes]
- id: recover
  source: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  file: src/SwarmFeed.sol
  line: 273
  has: if (_recover(digest, sig) != attester) revert InvalidSignature();
  says: submitAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  file: src/SwarmFeed.sol
  line: 225
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: A signer fixed at deployment is 0x5598aa9146215bc13eb26f2c692ad1461fd32982 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-tx
  tx: '0x00879ba7ea7b53a9ea33b2396a50592004032d48ec4f5ed38ef32c4fa074a5c4'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-2
- id: who-sends
  source: '0x014dabf6f940c9c383d9ef48636f70d842f65d7a'
  file: 'src/SwarmFeed.sol'
  line: 263
  has: 'if (relayer != address(0) && msg.sender != relayer) revert UnauthorizedRelayer();'
  says: 'anyone, or one relayer when it is set, sends the signed attestation'
  for:
  - what
  - justification
  - notes
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related: []
---

## What happens

The imdUSD vault pays redemptions only while this health feed is fresh, and it can't change the feed. The feed takes a value only when one key signs it with ECDSA. If that key's account takes real code, holders can never redeem. Borrowers can still repay and leave.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x014dabf6f940c9c383d9ef48636f70d842f65d7a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code.
- The [imdUSD vault](https://etherscan.io/address/0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82#code) holds this feed as an immutable, and its redemption reverts while the feed is stale.

## Reviewer notes

### Mechanism

submitAttestation (src/SwarmFeed.sol, line 262) recovers a signer on line 273 and tests it on line 273 against a signer fixed at deployment (attester() returns 0x5598aa9146215bc13eb26f2c692ad1461fd32982). Neither isValidSignature selector is in the code, so that account is never asked. attester is written on line 225 of src/SwarmFeed.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party. Readers (check `readers`): the imdUSD vault 0x0b69f8da, OracleAsker 0x00856bd4 and the relay 0x9aeb55c7. In the vault, cash (729) and every other price action run _requireFreshFeeds (1549-1552), which reverts while this feed is stale (1704). wipe (599) and free without debt (510-517) still work, so borrowers get out; holders have only cash. The feed is an immutable (284). By its readers (the census on #6070): CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function still runs: it last recovered a signature on record on 2026-11-17, the day before the block, recovering 0x5598…2982; 591 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: INFORMATIONAL to CRITICAL: the imdUSD vault holds this feed as an immutable, and its holders can't redeem while it is stale (#6070, #6092).
- 2026-12-28: the search for its readers is now cited (#6135).
- 2026-12-28: #6034: the line on whether the signed function can still run now says what the record shows (a reader's objection, batch 5).
