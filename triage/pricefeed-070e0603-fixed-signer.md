---
id: pricefeed-070e0603-fixed-signer
format: 2
title: "imdUSD holders can't redeem if this price feed's one signer takes real code"
status: candidate
severity: CRITICAL
justification: "If the key takes real code, imdUSD holders can't redeem and bad loans stay; the vault can't change its feed."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  name: PriceFeed
  code: verified
  code_url: https://etherscan.io/address/0x070e0603737242b01abc1d223f7c92d63e86ec97#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1274
  last: 2026-11-17
impact: funds-locked
unfixed: third-party
action: "Move imdUSD to a vault with another feed, and let holders redeem, before the oracle's signing account takes real code."
evidence_level: source
checks:
- id: vault-feed
  call: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  fn: "priceFeed()(address)"
  is: "0x070e0603737242b01abc1d223f7c92d63e86ec97"
  says: "the imdUSD vault reads this feed"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-fixed
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 283
  has: "ISwarmFeed public immutable priceFeed;"
  says: "the vault holds the feed as an immutable, so nobody can point it at another"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: vault-stale
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 1550
  has: "if (_pricingStale()) revert StaleFeed();"
  says: "the check every price action runs: it reverts while the feed is stale"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-cash
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 729
  has: "uint256 price = _requireFreshFeeds();"
  says: "cash, the redemption of imdUSD, runs that check first"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-bite
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 1360
  has: "uint256 price = _requireFreshFeeds();"
  says: "bite, the liquidation, runs it too; so do bark (1306), heel (1326) and draw (528)"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-free
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  lines:
  - 510
  - 517
  has: "if (debt != 0) {"
  says: "a borrower without debt withdraws with no fresh price; with debt the price is needed"
  for:
  - what
  - notes
- id: vault-wipe
  source: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  file: "src/CDPVault.sol"
  line: 599
  has: "uint256 price = _pace();"
  says: "wipe, the repayment, takes a stale price and does not revert"
  for:
  - what
  - notes
- id: cash-refused
  call: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  data: "0x9c525f600000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1212121212121212121212121212121212121212"
  reverts_with: "0xa0cd3bb2"
  says: "with the feed stale at the block, a redemption is refused with StaleFeed"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-holds
  call: "0x9efa934d9fad4ae28c998a40195646b965a97247"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  is: "11933714910010791026571079606"
  says: "the vault holds 11,933.71 sIMD (24 decimals)"
  for:
  - evidence-3
  - notes
- id: imdusd-supply
  call: "0x61aaf8a992a3143e2b0c9cb0030b9fe702854a25"
  fn: "totalSupply()(uint256)"
  is: "59672623568537699522018"
  says: "59,672.62 imdUSD is in circulation"
  for:
  - evidence-3
  - notes
- id: vault-debt
  call: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  fn: "totalDebt()(uint256)"
  is: "64716323910803337926007"
  says: "borrowers owe 64,716.32 imdUSD"
  for:
  - evidence-3
  - notes
- id: recover
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 273
  has: if (_recover(digest, sig) != attester) revert InvalidSignature();
  says: an attestation is rejected unless the recovered address equals the attester
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 390
  has: signer = ecrecover(digest, v, r, s);
  says: the recovery is a plain ecrecover with no branch for a signer with code
  for:
  - evidence-1
  - what
- id: accept
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 279
  has: _accept(value, a.issuedAt);
  says: the value is stored inside submitAttestation, after the signature check
  for:
  - what
