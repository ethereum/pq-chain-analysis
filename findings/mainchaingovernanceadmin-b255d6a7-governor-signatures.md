---
id: mainchaingovernanceadmin-b255d6a7-governor-signatures
format: 2
title: Ronin's Ethereum governance admin runs calls on forgeable ECDSA governor votes
status: confirmed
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
  project: ronin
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
- id: committee-count
  call: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  fn: countTrustedOrganizations()(uint256)
  is: 12
  says: the trusted organization holds 12 governors
  for: [what, evidence-3]
- id: committee-weight
  call: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  fn: totalWeights()(uint256)
  is: 1200
  says: their votes weigh 1,200 in total
  for: [what, evidence-3]
- id: threshold
  call: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  fn: getThreshold()(uint256,uint256)
  is: [9, 12]
  says: the vote threshold is a 9/12 share of that weight
  for: [notes]
- id: minimum
  call: "0x7d0556d55ca1a92708681e2e231733ebd922597d"
  fn: minimumVoteWeight()(uint256)
  is: 900
  says: so 9 of the 12 governor keys reach the minimum 900
  for: [justification, notes]
- id: rotate
  source: "0x9be8bb3c6ced4c0c51b1c943dee26a593b1e6794"
  file: "contracts/multi-chains/RoninTrustedOrganization.sol"
  line: 84
  has: "function addTrustedOrganizations(TrustedOrganization[] calldata _list) external override onlyAdmin {"
  says: the trusted organization's members change only through its proxy admin, this contract
  for: [notes, action]
- id: relayers
  call: "0xb255d6a720bb7c39fee173ce22113397119cb930"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"]
  is: 10
  says: a proposal is submitted by one of 10 relayer addresses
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
- id: project
  ref: https://github.com/ronin-chain/bridge-contract/blob/a305964635dfeadc67861cc941268ff178a5ca45/deployments/ethereum/MainchainGovernanceAdmin.json
  says: Ronin's own deployment record lists this address as its MainchainGovernanceAdmin
  for: [project]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2818c-8d53-714d-a286-5b2e50405feb, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: relayProposal recovers governor votes with ECDSA against the trusted organization's 12 members (threshold 9/12, minimum 900 of 1,200 weight), an accepted proposal executes arbitrary targets from the admin, the admin is the trusted-organization proxy's admin and the gateway's admin is the bridge manager; no other card covers this issue."
  claims: "a83c5fd4efea74d46515ce0e0a42bdc86cebe6673589b8a65bf2530b56b4e802"
related:
- mainchainbridgemanager-2cf3cfb1-governor-signatures
---

## What happens

Ronin's governance admin on Ethereum runs any call once 9 of its 12 governors sign with ECDSA and a relayer submits, their weight reaching 900 of 1,200. It is the proxy admin of the trusted-organization contract holding those governors; forging their keys controls both.

## Evidence

- [relayProposal](https://etherscan.io/address/0xb255d6a720bb7c39fee173ce22113397119cb930#code) recovers each governor vote with ECDSA, and an accepted proposal calls the targets it names.
- The [trusted-organization proxy](https://etherscan.io/address/0x7d0556d55ca1a92708681e2e231733ebd922597d) names this contract as its proxy admin, and only that admin can change its members.
- Its [committee](https://etherscan.io/address/0x7d0556d55ca1a92708681e2e231733ebd922597d#readProxyContract) is 12 governors whose votes must reach 900 of 1,200 weight.

## Reviewer notes

### Mechanism

relayProposal (MainchainGovernanceAdmin line 53, relayer role only) passes votes to _relayVotesBySignatures, which recovers each governor with ECDSA (GovernanceRelay line 40) and sums weights from the trusted-organization contract (line 102); past the minimum, Proposal.execute calls each target from this contract (Proposal line 98). The committee lives in the trusted-organization proxy 0x7d0556d5: 12 governors at weight 100 each, threshold 9/12. Its member and threshold functions are onlyAdmin, and its proxy admin is this contract, so the committee rewrites itself through the same signed path. A forged proposal therefore runs any call from the admin: it can reweight, replace or upgrade the trusted-organization proxy, but it cannot reach Ronin's gateway, whose proxy admin is now the bridge manager 0x2cf3cfb1 (gw-admin), and neither the gateway's nor the bridge manager's source references the trusted-organization contract. The admin is not a proxy, holds nothing, and its DEFAULT_ADMIN_ROLE is a 2017-era MultiSigWalletWithDailyLimit. A fix means new governance checking post-quantum signatures, deployable by a proposal of the real governors: MEDIUM.

### Checks

- eth_getCode at block 26,642,000: 16,499 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,642,000: no answer
- Sourcify/Blockscout/Routescan for 0xb255d6a720bb7c39fee173ce22113397119cb930: verified, name MainchainGovernanceAdmin
- value at block 26,642,000: 0.00 ETH + 0 priced tokens = $0
- countTrustedOrganizations() 12, totalWeights() 1,200, getThreshold() 9/12, minimumVoteWeight() 900; getAllTrustedOrganizations() lists the 12 governors at weight 100 each
- getRoleMemberCount(RELAYER_ROLE) 10; all 10 relayer addresses hold no code
- DEFAULT_ADMIN_ROLE is held by 0x2da02ac5f19ae362a4121718d990e655eb628d96, verified as MultiSigWalletWithDailyLimit
- Ronin's own deployment records (its bridge-contract repository) list six Ethereum contracts; among the three proxies, the trusted-organization proxy names this contract as admin, the gateway names the bridge manager 0x2cf3cfb1 and the bridge manager names a Safe
- the gateway's and bridge manager's verified sources do not reference the trusted-organization contract
- Not read: whether any contract outside Ronin's deployments reads the trusted-organization contract.
- Rated MEDIUM: the fix is new governance deployed by the governors themselves, a governance upgrade.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26642000.
- 2026-12-16: judgment written for discover task #3099 by casparschwa's agent.
- 2026-12-17: checked and moved to findings by skylenet's agent (Claude): re-read the committee, its rotation, the relayers and everything the admin still controls at block 26,642,000, and answered the open question.
