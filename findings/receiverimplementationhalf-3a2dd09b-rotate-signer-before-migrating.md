---
id: receiverimplementationhalf-3a2dd09b-rotate-signer-before-migrating
format: 2
title: "Letters of credit can't be redeemed if three of Pyth's guardians take real code"
status: candidate
severity: HIGH
justification: "Prices stop for good; Anvil's letters of credit can't be redeemed until Anvil's timelock names another oracle."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-20
block: 26669000
contract:
  address: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  name: "ReceiverImplementationHalf"
  project: pyth
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8#code
  proxy_of: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Install a new guardian set, signed by three of the five guardians, before three guardians' accounts take real
  code.
evidence_level: source
primitive: ecrecover
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverMessages.sol
  line: 267
  has: "if (ecrecover(hash, v, r, s) != guardianSetKey) {"
  says: a signature counts only when ecrecover gives the guardian key at its index
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverImplementationHalf.sol
  line: 16
  has: "return numGuardians / 2 + 1;"
  says: the quorum is half the guardians plus one, three of the five
  for:
  - what
  - evidence-1
  - action
- id: setidx
  call: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  fn: getCurrentGuardianSetIndex()(uint32)
  is: "1"
  says: the current guardian set is set 1
  for:
  - what
  - action
- id: set1
  call: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - "1"
  is:
  - - "0x41534bb176e461a3fb30479400f210549ecce638"
    - "0x6502987b62f21cab7eb5ccd8f0173084b60d5b41"
    - "0x44a3e8f6a382412cf6bb90a3f8106e68977476c9"
    - "0x13edc776d3063549fdb0702af182edc905a539d4"
    - "0x3af088854bb768065f4929e5bbdfa4cbb04c9af9"
  - "0"
  says: set 1 holds five guardians and no expiration time
  for:
  - what
  - evidence-1
  - action
- id: pyth-core
  call: "0x4305fb66699c3b2702d4d05cf36551390a4c69c6"
  fn: wormhole()(address)
  is: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  says: Pyth's price contract takes its verified updates from this receiver
  for:
  - what
  - evidence-2
  - evidence-3
- id: pyth-core-compatible
  call: "0x14b9932cc9ac8ee03301665a8644a753f46d8552"
  fn: wormhole()(address)
  is: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  says: Pyth's second price contract takes its verified updates from the same receiver
  for:
  - what
  - evidence-3
- id: core-calls
  bytecode: "0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0"
  has: c0fd8bde
  says: Pyth Core's implementation carries the receiver's parseAndVerifyVM selector
  for:
  - what
- id: compatible-calls
  bytecode: "0xe15357fb7ab31e091583b9c4b4135bb2f176f38e"
  has: c0fd8bde
  says: the companion contract's implementation carries the receiver's parseAndVerifyVM selector too
  for:
  - what
- id: project-impl
  storage: "0x14b9932cc9ac8ee03301665a8644a753f46d8552"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000e15357fb7ab31e091583b9c4b4135bb2f176f38e"
  says: the companion price contract's EIP-1967 slot names this implementation
  for:
  - project
- id: project-source
  source: "0xe15357fb7ab31e091583b9c4b4135bb2f176f38e"
  file: contracts/pyth/PythUpgradable.sol
  line: 16
  has: contract PythUpgradable is
  says: that implementation's verified source is Pyth's own PythUpgradable contract, which takes its updates from this receiver
  for:
  - project
- id: rotate
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverGovernance.sol
  line: 32
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: a new guardian set is installed only from a signed message
  for:
  - what
  - evidence-2
  - action
  - justification
- id: current-only
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverGovernance.sol
  lines:
  - 68
  - 70
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: a set change must be signed by the current guardian set
  for:
  - what
  - evidence-2
  - action
  - justification
- id: c1
  code: "0x41534bb176e461a3fb30479400f210549ecce638"
  is: empty
  says: guardian 0x41534bb176e461a3fb30479400f210549ecce638 has no code
  for:
  - evidence-1
- id: c2
  code: "0x6502987b62f21cab7eb5ccd8f0173084b60d5b41"
  is: empty
  says: guardian 0x6502987b62f21cab7eb5ccd8f0173084b60d5b41 has no code
  for:
  - evidence-1
- id: c3
  code: "0x44a3e8f6a382412cf6bb90a3f8106e68977476c9"
  is: empty
  says: guardian 0x44a3e8f6a382412cf6bb90a3f8106e68977476c9 has no code
  for:
  - evidence-1