- id: immutable
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 136
  has: address public immutable attester;
  says: the attester is an immutable, so no function can replace it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 190
  has: if (attester_ == address(0)
  says: the attester cannot be the zero address, so an empty recovery never matches it
  for:
  - what
- id: constant
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/DeploymentConfig.sol
  line: 60
  has: address constant ORACLE_ATTESTER = 0x5598Aa9146215Bc13eb26f2c692Ad1461Fd32982;
  says: the attester address is a constant of the source
  for:
  - evidence-2
- id: attester
  call: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: the attester the feed checks against
  for:
  - evidence-2
  - what
- id: attester-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester's account has no code at the block
  for:
  - evidence-2
  - justification
- id: stale
  call: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  fn: isStale()(bool)
  is: true
  says: the feed reports its value as stale at the block
  for:
  - what
- id: maxage
  call: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  fn: maxAge()(uint256)
  is: 3600
  says: a value is fresh for 3,600 seconds
  for:
  - what
- id: service-key
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 521
  has: whose key is the oracle service's and not ours
  says: the attester key belongs to the oracle service, not to the feed's team
  for:
  - action
- id: attester-src
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/DeploymentConfig.sol
  line: 59
  has: Signer of every IdentityMD oracle attestation, recovered from live attestation signatures.
  says: the attester was taken from the oracle service's live signatures
  for:
  - action
- id: ondemand
  source: '0x070e0603737242b01abc1d223f7c92d63e86ec97'
  file: src/SwarmFeed.sol
  line: 45
  has: Price feeds live one hour and are bought on demand, so being stale is their normal state,
  says: staleness between purchases is the feed's normal state by design
  for:
  - what
- id: dependent
  bytecode: '0x297b85afc6bbf9d9cca636f7ed74c56da79287a0'
  has: 7f000000000000000000000000070e0603737242b01abc1d223f7c92d63e86ec97
  says: contract 0x297b85af… holds this feed's address as a constant in its code
  for:
  - action
- id: "who-sends"
  source: "0x070e0603737242b01abc1d223f7c92d63e86ec97"
  file: "src/SwarmFeed.sol"
  line: 263
  has: "if (relayer != address(0) && msg.sender != relayer) revert UnauthorizedRelayer();"
  says: "only the feed's fixed relayer contract sends the attestation; the attester's own account isn't asked"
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
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sent back once (the action asked the team to manage the oracle service''s key); the new card addresses
    the service, names the USD feed 0x297b85af… that pins this feed, and says staleness is normal. A fresh refuter
    finds every part true; it could not check whether the consuming vault also pins the feed (the vault is not named
    in any read at the block). For the wording pass: add that as a question, which makes the card a candidate, and
    say who relies on the price if a check shows it. INFORMATIONAL (was MEDIUM).'
related: []
---

## What happens

The imdUSD vault prices its loans with this feed and can't change it. The feed takes a price only when one fixed key signs it. If that account takes real code, the price stays stale for good: imdUSD holders can't redeem, and bad loans aren't liquidated. Borrowers can still repay and leave.

## Evidence

- The [feed's code](https://etherscan.io/address/0x070e0603737242b01abc1d223f7c92d63e86ec97#code) rejects a price unless ecrecover returns the attester, which is set at deployment.
- The [vault](https://etherscan.io/address/0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82#code) holds the feed as an immutable, and redeeming, borrowing and liquidating all revert while the price is stale.
- At the block the vault held 11,934 sIMD behind [59,673 imdUSD](https://etherscan.io/address/0x61aaf8a992a3143e2b0c9cb0030b9fe702854a25) in circulation and 64,716 imdUSD of debt.

## Reviewer notes

### Mechanism

submitAttestation (SwarmFeed.sol 262-281) checks the caller is the immutable relayer 0x9aeb55c7… (a contract), validates the payload, builds an EIP-712 digest and reverts InvalidSignature unless _recover (379-391, a plain ecrecover with all gas, low-s and v checked) equals the immutable attester. Only then _accept (526-536) stores the value. The constructor refuses a zero attester (190), so an empty ecrecover result never matches. PriceFeed passes ORACLE_ATTESTER, a constant of DeploymentConfig.sol (line 60), and adds no function that sets a value. No owner, admin or setter; not a proxy. At the block: attester() is 0x5598aa91… with no code and nonce 0; isStale() is true, the last value is stamped 1794926491, 42,988 s before the block's timestamp, with maxAge 3600; 64 recoveries of that attester in the study's two-week window, the last at block 26435431, so the feed is in use and refreshed on demand rather than on a clock (SwarmFeed.sol 45, DeploymentConfig.sol 31-37). The attester key is the oracle service's (SwarmFeed.sol 521, DeploymentConfig.sol 59). Amended text: price buyers need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who relies on it: the imdUSD vault 0x0b69f8da and its USD feed 0x297b85af hold this address in their code. A search of every contract's code and storage from block 14,000,000 on finds one other holder, OracleAsker 0x00856bd4. A stale feed stops cash, draw, earn, bark, heel, bite, resecure, and free with debt; wipe, lock, and free without debt still work. So borrowers get out, but only with imdUSD they must buy. Holders lose their only redemption in the vault, and no liquidation can restore what backs it. The governor sets numbers only: feeds, collateral and coin are immutables. Rated CRITICAL (reading 2 of #6055): no update path.

### Checks

- Ruled out: A second way to set the value: _accept is internal and its only call in the verified source is line 279, after the signature check; PriceFeed.sol adds only minAgreed and questionPolicy; no reporter, owner or setter function exists.
- Ruled out: Breaks by itself: the scanner found no constant gas on the precompile call and the source uses the Solidity ecrecover builtin; the dossier lists no replay, so this is read from source, not executed. The relayer 0x9aeb55c7… (8,127 hex chars of code) and the callers above it were not read for gas caps.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: skylenet's reading on #6062 found the vault that holds this feed as an immutable.
