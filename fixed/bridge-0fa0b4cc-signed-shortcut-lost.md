---
id: bridge-0fa0b4cc-signed-shortcut-lost
format: 2
title: RSK Token Bridge gasless claims stop for recipients with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a recipient that moves its account to real code loses claimGasless; claim stays open to it and
  to anyone.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  name: Bridge
  project: rsk
  code: verified
  code_url: https://etherscan.io/address/0x6ad5df630fad2275da80037bed18d7713e175aba#code
  proxy_of: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  copies: 4
  family: e9bf1caf3fc3c4ae8032e150ab4e096f
  upgradeable: 'yes'
  admin: '0xce03390a0a4553d1167303de4c8f26d7ae51f101'
value:
  usd: 112
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell recipients whose accounts take real code to use claim, which anyone can send for them; an EIP-7702
  delegation keeps claimGasless.
evidence_level: source
checks:
- id: rsk
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  lines:
  - 1500
  - 1505
  has: '"RSK Token Bridge",'
  says: the verified source names the bridge's signing domain RSK Token Bridge
  for:
  - what
- id: ecdsa
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  line: 1643
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: claimGasless recovers the signature with ecrecover; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  line: 1644
  has: 'require(_claimData.to != address(0) && recoveredAddress == _claimData.to, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the transfer's recipient
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  lines:
  - 1646
  - 1651
  has: _relayer,
  says: claimGasless pays the recipient and gives the signed fee to the relayer
  for:
  - what
- id: claim
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  lines:
  - 1583
  - 1593
  has: _claimData.to,
  says: claim pays the same transfer to its recipient, with no signature and no caller check
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: fallback
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  line: 1597
  has: 'require(_msgSender() == senderAddresses[_claimData.transactionHash],"Bridge: invalid sender");'
  says: claimFallback lets the original sender claim the transfer back to itself
  for:
  - notes
- id: deposit
  source: '0x6ad5df630fad2275da80037bed18d7713e175aba'
  file: Bridge.sol
  line: 1760
  has: IERC20(tokenToUse).safeTransferFrom(sender, address(this), amount);
  says: users' tokens enter the bridge when they cross them
  for:
  - evidence-3
  - whose
- id: direct-claim
  call: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  data: '0xb50277bb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Bridge: Tx not crossed'
  says: 'a plain address calling claim passes straight to the transfer check: claim has no caller or signature check'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - evidence-3
- id: upgrading
  call: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  fn: isUpgrading()(bool)
  is: false
  says: the bridge is not in its upgrading mode
  for:
  - evidence-3
- id: impl
  storage: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006ad5df630fad2275da80037bed18d7713e175aba'
  says: the proxy runs the Bridge implementation read here
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  is: '39841'
  says: the bridge holds 0.00039841 WBTC, its largest priced holding
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  is: '0'
  says: the bridge holds no ETH
  for:
  - evidence-3
- id: copy-impl
  storage: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009f29f9bda2052884d39f0f032b68aaa14fc363d8'
  says: the family's richest address is a separate proxy with another implementation
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0fa0b4cc, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RSK Token Bridge deployment (EIP-1967 proxy of 0x6ad5...aba; project from the source''s signing
    domain; ~$112 of users'' crossed tokens incl. 0.00039841 WBTC; not paused). claimGasless pays a claim only if
    ecrecover returns the named recipient (no ERC-1271); claim makes the same payment with no signature and no caller
    check. Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness. Idle (no events in the last ~1M blocks;
    no calls in 90 days) but it holds tokens, so not dropped. The family''s main bridge 0x12ed...7b5d (~$836k, separate
    owner and federation, different implementation) is added as its own row for a later batch. Refuter agreed with
    no objection.'
related: []
---

## What happens

This RSK Token Bridge pays crossed transfers through claim, which anyone may call for the recipient, or claimGasless, which pays a relayer on the recipient's ECDSA signature. A recipient whose account takes real code loses only the gasless path; an EIP-7702 delegation keeps it.

## Evidence

- [claimGasless](https://etherscan.io/address/0x6ad5df630fad2275da80037bed18d7713e175aba#code) recovers the signature with ecrecover and requires it to be the recipient's; there is no ERC-1271 branch.
- [claim](https://etherscan.io/address/0x6ad5df630fad2275da80037bed18d7713e175aba#code) pays the same transfer to its recipient with no signature; a plain address calling it reaches the transfer check.
- The [bridge](https://etherscan.io/address/0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b#code) is not paused and holds about $112 of users' crossed tokens, its largest 0.00039841 WBTC.

## Reviewer notes

### Mechanism

The proxy delegates to Bridge v3 (implementation slot read at the block). A transfer is first accepted by the federation (acceptTransfer, caller must be the federation, lines 1513-1557). claimGasless (1631-1653) builds an EIP-712 digest over the recipient, amount, transaction hash, relayer, fee, the recipient's nonce and a deadline, calls ecrecover and requires the result to equal _claimData.to, then calls _claim, which pays the recipient and the relayer's fee. claim (1583-1593) calls the same _claim for the same recipient with no signature and no caller check, and claimFallback (1595-1605) lets the original sender take the transfer back. A recipient whose account has real code makes ecrecover return nothing, so only claimGasless fails; claim still pays it, sent by itself or anyone. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for recipients with code: claimGasless only calls ecrecover (lines 1642-1644).
- Ruled out: no direct path: claim (lines 1583-1593) pays the same recipient without a signature; called from a plain address it reverts only at the transfer check (Tx not crossed).
- Ruled out: a gas break with nobody migrating: ecrecover gets all remaining gas; the dossier lists no replay.
- Ruled out: an unused copy: the bridge holds about $112 of priced tokens (0.00039841 WBTC the largest), so it is not empty, though the dossier records no call in the 90 days before the block; it is not paused or upgrading.
- Ruled out: other addresses of this family: the richest, 0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d, is a separate RSK bridge proxy running implementation 0x9f29f9bda2052884d39f0f032b68aaa14fc363d8, with its own owner and federation; it has no card in findings and is not judged here.
- Ruled out: the old card for this address (LOW) is this row; the rating becomes INFORMATIONAL under the migration-notice rule, its mechanism is unchanged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
