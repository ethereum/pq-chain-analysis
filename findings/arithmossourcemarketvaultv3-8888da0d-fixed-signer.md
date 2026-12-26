---
id: arithmossourcemarketvaultv3-8888da0d-fixed-signer
format: 2
title: "Deposits in the Arithmos vault are locked if two attestors take real code"
status: confirmed
severity: CRITICAL
justification: "Releases and refunds need two of three fixed attestors, whom depositors can't make vouch; only fees leave without them."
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
- id: "written-once"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  lines: [229, 234]
  has: "isAttestor[initialAttestors[i]] = true;"
  says: "the constructor writes the attestor list; the verified source writes it nowhere else"
  for:
  - what
  - evidence-1
  - justification
- id: "immutable"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 145
  has: "uint8 public immutable threshold;"
  says: "the threshold is fixed in the code"
  for:
  - what
  - justification
- id: "attestor-slot"
  storage: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  slot: "0x752f6115551bdb091cc42833deab839c5dfb608c2c30d548561bee712fea8780"
  is: 1
  says: "isAttestor is the mapping at slot 14: attestor 1's entry there is set"
  for:
  - notes
- id: "release-signed"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  data: "0xdc469f331111111111111111111111111111111111111111111111111111111111111111f2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000006ac31f52e64b000000000000000000000000000000000000000000000000000001114fac5957c0000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000003333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000006b2b3a1f00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d65425499a28cba3a366e0a9a2210038f12dc631103ead8416b08bbdbf4f961537152e87f3e2b39f22f5684f499e96d77ca088bd63d104b6aaf3bd4f06c7c5c71b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bdffd41a2444f6efbd007d5d3e68d06921c434ec02308993dd0c3d4fe1112e0a5ea512fdf14c51cac891da3e4f5a2c9c74b741a791b5d2698e95f585e7dbac471b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x8888da0d17469ed2e4498cc4415224e669bc8888": {"stateDiff": {"0x9a2be4f73320f644b6fd38e32a653ce7fce8acc21c5b0e2bac1eef543a7b4a9d": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xebc6d914e4608ca9ba7b6c8071a79fb3ebd6c65059e08b2778aee2c3b0c1e60c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with two test keys listed as attestors, their signed release of the ETH market's balance to 0xbeef passes, sent by an unrelated account"
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: "release-one"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  data: "0xdc469f331111111111111111111111111111111111111111111111111111111111111111f2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000006ac31f52e64b000000000000000000000000000000000000000000000000000001114fac5957c0000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000003333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000006b2b3a1f00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d65425499a28cba3a366e0a9a2210038f12dc631103ead8416b08bbdbf4f961537152e87f3e2b39f22f5684f499e96d77ca088bd63d104b6aaf3bd4f06c7c5c71b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bdffd41a2444f6efbd007d5d3e68d06921c434ec02308993dd0c3d4fe1112e0a5ea512fdf14c51cac891da3e4f5a2c9c74b741a791b5d2698e95f585e7dbac471b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x8888da0d17469ed2e4498cc4415224e669bc8888": {"stateDiff": {"0x9a2be4f73320f644b6fd38e32a653ce7fce8acc21c5b0e2bac1eef543a7b4a9d": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: "0xbd8ba84d"
  says: "with only one of the two keys listed, the same release is refused with InvalidAttestation"
  for:
  - what
  - evidence-1
  - justification
- id: "delay"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  line: 65
  has: "uint256 public constant DEPOSIT_REFUND_DELAY = 7 days;"
  says: "a refund waits seven days"
  for:
  - evidence-2
- id: "fees-only"
  source: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  file: "contracts/v3/ArithmosSourceMarketVaultV3.sol"
  lines: [667, 674]
  has: "creatorFeesClaimable[marketId][market.creator] += creatorShare;"
  says: "the fee claims pay only what _accrueFees credits, 1% of a confirmed deposit or a release"
  for:
  - justification
  - notes
- id: "creator-fees"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "creatorFeesClaimable(bytes32,address)(uint256)"
  args: ["0xf2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c", "0xb8fdf05ae41f36e980fc32fb88c4a07bd0f0cb90"]
  is: 3756360854194
  says: "the ETH market's creator is owed 0.0000038 ETH of fees"
  for:
  - evidence-3
  - whose
- id: "foundation-fees"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "foundationFeesClaimable(bytes32)(uint256)"
  args: ["0xf2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c"]
  is: 15025443416778
  says: "the foundation is owed 0.000015 ETH of fees: with the creator's, just under 1% of the balance"
  for:
  - evidence-3
  - whose
- id: "one-deposit"
  logs: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  topic: "0x866afd2f361e1057f7978ad06337a3a380b03008791747c553f90c3b45196d41"
  from: 26673724
  count: 1
  says: "one deposit since deployment"
  for:
  - notes
- id: "no-release"
  logs: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  topic: "0x942b65ced80b224896ae58316905d8dfbca05627405976e24275915ad81601b7"
  from: 26673724
  count: 0
  says: "no release since deployment"
  for:
  - notes
- id: "confirmed-tx"
  tx: "0xa63288dc112ecf2f941fba598f58f8c9d0fc47e2e4394d327297c1c13f56722f"
  to: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  ok: true
  says: "the attestors confirmed that deposit, so it can no longer be refunded; only a release returns it"
  for:
  - notes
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
reviews:
- who: "skylenet:T-01a2a7f5-cb02-71d0-926d-7ee5d2c3e830, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: attestors and isAttestor written only in the constructor (lines 229-234), threshold immutable; release-signed passes from 0xdead with two listed keys, release-one reverts"
  claims: "208847830a71bea08f2e1d3a9618063809abdbbebaf0cfa826c7c63bd232e3a1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "9b5c373eb0fd56916ddad5aa6f27654b88e60c5239c54d0fa7af10e281823831"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and header facts re-ran ok, no other card covers this issue; the attestors are fixed in the constructor and the vault has no owner or sweep: CRITICAL by R3/R4."
  claims: "9b5c373eb0fd56916ddad5aa6f27654b88e60c5239c54d0fa7af10e281823831"
related: []
---

## What happens

Users deposit ETH or tokens here for the Arithmos network. The vault pays them back only when two of its three fixed attestors sign. Once two of their accounts take real code, their signatures count only if that code vouches, which depositors cannot make it do, and every deposit is locked.

## Evidence

- [The vault](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888#code) pays a release or a refund only with signatures from two of three attestors set at deployment, each read with ecrecover; no function changes them.
- [Its source](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888#code) says it has no owner, no emergency withdrawal and no signer rotation; the refund after seven days needs the attestors as well.
- [The vault](https://etherscan.io/address/0x8888da0d17469ed2e4498cc4415224e669bc8888) held 0.00188 ETH at the block, one user's deposit; just under 1% of it is fees owed to the market's creator and the foundation.

## Reviewer notes

### Mechanism

releaseReturn, refundDeposit, confirmDeposit, recordReturnCancellation and market registration all call _verify, which wants at least `threshold` signatures from distinct listed attestors in ascending order; _recover reverts on an empty ecrecover answer. attestors and isAttestor are written only in the constructor, threshold is immutable, and the contract has no owner, proxy or sweep. None of these functions reads the sender: a release signed by two test keys, set as attestors with stateDiff, passes from 0xdead and fails with one of them unlisted. So a depositor waiting on a release cannot make an attestor's code vouch: third-party. claimCreatorFees, claimFoundationFees and claimBackerFees pay without attestors, but only fees that _accrueFees credited on an attested confirmation or release. deposit needs a fee quote by the fixed relayer 0xc85b7ac8e7699ec03d9915f09381c593871c1d1f: if that account takes real code, new deposits stop and nothing is lost.

### Checks

- eth_getCode at block 26,690,000: 13,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Etherscan for 0x8888da0d17469ed2e4498cc4415224e669bc8888: verified (exact match), name ArithmosSourceMarketVaultV3; imported to Sourcify from it
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $3
- The balance equals the ETH market's lockedBalance (1,878,180,427,097,264 wei). The creator's and foundation's fees sum to 18,781,804,270,972 wei, just under 1%: whose is users.
- Release probes ran at 30M gas against the state at the block, with the attestor slots (isAttestor, slot 14) set by stateDiff.
- Ruled out: ERC-1271: the code compares the ecrecover answer only.
- Ruled out: an idle vault: deployed at block 26,673,724, it took one deposit, which the attestors confirmed, and had released nothing by the block.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed (#5118). Justification and What happens reworded for the amended text and the fee claims; release checks with test keys added.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
