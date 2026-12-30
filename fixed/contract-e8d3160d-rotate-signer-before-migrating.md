---
id: contract-e8d3160d-rotate-signer-before-migrating
format: 2
title: Prop AMM front's signed maker posts stop if a maker key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker key's account takes real code; the pool's operator, the desk's cold key, can bind another first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe8d3160d0254c9c7cb39780d8dae17aed4f49814"
  name: "PropAMMEthereumFront"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8d3160d0254c9c7cb39780d8dae17aed4f49814#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Bind a fresh maker key for the next epoch before the current maker key's account takes real code.
evidence_level: bytecode
checks:
- id: logic
  bytecode: '0xe8d3160d0254c9c7cb39780d8dae17aed4f49814'
  has: ebaa93deb22598882534ca2540aa9b136f48f100
  says: the front's code names the logic 0xebaa93de it delegates to
  for:
  - what
- id: ecrecover
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 60ff60809460405194855216868401526040830152606082015282805260015afa15
  says: the logic's one call to the ecrecover precompile, the same sequence as in the verified landing logic
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover-landing
  bytecode: '0x968a6d201cf8b7efd464ac2d07709a2629a9d766'
  has: 60ff60809460405194855216868401526040830152606082015282805260015afa15
  says: the verified landing logic carries the same ecrecover call sequence
  for:
  - notes
- id: recover
  source: '0x968a6d201cf8b7efd464ac2d07709a2629a9d766'
  file: src/propamm/libraries/PropAMMKeys.sol
  line: 79
  has: return k != 0 && sig.length == 64 && k == uint160(recover2098(h, bytes32(sig[0:32]), bytes32(sig[32:64])));
  says: in the verified landing logic, a post counts only if ECDSA recovers the epoch's maker key
  for:
  - what
  - evidence-1
  - notes
- id: bind-listing
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 63b01b9f67
  says: the logic has bindListing (selector 0xb01b9f67), as the verified landing logic does
  for:
  - action
  - evidence-2
- id: bind
  source: '0x968a6d201cf8b7efd464ac2d07709a2629a9d766'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 370
  has: $.makerKeys[PropAMMKeys.keyId(listing, e)] = uint160(key);
  says: binding writes the maker key of the next epoch
  for:
  - justification
  - action
  - evidence-2
- id: operator-only
  source: '0x968a6d201cf8b7efd464ac2d07709a2629a9d766'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 353
  has: if ((!birth && msg.sender != operator) || operator != address(uint160(d.w0))) revert Unauthorized();
  says: only the pool's operator binds, and the operator must be the desk's cold key
  for:
  - justification
  - evidence-2
- id: open-desk
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 638ce50ce9
  says: the logic has openDesk(address,address,address,address), as the verified Prop AMM landing logic does
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 1626ba7e
  absent: true
  says: the logic never names isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: desk-1
  call: '0xe8d3160d0254c9c7cb39780d8dae17aed4f49814'
  fn: deskOf(uint32)(uint256,address,address)
  args:
  - 1
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: no first desk is open at the block
  for:
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L5168
  says: the post-snapshot bytecode sweep found this front comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: makerkeys
  logs: '0xe8d3160d0254c9c7cb39780d8dae17aed4f49814'
  topic: '0x71407d6ec750d3356aac9b347654fe603f2f2888e15adca034aa4a6c5a69bfd8'
  from: 26475534
  to: 26590000
  count: 0
  says: 'no MakerKeySet from the front''s creation block to the block'
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyPost (PropAMMKeys.sol:79) accepts only ECDSA from makerKeys; bindListing (Registry:353,370) lets the operator bind a new key; logic bytecode matches; no 1626ba7e"
  claims: "4b0f52a84d03ac5837e9bc7400a50904da8bb6f6423042d7a4772174e7fed250"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the front's logic carries the verified landing logic's ecrecover sequence with no ERC-1271, no desk is open and no maker key was ever set at the block"
  claims: "40979e4fac24e784e6b7d389ffa88ff29bd687850d4442428a8473856f627f2d"
related: [propammethereumfront-48c6efab-rotate-signer-before-migrating, propammethereumfront-72bcf593-rotate-signer-before-migrating]
---

## What happens

Makers' signed posts and firm quotes count only if ECDSA recovers the epoch's maker key, with no ERC-1271 path. No listing has a maker key at the block, so the path is dormant. It breaks only if a maker key's account takes real code, and the pool's operator can bind another key first.

## Evidence

- The front's [logic](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) has one ecrecover, matching [PropAMMKeys](https://etherscan.io/address/0x968a6d201cf8b7efd464ac2d07709a2629a9d766#code), which accepts a post only if it recovers the maker key.
- [bindListing](https://etherscan.io/address/0x968a6d201cf8b7efd464ac2d07709a2629a9d766#code) writes the next epoch's maker key, callable only by the pool's operator, who must be the desk's cold key.

## Reviewer notes

### Mechanism

The front delegates to logic 0xebaa93de, whose address is in its code. That logic carries the same functions as the verified Prop AMM landing logic 0x968a6d20, where verifyPost and isMaker recover with ECDSA and compare with makerKeys[poolId<<32|epoch] (PropAMMKeys line 79). bindListing writes the next epoch's maker key (PropAMMLandingRegistry line 370), callable only by the pool's operator, who must be the desk's cold key (line 353). The two codes differ by 110 bytes. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 23,989 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xe8d3160d0254c9c7cb39780d8dae17aed4f49814: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Compared the logic's selectors with the verified landing logic 0x968a6d20: setWordKey 0xea93b8e5, pauseMaker 0xa648b513, openDesk 0x8ce50ce9, bindListing 0xb01b9f67 and every unresolved selector appear in both.
- The comparison was read against the verified landing logic, the same code: the logic's one ecrecover call is the same byte sequence as the landing logic's (ecrecover, ecrecover-landing), which compares the signer with makerKeys[poolId<<32|epoch] (PropAMMKeys line 79). The word key (setWordKey) is not compared by any ecrecover.
- No MakerKeySet from the front from its creation at block 26,475,534 to 26,590,000 (makerkeys): no listing has a bound maker key, so the signed path is dormant (every post reverts NotLive on an empty listing). deskOf(1) returns zeros at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode beside the verified Prop AMM landing logic (task #558, row 154).
- 2026-12-10: compared the two codes' full disassemblies (parithosh:01a25b36-9d47): 36 call sites each, one to one with a small offset drift; the landing logic's two extra blocks (about 165 and 146 bytes) contain no call sites, and the recovered-signature call sites sit at matching positions; the tail constants differ. Whether the maker-key comparison itself differs was not read.
- 2026-12-10: second reading (#1133): the comparison matches the verified landing logic; no listing has a bound maker key (dormant); action changed to binding a maker key.
- 2026-12-28: re-read for issue #6132. Holds.
