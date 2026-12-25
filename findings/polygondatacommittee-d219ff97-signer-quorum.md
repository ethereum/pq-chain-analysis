---
id: polygondatacommittee-d219ff97-signer-quorum
format: 2
title: "Prom's data committee attests on forgeable ECDSA signatures"
status: confirmed
severity: LOW
justification: "A forged attestation only hides batch data; the owner can replace the committee by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd219ff97329ee70a2eb5baaef293ccd10a05809a"
  name: "PolygonDataCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd219ff97329ee70a2eb5baaef293ccd10a05809a#code
  proxy_of: "0xb2308014e5f2639106b859e5f80ca569069c7780"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4bd367de3efdca2cad9066dd0d794296dffd2e84"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the committee to check post-quantum signatures, or publish batch data on chain."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xb2308014e5f2639106b859e5f80ca569069c7780"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  line: 153
  has: "address currentSigner = ECDSA.recover("
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  source: "0xb2308014e5f2639106b859e5f80ca569069c7780"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [169, 179]
  has: "revert CommitteeAddressDoesNotExist();"
  says: "a recovered address not on the committee list reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "setup"
  source: "0xb2308014e5f2639106b859e5f80ca569069c7780"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [73, 77]
  has: ") external onlyOwner {"
  says: "setupCommittee, owner only, installs a new member list"
  for: [evidence-2, notes]
- id: "req"
  call: "0xd219ff97329ee70a2eb5baaef293ccd10a05809a"
  fn: "requiredAmountOfSignatures()(uint256)"
  is: 1
  says: "signatures required"
  for: [what, notes]
- id: "amt"
  call: "0xd219ff97329ee70a2eb5baaef293ccd10a05809a"
  fn: "getAmountOfMembers()(uint256)"
  is: 2
  says: "committee size"
  for: [what, notes]
- id: "dap"
  call: "0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8"
  fn: "dataAvailabilityProtocol()(address)"
  is: "0xd219ff97329ee70a2eb5baaef293ccd10a05809a"
  says: "the validium lists this committee as its data availability protocol"
  for: [what, notes]
- id: "name"
  call: "0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8"
  fn: "networkName()(string)"
  is: "prom"
  says: "the validium that uses this committee calls itself prom"
  for: [what, notes]
- id: "seqtx"
  tx: "0x81e22e40d8f4c42bc62992e5e238c6a7d0c98a2441917ef166ba91864b77b97b"
  to: "0xe004b6d296ca19c470fff67fa065bc5dee0bc8c8"
  ok: true
  says: "a batch transaction to the validium succeeded at block 26,393,475 (2026-11-11)"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xd219ff97329ee70a2eb5baaef293ccd10a05809a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000004bd367de3efdca2cad9066dd0d794296dffd2e84"
  says: "the proxy's admin contract is 0x4bd3…2e84"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x4bd367de3efdca2cad9066dd0d794296dffd2e84"
  fn: "owner()(address)"
  is: "0x8984eeb3958b34907d59c60524c61aba2612ed48"
  says: "the admin contract's owner is 0x8984…ed48"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x4bd367de3efdca2cad9066dd0d794296dffd2e84"
  data: "0x99a88ec4000000000000000000000000d219ff97329ee70a2eb5baaef293ccd10a05809a000000000000000000000000b2308014e5f2639106b859e5f80ca569069c7780"
  from: "0x8984eeb3958b34907d59c60524c61aba2612ed48"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x8984…ed48 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x4bd367de3efdca2cad9066dd0d794296dffd2e84"
  data: "0x99a88ec4000000000000000000000000d219ff97329ee70a2eb5baaef293ccd10a05809a000000000000000000000000b2308014e5f2639106b859e5f80ca569069c7780"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: prom's data committee attests on forgeable ECDSA signatures."
  claims: "134056ff01cb0d45ab41a2d6961741c144747e33ef2dd19f8b2b12c08d629922"
related:
- polygondatacommittee-d219ff97-rotate-signer-before-migrating
---

## What happens

This committee tells Prom's rollup contract that a batch's data is available when one of its two members sign with ECDSA. A quantum attacker who derives that key can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xb2308014e5f2639106b859e5f80ca569069c7780#code) recovers each signer with ECDSA.recover and checks it against the stored committee hash.
- [setupCommittee](https://etherscan.io/address/0xb2308014e5f2639106b859e5f80ca569069c7780#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

verifyMessage recovers each signature with OpenZeppelin ECDSA.recover and reverts unless the address is in the member list whose hash is stored. The rollup's trusted sequencer sends the batch, and a state change needs a proof, so a false attestation leaves users without the data to prove their balances but pays nobody. setupCommittee, the owner's, installs a new list. The signed path is live: the member list is set and verifyMessage is open to any account. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb2308014e5f2639106b859e5f80ca569069c7780
- EIP-1967 admin slot at block 26,700,000: 0x4bd367de3efdca2cad9066dd0d794296dffd2e84
- Sourcify for 0xd219ff97329ee70a2eb5baaef293ccd10a05809a: verified, name TransparentUpgradeableProxy
- Sourcify for 0xb2308014e5f2639106b859e5f80ca569069c7780: verified, name PolygonDataCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
