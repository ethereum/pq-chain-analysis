---
id: alicenetmultisigwallet-701e55cc-owner-ecdsa-keys
format: 2
title: "Two of five forged owner keys control AliceNet's timelock and take its funds"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys take its funds and its timelock; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726000
contract:
  address: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  name: "AlicenetMultiSigWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x701e55ccf6ba23706cdff5db26e30c72f5d59eff#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1713
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: "threshold"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner signatures are needed"
  for: [what, evidence-1, justification]
- id: "owners"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  fn: "getOwners()(address[])"
  is: ["0xf7e5e200bab35fc37ac2301c5f8c03de7830d289", "0x756fb8ab1ad73aab71147df82cfdd54336859cc0", "0x2e8302fda7c1d5936b6a629994f08c6af556e77a", "0x73830cc77e2b2521e8a846a4e7bc10787957d6da", "0x75259b1411870edca72529840bfb58ff7a7dbb24"]
  says: "the five owners"
  for: [what, evidence-1]
- id: "code-f7e5"
  code: "0xf7e5e200bab35fc37ac2301c5f8c03de7830d289"
  is: empty
  says: "owner 0xf7e5e200 has no code"
  for: [what, evidence-1]
- id: "nonce-f7e5"
  nonce: "0xf7e5e200bab35fc37ac2301c5f8c03de7830d289"
  is: 0
  says: "it has sent no transaction; a Safe signature reveals its key too"
  for: [notes]
- id: "code-756f"
  code: "0x756fb8ab1ad73aab71147df82cfdd54336859cc0"
  is: empty
  says: "owner 0x756fb8ab has no code"
  for: [what, evidence-1]
- id: "nonce-756f"
  nonce: "0x756fb8ab1ad73aab71147df82cfdd54336859cc0"
  is: 0
  says: "it has sent no transaction; a Safe signature reveals its key too"
  for: [notes]
- id: "code-2e83"
  code: "0x2e8302fda7c1d5936b6a629994f08c6af556e77a"
  is: empty
  says: "owner 0x2e8302fd has no code"
  for: [what, evidence-1]
- id: "nonce-2e83"
  nonce: "0x2e8302fda7c1d5936b6a629994f08c6af556e77a"
  is: 0
  says: "it has sent no transaction; a Safe signature reveals its key too"
  for: [notes]
- id: "code-7383"
  code: "0x73830cc77e2b2521e8a846a4e7bc10787957d6da"
  is: empty
  says: "owner 0x73830cc7 has no code"
  for: [what, evidence-1]
- id: "nonce-7383"
  nonce: "0x73830cc77e2b2521e8a846a4e7bc10787957d6da"
  is: 0
  says: "it has sent no transaction; a Safe signature reveals its key too"
  for: [notes]
- id: "code-7525"
  code: "0x75259b1411870edca72529840bfb58ff7a7dbb24"
  is: empty
  says: "owner 0x75259b14 has no code"
  for: [what, evidence-1]
- id: "nonce-7525"
  nonce: "0x75259b1411870edca72529840bfb58ff7a7dbb24"
  is: 0
  says: "it has sent no transaction; a Safe signature reveals its key too"
  for: [notes]
- id: "guard"
  storage: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "modules"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: "ecdsa"
  source: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  file: "@safe-global/safe-contracts/contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner's signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "member"
  source: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  file: "@safe-global/safe-contracts/contracts/Safe.sol"
  line: 331
  has: "owners[currentOwner] != address(0)"
  says: "the recovered address must be an owner"
  for: [what, evidence-1]
- id: "contract-owner"
  source: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  file: "@safe-global/safe-contracts/contracts/Safe.sol"
  line: 315
  has: "ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)"
  says: "a contract owner is asked through its own isValidSignature(bytes,bytes)"
  for: [justification, action, notes]
- id: "swap"
  source: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  file: "@safe-global/safe-contracts/contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "the Safe itself can swap an owner"
  for: [justification, action, notes]
- id: "proposer"
  call: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"]
  is: true
  says: "it is the timelock's proposer"
  for: [what, evidence-2, notes]
- id: "executor"
  call: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"]
  is: true
  says: "and its executor"
  for: [what, notes]
- id: "timelock-admin"
  call: "0x8da537b4806962951de147880f15d87e9a761a7d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xec607225abc934ba2c1f887ae6b5805003a207df"]
  is: true
  says: "the timelock is the AgglayerManager's default admin"
  for: [what, notes]