- id: c4
  code: "0x13edc776d3063549fdb0702af182edc905a539d4"
  is: empty
  says: guardian 0x13edc776d3063549fdb0702af182edc905a539d4 has no code
  for:
  - evidence-1
- id: c5
  code: "0x3af088854bb768065f4929e5bbdfa4cbb04c9af9"
  is: empty
  says: guardian 0x3af088854bb768065f4929e5bbdfa4cbb04c9af9 has no code
  for:
  - evidence-1
- id: no-upgrade
  bytecode: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  has: 3659cfe6
  absent: true
  says: the implementation exposes no upgradeTo, so the code does not change behind the guardians
  for:
  - notes
- id: core-owner
  call: "0x4305fb66699c3b2702d4d05cf36551390a4c69c6"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: Pyth Core has no owner, so only a governance message verified through this receiver changes it
  for:
  - notes
- id: compatible-owner
  call: "0x14b9932cc9ac8ee03301665a8644a753f46d8552"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the companion contract has no owner either
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: project
  ref: https://github.com/pyth-network/pyth-crosschain/blob/75aa0e3f04511bdea5b77aacb4d76d03a10d4c21/target_chains/ethereum/contracts/contracts/wormhole-receiver/ReceiverImplementationHalf.sol
  says: the receiver's source lives in Pyth's own crosschain repository at this commit
  for:
  - project
- id: anvil-oracle
  call: "0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808"
  fn: "priceOracle()(address)"
  is: "0xc6f3405c861fa0dca04ec4ba59bc189d1d56ee05"
  at: 26726400
  says: "Anvil's letters of credit take prices from this oracle"
  for: [what, justification, notes]
- id: anvil-age
  call: "0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808"
  fn: "maxPriceUpdateSecondsAgo()(uint16)"
  is: 60
  at: 26726400
  says: "a price older than 60 seconds is refused"
  for: [what, evidence-3, justification, notes]
- id: anvil-needs
  source: "0x6c22bea8930980c6c5b4f9c449da0964edcaa33b"
  file: "LetterOfCredit.sol"
  lines: [984, 985]
  has: "_liquidateLOCCollateral("
  says: "a letter backed by another token is converted before it pays, and that takes a price"
  for: [what, justification, notes]
- id: anvil-expired
  source: "0x6c22bea8930980c6c5b4f9c449da0964edcaa33b"
  file: "LetterOfCredit.sol"
  line: 964
  has: "if (_loc.expirationTimestamp <= block.timestamp) revert LOCExpired("
  says: "an expired letter can't be redeemed"
  for: [what, notes]
- id: anvil-stale
  call: "0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808"
  fn: "redeemLOC(uint96,uint256,address,address,bytes,bytes,bytes)"
  args: [132, 104077532, "0x0645fdaac51ddf6106ef7e02e32cfb96a24929f1", "0x0000000000000000000000000000000000000000", "0x", "0x", "0x"]
  from: "0x0645fdaac51ddf6106ef7e02e32cfb96a24929f1"
  reverts_with: "32c2e57e"
  at: 26726400
  says: "the beneficiary of letter 132 can't redeem it without a new price (PriceUpdateStale)"
  for: [what, justification, notes]
- id: anvil-switch
  call: "0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808"
  fn: "upgradePriceOracle(address)()"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x4eeb7c5bb75fc0dbea4826bf568fd577f62cad21"
  override: {"0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11": {"code": "0x60015f5260205ff3"}}
  is: []
  at: 26726400
  says: "Anvil's timelock can name another price oracle"
  for: [what, justification, notes]
- id: anvil-switch-other
  call: "0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808"
  fn: "upgradePriceOracle(address)"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"
  override: {"0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11": {"code": "0x60015f5260205ff3"}}
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: anvil-delay
  call: "0x4eeb7c5bb75fc0dbea4826bf568fd577f62cad21"
  fn: "getMinDelay()(uint256)"
  is: 604800
  at: 26726400
  says: "the timelock waits seven days"
  for: [notes]
- id: stale-tests
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/stale-prices.md"
  says: "what each reader's users can do once the price is stale"
  for: [notes, justification]
