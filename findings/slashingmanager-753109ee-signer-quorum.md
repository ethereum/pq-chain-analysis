---
id: slashingmanager-753109ee-signer-quorum
format: 2
title: "Interfold slashing accepts committee votes signed with ECDSA"
status: confirmed
severity: MEDIUM
justification: "Forged votes slash an honest operator's stake; governance can put a new slashing manager in place."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  name: "SlashingManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a slashing manager that checks post-quantum votes, and give it the slashing right."
evidence_level: source
checks:
- id: "rec"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "if (ECDSA.recover(digest, signature) != voter) {"
  says: "each vote is recovered with ECDSA"
  line: 184
  for:
  - evidence-2
  - what
- id: "member"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "!context.registry.isCommitteeMemberActive(context.e3Id, voter)"
  says: "the voter must be an active member"
  line: 133
  for:
  - evidence-2
- id: "thr"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "if (numVotes < thresholdM) {"
  says: "the votes must reach the threshold"
  line: 70
  for:
  - what
  - justification
  - action
- id: "lanea"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/slashing/SlashingManager.sol"
  has: "_verifyAttestationEvidence(proof, e3Id, operator);"
  says: "proposeSlash checks the members' votes"
  line: 647
  for:
  - what
- id: "gov"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  fn: "hasRole(bytes32,address)(bool)"
  is: "true"
  says: "the owner holds GOVERNANCE_ROLE"
  args: ["0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1", "0x652a31c669f9ab37f6040f279139a75d04f2679e"]
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  fn: "owner()(address)"
  is: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
- id: "no-policy"
  logs: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  topic: "0x135eb7a2bf3d0661413d6a727c89d884bf5842e92229110d2c5df764e2f23860"
  from: 25998899
  to: 26700000
  count: 0
  says: "no SlashPolicyUpdated event since the contract was set up at block 25,998,899"
  for:
  - evidence-1
  - what
- id: "policy-src"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/slashing/SlashingManager.sol"
  lines: [628, 630]
  has: "require(policy.enabled, SlashReasonDisabled());"
  says: "a signed slash needs an enabled policy for its reason"
  for:
  - evidence-1
  - what
  - notes
- id: "no-proposals"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  fn: "totalProposals()(uint256)"
  is: 0
  says: "no slash has been proposed"
  for:
  - notes
- id: "wired"
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  fn: "slashingManager()(address)"
  is: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  says: "the bonding registry takes slashes from this contract"
  for:
  - what
- id: "bond-owner"
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  fn: "owner()(address)"
  is: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  says: "the bonding registry is owned by the same governance contract that holds GOVERNANCE_ROLE here"
  for:
  - justification
  - action
- id: "set-mgr-gov"
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xbff232c10000000000000000000000001940ef168f4e0b3da24beca539856684793b0f6e"
  from: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  reverts_with: "0x1e29f2e40000000000000000000000001940ef168f4e0b3da24beca539856684793b0f6e"
  says: "from governance, setSlashingManager gets past the owner check and stops only at its check of the new manager"
  for:
  - notes
- id: "set-mgr-other"
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xbff232c10000000000000000000000001940ef168f4e0b3da24beca539856684793b0f6e"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "from another address it reverts with OwnableUnauthorizedAccount"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane A slashes on member ECDSA votes, but no policy is enabled, so the path is closed until governance sets one; that governance owns the bonding registry and can replace the manager: MEDIUM fits."
  claims: "fcfe19288e85d7c38c4840f3ad85971f6fc509cfabb6a9691c96944798dea282"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane A slashes on member ECDSA votes, but no policy is enabled, so the path is closed until governance sets one; that governance owns the bonding registry and can replace the manager: MEDIUM fits. Evidence references corrected."
  claims: "86f3e52e3710de211c7f1cd8fa018c23ced137976e02c89e0fb4eeb9db4ad75f"
related:
- slashingmanager-753109ee-rotate-signer-before-migrating
---

## What happens

This contract slashes a node operator when enough members of its committee have signed votes against it, checked with ECDSA. A quantum attacker who derives those members' keys could slash an honest operator, once governance enables a slash policy; none is enabled now.

## Evidence

- No slash policy has been set since deployment, so every signed slash reverts until [governance](https://etherscan.io/address/0x652a31c669f9ab37f6040f279139a75d04f2679e) sets one.
- [SlashingEvidenceLib](https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code) checks each voter is an active member and recovers its vote with ECDSA.

## Reviewer notes

### Mechanism

proposeSlash and proposeSlashByDkgParty (Lane A, SlashingManager.sol lines 596-694) require an enabled policy with requiresProof for the reason keccak256(proofType) (lines 628-630), then call SlashingEvidenceLib.verifyAttestationEvidence (lines 43-113): the number of voters must reach the committee's thresholdM; _verifyVotes (115-140) requires each voter to be an active committee member and calls _verifyVote (165-187), which recovers the vote with ECDSA.recover and requires the voter. With appealWindow 0 the slash executes at once; otherwise the operator may appeal and governance decides. proposeSlashEvidence (Lane B) needs SLASHER_ROLE and no signature. setSlashPolicy (line 476, GOVERNANCE_ROLE) is the reopening condition. Rated MEDIUM (exposure rubric, step 3): a new slashing manager that governance puts in place.

### Checks

- eth_getCode at block 26,700,000: 23,896 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x652a31c669f9ab37f6040f279139a75d04f2679e
- Sourcify for 0x753109ee36dc65cc178875adda30c6433e5beee4: verified, name SlashingManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: no SlashPolicyUpdated log since setup and totalProposals 0; getSlashPolicy for proof types 0 to 3 returns an empty policy. The bonding registry (0x0ec9...915f) names this contract as its slashing manager and is owned by the governance contract, a proxy; setSlashingManager from it passes the owner check and from another address reverts OwnableUnauthorizedAccount. Whoever can enable a policy can also replace this manager.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; corrected the signed entry point to Lane A and added the policy, proposal and registry checks.