- id: "delay"
  call: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  fn: "getMinDelay()(uint256)"
  is: 3600
  says: "the timelock's delay, in seconds"
  for: [notes]
- id: "owner-alcb"
  call: "0xf6299720f0482c8ff96968a667035a5dbfd571cb"
  fn: "owner()(address)"
  is: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  says: "it owns the ALCB token contract"
  for: [notes]
- id: "forged"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  data: "0x6a761202000000000000000000000000ec607225abc934ba2c1f887ae6b5805003a207df0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000014401d5062a0000000000000000000000008da537b4806962951de147880f15d87e9a761a7d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000000000442f2ff15d084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b939393123103cbe962e1fd192380b27fac267403497396d0d7c463bcc8e846668888076491070e09b59edd88985fec510da57c7172908763cd531d5d3bcf0581c41e01e3f9d8626ddcb4245b165936826c9d9ad76e17ce149f5e78bf28a5441a737f910fb07271c91870135deada817c0accd22ccaccfc690142101ccc09817661b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, a transaction they signed schedules a stranger as the trusted aggregator"
  for: [what, evidence-2, justification]
- id: "forged-short"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  data: "0x6a761202000000000000000000000000ec607225abc934ba2c1f887ae6b5805003a207df0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000014401d5062a0000000000000000000000008da537b4806962951de147880f15d87e9a761a7d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000000000442f2ff15d084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b939393123103cbe962e1fd192380b27fac267403497396d0d7c463bcc8e846668888076491070e09b59edd88985fec510da57c7172908763cd531d5d3bcf0581c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "GS020"
  says: "with one signature fewer it is refused"
  for: [evidence-2, notes]
- id: "forged-real"
  call: "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"
  data: "0x6a761202000000000000000000000000ec607225abc934ba2c1f887ae6b5805003a207df0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000014401d5062a0000000000000000000000008da537b4806962951de147880f15d87e9a761a7d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000000000442f2ff15d084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b939393123103cbe962e1fd192380b27fac267403497396d0d7c463bcc8e846668888076491070e09b59edd88985fec510da57c7172908763cd531d5d3bcf0581c41e01e3f9d8626ddcb4245b165936826c9d9ad76e17ce149f5e78bf28a5441a737f910fb07271c91870135deada817c0accd22ccaccfc690142101ccc09817661b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "GS026"
  says: "with the real owners the same signatures are refused"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe 1.4.1 verifies owners by ecrecover (PQ-12 applies); all 26 checks ok incl. forged, forged-short, forged-real; MEDIUM matches Safe swapOwner precedent; value held/operator fits."
  claims: "65c79f3b049f662be83e6b095604e28399369e19e6344226c6dd55dc0a6cbf4e"
related: []
---

## What happens

This 2-of-5 multisig proposes and executes what the timelock of AliceNet's AgglayerManager runs, and holds about $1,713. All five owners are ECDSA keys. A quantum attacker who derives two can take the funds and, after the timelock's one-hour delay, every role of the manager.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x701e55ccf6ba23706cdff5db26e30c72f5d59eff#code) recovers each owner with ecrecover; two of five owners must sign, and all are ECDSA keys.
- In a simulation, two test keys as owners schedule a stranger as trusted aggregator at the [timelock](https://etherscan.io/address/0xec607225abc934ba2c1f887ae6b5805003a207df#code); one is refused.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 1.4.1, line 172) calls checkSignatures, which needs 2 signatures. checkNSignatures takes the scheme from each signature: an owner contract is asked through isValidSignature(bytes,bytes) (315), an owner may approve on chain (321), otherwise ecrecover (325, 329). 0 of the 5 owners have sent transactions, so their public keys are known.

The code is Safe 1.4.1 deployed without a proxy, as AlicenetMultiSigWallet. The rollup's bridge held no ETH when its cards were read.

Rated MEDIUM (exposure rubric, step 3) as one wallet: its owners can swap each key for a post-quantum signer contract by a transaction of the Safe (swapOwner), before the keys can be forged.

### Checks

- eth_getCode at block 26,726,000: 12,982 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,726,000: no answer
- Sourcify for 0x701e55ccf6ba23706cdff5db26e30c72f5d59eff: verified, name AlicenetMultiSigWallet
- value at block 26,726,000: 1.10 ETH + 1 priced token = $1,713

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726000.
- 2026-12-28: judgment and checks written; found through cards whose fix rests on this multisig (#5908).
