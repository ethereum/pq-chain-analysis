---
id: arithmossourcemarketvaultv3-8888da0d-fixed-signer
format: 2
title: "Deposits in the Arithmos vault are locked if two attestors take real code"
status: candidate
severity: INFORMATIONAL
justification: "Every release and refund needs two of three fixed attestors; nothing replaces them and nobody else can pay out."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  name: "ArithmosSourceMarketVaultV3"
  project: arithmos-labs
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Release every deposit before two attestors' accounts take real code, and open a new vault whose attestors can be replaced."
evidence_level: source
checks:
- id: "verify"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  lines: [765, 775]
  has: "if (recovered <= previous || !isAttestor[recovered]) revert InvalidAttestation();"
  says: "each signature must recover to a listed attestor"
  for:
  - what
  - evidence-1
  - justification
- id: "enough"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 775
  has: "if (valid < threshold) revert InvalidAttestation();"
  says: "fewer valid signatures than the threshold are refused"
  for:
  - what
  - evidence-1
  - justification
- id: "recover"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 789
  has: "signer = ecrecover(digest, v, r, s);"
  says: "the signer is what ecrecover returns"
  for:
  - what
  - justification
- id: "threshold"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "threshold()(uint8)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "attestors"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "getAttestors()(address[])"
  is: ["0x840a89f90b24cbfaaaddf5e51477b8c4b942489f", "0x98d7d8f7bdbc029acbb0a2d25af4ec9ef229f616", "0xe0b26828eee4d228c8b43e908a0b6aa69ebe19f1"]
  says: "the three attestors at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "fixed"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 26
  has: "No owner. No emergency withdrawal. No pause. No signer rotation."
  says: "the source says the vault has no owner, no emergency exit and no signer rotation"
  for:
  - what
  - evidence-2
  - justification
  - action
  - admin
  - upgradeable
- id: "release"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  lines: [411, 459]
  has: "_verify(_hashTypedData(structHash), signatures);"
  says: "a release needs the attestors"
  for:
  - what
  - evidence-1
  - justification
- id: "refund"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  lines: [535, 567]
  has: "_verify(_hashTypedData(structHash), signatures);"
  says: "a refund of a deposit needs the attestors too"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
- id: "locked"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  data: "0x7564912bf2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c"
  is: "0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000b8fdf05ae41f36e980fc32fb88c4a07bd0f0cb900000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000006ac31f52e64b0d65261d882b0c6391f2f8b773a191a834c2adf67d6c68367b6a61e0b59d3d034"
  says: "the market for ETH holds 0.00188 ETH at the block"
  for:
  - evidence-3
  - whose
- id: "deposit"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 360
  has: "if (_recover(quoteDigest, quoteSignature) != relayer) revert InvalidRelayQuote();"
  says: "a new deposit needs a fee quote signed by one fixed relayer"
  for:
  - notes
- id: "relayer"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "relayer()(address)"
  is: "0xc85b7ac8e7699ec03d9915f09381c593871c1d1f"
  says: "the relayer at the block"
  for:
  - notes
- id: "attestor-1"
  code: "0x840a89f90b24cbfaaaddf5e51477b8c4b942489f"
  is: "empty"
  says: "attestor 1 has no code at the block"
  for:
  - notes
- id: "attestor-2"
  code: "0x98d7d8f7bdbc029acbb0a2d25af4ec9ef229f616"
  is: "empty"
  says: "attestor 2 has no code at the block"
  for:
  - notes
- id: "attestor-3"
  code: "0xe0b26828eee4d228c8b43e908a0b6aa69ebe19f1"
  is: "empty"
  says: "attestor 3 has no code at the block"
  for:
  - notes
- id: "team"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 55
  has: "https://github.com/arithmos-labs"
  says: "the contract names its team"
  for:
  - project
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users deposit ETH or tokens here and use them on the Arithmos network. The vault pays them back only when two of its three attestors sign. The three are fixed for good. Once two of their accounts take real code, their signatures no longer count, and every deposit in the vault is locked.

## Evidence

- [The vault](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888#code) pays a release or a refund only with signatures from two of three attestors listed at deployment, each read with ecrecover.
- [Its source](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888#code) says it has no owner, no emergency withdrawal and no signer rotation; the refund after seven days needs the attestors as well.
- [The vault](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888) held 0.00188 ETH of user deposits at the block.

## Reviewer notes

### Mechanism

releaseReturn, refundDeposit, confirmDeposit, recordReturnCancellation and market registration all call _verify, which wants at least `threshold` signatures from distinct attestors in ascending order; _recover calls ecrecover and an empty answer is not an attestor. Any account may send these calls, with signatures the attestors made off chain, so neither the sender nor the depositor can make an attestor vouch. attestors and isAttestor are written only in the constructor and threshold is immutable. deposit needs one more signature, a fee quote by the fixed relayer 0xc85b7ac8e7699ec03d9915f09381c593871c1d1f: if that account takes real code, new deposits stop and nothing is lost.

### Checks

- eth_getCode at block 26,690,000: 13,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Etherscan for 0x8888da0d17469ed2e4498cc4415224e669bc8888: verified, name ArithmosSourceMarketVaultV3
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $3
- Ruled out: another way out: every payment of deposits goes through _verify; the claim functions pay only fees already accrued.
- Ruled out: ERC-1271: the code compares the ecrecover answer only.
- Ruled out: an idle vault: it was deployed at block 26,673,724, took one deposit, and had not released anything by the block.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
