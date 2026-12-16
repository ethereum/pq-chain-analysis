---
id: mainchaingovernanceadmin-b255d6a7-governor-signatures
format: 2
title: Ronin's Ethereum governance admin runs calls on forgeable ECDSA governor votes
status: candidate
severity: MEDIUM
justification: Forged governor votes run any call from it, such as upgrading the trusted-organization proxy; new governance fixes it.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26642000
contract:
  address: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  name: "MainchainGovernanceAdmin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb255d6a720bb7c39fee173ce22113397119cb930#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Move governance to post-quantum signers and hand the trusted-organization proxy to the current bridge manager.
evidence_level: source
checks:
- id: recover
  source: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  file: "contracts/extensions/sequential-governance/GovernanceRelay.sol"
  line: 40
  has: "_signer = ECDSA.recover(_forDigest, _sig.v, _sig.r, _sig.s);"
  says: governors' votes are recovered with ECDSA
  for: [what, evidence-1, justification]
- id: relay
  source: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  file: "contracts/mainchain/MainchainGovernanceAdmin.sol"
  line: 53
  has: ") external onlyRole(RELAYER_ROLE) {"
  says: a relayer submits the signed proposal
  for: [what, notes]
- id: execute
  source: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  file: "contracts/libraries/Proposal.sol"
  line: 98
  has: "(_successCalls[_i], _returnDatas[_i]) = _proposal.targets[_i].call{"
  says: an accepted proposal calls any target from this contract
  for: [what, evidence-1]
- id: weights
  source: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  file: "contracts/mainchain/MainchainGovernanceAdmin.sol"
  line: 102
  has: "(bool _success, bytes memory _returndata) = roninTrustedOrganizationContract().staticcall("
  says: vote weights come from the trusted-organization contract
  for: [notes]
- id: to-admin
  storage: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000b255d6a720bb7c39fee173ce22113397119cb930"
  says: this contract is the proxy admin of the trusted-organization contract
  for: [what, evidence-2]
- id: ga-to
  call: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  fn: roninTrustedOrganizationContract()(address)
  is: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  says: it reads weights from that contract
  for: [notes]
- id: ga-bridge
  call: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  fn: bridgeContract()(address)
  is: "0x64192819ac13ef72bf6b5ae239ac672b43a9af08"
  says: its bridge setting names the gateway
  for: [notes]
- id: gw-admin
  storage: "0x64192819ac13ef72bf6b5ae239ac672b43a9af08"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb"
  says: the gateway's proxy admin is the newer bridge manager, not this contract
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Ronin's governance admin on Ethereum runs any call once enough Ronin governors have signed the proposal with ECDSA. It is the proxy admin of Ronin's trusted-organization contract, which supplies its own vote weights. Forging the governors' and a relayer's keys controls that contract.

## Evidence

- [relayProposal](https://etherscan.io/address/0xb255d6a720bb7c39fee173ce22113397119cb930#code) recovers governor votes with ECDSA and calls the proposal's targets.
- The [trusted-organization proxy](https://etherscan.io/address/0x7d0556d55ca1a92708681e2e231733ebd922597d) has this contract as its proxy admin at block 26,642,000.

## Reviewer notes

### Mechanism

relayProposal (MainchainGovernanceAdmin line 53, relayer role only) passes votes to _relayVotesBySignatures, which recovers each governor with ECDSA (GovernanceRelay line 40) and sums weights from the trusted-organization contract (line 102); once the minimum weight is met, Proposal.execute calls each target (Proposal line 98). The contract is the proxy admin of the trusted-organization proxy 0x7d0556d5, so a forged proposal can upgrade it and with it the weights that decide later votes. Its bridge setting still names the gateway 0x64192819, whose proxy admin is now the newer bridge manager 0x2cf3cfb1. It holds nothing; the contract is not upgradeable; a fix is new governance with post-quantum signers: MEDIUM.

### Checks

- eth_getCode at block 26,642,000: 16,499 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,642,000: no answer
- Sourcify/Blockscout/Routescan for 0xb255d6a720bb7c39fee173ce22113397119cb930: verified, name MainchainGovernanceAdmin
- value at block 26,642,000: 0.00 ETH + 0 priced tokens = $0
- Not read: what on Ethereum still reads the trusted-organization contract besides this admin.

### Questions

- What on Ethereum still depends on the trusted-organization contract this admin controls, and so what a forged proposal could take.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26642000.
- 2026-12-16: judgment written for discover task #3099 by casparschwa's agent.