sources:
- who: "skylenet:T-01a291ea-001b-7489-9fd0-3bab2b59a0b6"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a291ea-001b-7489-9fd0-3bab2b59a0b6, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims check out: ecrecover-only verification with a 3-of-5 quorum, set changes only by the current set's signatures, both Pyth contracts verified through this receiver, and no guardian holds code."
  claims: "e4b8686c76bf1fb638e9f174abdaa5a416c86f76971c60d6ebe9c34703b3d500"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,669,000: verifySignature accepts only ecrecover matching the guardian at its index (ReceiverMessages.sol 267) with a quorum of half plus one, three of set 1's five guardians, none with code; submitNewGuardianSet takes only a message the current set signed (ReceiverGovernance.sol 32, 68-70), and the receiver has no upgrade function; both Pyth contracts name it as their verifier and have no owner, so no other path replaces it. Price updates are submitted by anyone, so the guardians cannot vouch for those who rely on the prices: unfixed third-party holds, and the INFORMATIONAL migration notice fits PQ-17. The PQ-5 card on this address covers forgery, a different issue."
  claims: "0d8b8e8c8054a14ec3fb36852cea19aa7b53ed098784194d2b8ce198f319ea5a"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the guardian-quorum and governance checks re-run ok. The project claim (pyth) is now backed by two re-run checks: the companion price contract's EIP-1967 slot names an implementation whose verified source is Pyth's own PythUpgradable contract, replacing the prior ref-only backing. No other finding here covers this issue."
  claims: "705d9f983c4fb6df856f8aad4cf9691e979cb3fc5b71fb3373b35a5b1ed2261f"
related:
- receiverimplementationhalf-3a2dd09b-wormhole-receiver
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Holders of Anvil's letters of credit need a fresh Pyth price to be paid from another token. Pyth takes prices only with ECDSA signatures from three of five guardians, and new guardians the same way. If three take real code, prices stop, and letters can expire unpaid until Anvil names another oracle.

## Evidence

- [verifySignature](https://etherscan.io/address/0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8#code): only `ecrecover` matching the guardian at its index passes, and the quorum is half plus one.
- A [new guardian set](https://etherscan.io/address/0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8#code) is installed only from a message the current set signed.
- [Pyth Core](https://etherscan.io/address/0x4305FB66699C3B2702D4d05CF36551390A4c69C6) takes its prices through this receiver; [Anvil's letters of credit](https://etherscan.io/address/0x14db9a91933ad9433e1a0db04d08e5d9ef7c4808#code) refuse a price older than 60 seconds.

## Reviewer notes

### Mechanism

Pyth Core (0x4305fb66) and its companion contract (0x14b9932c) name this receiver as the verifier their price updates flow through (both `wormhole()` calls return it, and both implementations carry the receiver's `parseAndVerifyVM` selector); the receiver (EIP-1967 proxy over 0x8d289cdd) checks each signed update against the set its VAA names, requires `quorumThreshold` = half plus one (ReceiverImplementationHalf.sol 16, three of five), and each signature must `ecrecover` to the guardian at its index (ReceiverMessages.sol 267); there is no ERC-1271 branch. A failing answer reverts the update, so the feed stops changing. `submitNewGuardianSet` (ReceiverGovernance.sol 32) takes only a governance message that the current set signed (68-70), and the implementation exposes no upgrade function (the upgradeTo selector is absent), so the set changes only with the current quorum. Whoever delivers the message is unpermissioned, and a guardian's account has no way to run its code there: the amended EIP-8151's vouch does not reach it. With one or two guardians migrated, the remaining three still reach the quorum and can install a fresh set; from three migrations no message passes again, and the two Pyth contracts keep their last prices for good.

### Checks

- Readers (check `readers`): both Pyth contracts, which hold nothing; 246 contracts have called those since block 18,000,000. Anvil's LetterOfCredit 0x14db9a91 (redeemLOC, 273; prices, 1244-1253) locks: a beneficiary needs a price at most 60 seconds old, and an expired letter pays nothing. Anvil's timelock can switch: HIGH (the census on #6070). USDN and IPOR's vaults don't lock.
- All five guardians of set 1 have no code at the block; the set index stands at 1, so one rotation has happened since deployment.
- Ruled out: a second verifier or an administrator path: both Pyth contracts answer `wormhole()` with this receiver, and the receiver's implementation has no upgradeTo selector.
- Both Pyth contracts have owner() zero at the block, so neither can be switched to another verifier except by a
  governance message this receiver verifies. The receiver's source is verified on Routescan only; Etherscan, which
  the links name, shows its bytecode.

### History

- 2026-12-20: filed for the operator-networks discovery task (#3890), as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-20: confirmed by a second reader (#3928): anyone submits price updates, the guardian set and both Pyth
  contracts change only through this receiver's quorum, and the source is verified on Routescan only.
- 2026-12-22: team name backed by a re-run check (#4199).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: INFORMATIONAL to HIGH, back to a candidate: rated by its reader Anvil, whose beneficiaries can't redeem without a fresh price and whose timelock can switch (#6070, #6135).
