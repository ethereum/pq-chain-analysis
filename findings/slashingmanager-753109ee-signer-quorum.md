---
id: slashingmanager-753109ee-signer-quorum
format: 2
title: "Interfold slashing accepts committee votes signed with ECDSA"
status: confirmed
severity: MEDIUM
justification: "Forged votes slash an honest operator's stake; governance can name a new slashing manager and revoke this one."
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
action: "Name a slashing manager that checks post-quantum votes, then revoke this one's slashing right once its open work ends."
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
  - evidence-1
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
- id: "policy-0"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  data: "0x9a2edd9d290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "no policy is set for proof type 0"
  for:
  - evidence-1
  - what
- id: "policy-1"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  data: "0x9a2edd9db10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "no policy is set for proof type 1"
  for:
  - evidence-1
  - what
- id: "policy-2"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  data: "0x9a2edd9d405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "no policy is set for proof type 2"
  for:
  - evidence-1
  - what
- id: "policy-3"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  data: "0x9a2edd9dc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "no policy is set for proof type 3"
  for:
  - evidence-1
  - what
- id: fix-set
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xbff232c10000000000000000000000000000000000000000000000000000000000000abc"
  from: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x5f3560e01c63858142431460165760015f5260205ff35b730ec90465095c21830beced07e032809a2bd2915f5f5260205ff3"}}
  is: "0x"
  says: "called by governance, the registry takes a new manager; a stub that answers its three questions stands in for it"
  for: [action, justification, notes]
- id: fix-adds
  source: "0x4f75d539dd18292eda06f56237e921c94092e193"
  file: "project/contracts/lib/BondingSlashingLib.sol"
  line: 299
  has: "managers.push(manager);"
  says: "a new manager is added to a list, so this one keeps its right"
  for: [action, justification, notes]
- id: fix-revoke-open
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xb024e4d8000000000000000000000000753109ee36dc65cc178875adda30c6433e5beee4"
  from: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  override: {"0x0ec90465095c21830beced07e032809a2bd2915f": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000abc"}}}
  reverts_with: "0x3127aeea000000000000000000000000753109ee36dc65cc178875adda30c6433e5beee40000000000000000000000000000000000000000000000000000000000000005"
  says: "with another manager named, revoking this one is refused while it has five assignments open"
  for: [action, notes]
- id: fix-revoke
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xb024e4d8000000000000000000000000753109ee36dc65cc178875adda30c6433e5beee4"
  from: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  override: {"0x0ec90465095c21830beced07e032809a2bd2915f": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000abc", "0x5143b360cea17f94a23d0b16def39c63dbb6024bf9359af1197ee2f122b95bcf": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  is: "0x"
  says: "with another manager named and those assignments closed, governance revokes it"
  for: [action, justification, notes]
- id: fix-revoke-other
  call: "0x0ec90465095c21830beced07e032809a2bd2915f"
  data: "0xb024e4d8000000000000000000000000753109ee36dc65cc178875adda30c6433e5beee4"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0ec90465095c21830beced07e032809a2bd2915f": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000abc", "0x5143b360cea17f94a23d0b16def39c63dbb6024bf9359af1197ee2f122b95bcf": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  reverts: true
  says: "the same call from another account is refused"
  for: [notes]
- id: gov-plugin
  call: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  data: "0x2675fdd0000000000000000000000000652a31c669f9ab37f6040f279139a75d04f2679e000000000000000000000000f21e25455988887ee797050080141eba67b33920bf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "governance is an Aragon DAO, and its admin plugin may execute calls from it"
  for: [action, justification, notes]
- id: gov-plugin-src
  source: "0xf21e25455988887ee797050080141eba67b33920"
  file: Admin.sol
  lines: [118, 122]
  has: "public auth(EXECUTE_PROPOSAL_PERMISSION_ID) returns (uint256 proposalId)"
  says: "the plugin runs what a holder of its execute-proposal permission sends"
  for: [action, justification, notes]
- id: gov-actor
  call: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  data: "0x2675fdd0000000000000000000000000f21e25455988887ee797050080141eba67b339200000000000000000000000008b43b2852fc5031d01ddfcdf702973d93a2ff593f281525e53675515a6ba7cc7bea8a81e649b3608423ee2d73be1752cea88788900000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the Safe 0x8b43b285 holds that permission"
  for: [action, justification, notes]
- id: gov-safe
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe acts on three signatures"
  for: [action, justification, notes]
- id: gov-owners
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getOwners()(address[])"
  is: ["0xcb83ef506989534463a0e3f6e5526a8fe26897b3", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  says: "it has five owners"
  for: [action, justification, notes]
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
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane A slashes on member ECDSA votes; no slash has been proposed and no policy is set for proof types 0 to 3; governance owns the bonding registry and can replace the manager: MEDIUM fits."
  claims: "4668619e29e0cc7f7f4200c0e69179d6f2c4480f23f5784e77b8fc0d228f0e70"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane A slashes on member ECDSA votes; no slash has been proposed and no policy is set for proof types 0 to 3; governance owns the bonding registry and can replace the manager: MEDIUM fits."
  claims: "2b64be8b7dd64a17dcd5480d3d4ef0c615146e1f2b0663e4b983d663420b4de6"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is governance naming a new manager and revoking this one (fix-set, fix-revoke run; refused for others); a 3-of-5 Safe acts through the Aragon plugin, all read. MEDIUM fits; no policy is on."
  claims: "44a0f6774912050429c2ab7c6209356a435383700eb1f1d5cb3fc138053c57da"
related:
- slashingmanager-753109ee-rotate-signer-before-migrating
---

## What happens

This contract slashes a node operator when enough members of its committee have signed votes against it, checked with ECDSA. A quantum attacker who derives those members' keys could slash an honest operator once governance enables a slash policy; none has been used.

## Evidence

- No slash has been proposed, and no policy is set for proof types 0 to 3, so a signed slash for them reverts until [governance](https://etherscan.io/address/0x652a31c669f9ab37f6040f279139a75d04f2679e) sets one.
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
- Re-checked at block 26,700,000: totalProposals is 0 and getSlashPolicy for proof types 0 to 3 returns an empty policy. The bonding registry (0x0ec9...915f) names this contract as its slashing manager and is owned by the governance contract, a proxy; setSlashingManager from it passes the owner check and from another address reverts OwnableUnauthorizedAccount. Whoever can enable a policy can also replace this manager, but naming another one only adds it to the registry's list (fix-adds): this one keeps its slashing right until governance revokes it, which the registry refuses while it has computations assigned, five at the block (fix-revoke-open).
- Who acts for governance: a 3-of-5 Safe, 0x8b43b285, through the admin plugin 0xf21e2545 of the Aragon DAO 0x652a31c6 (gov-plugin to gov-owners).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; corrected the signed entry point to Lane A and added the policy, proposal and registry checks.
- 2026-12-28: naming a new manager leaves this one its right, so the action now also revokes it; both calls simulated (#6124). MEDIUM kept.
- 2026-12-28: step 7: names the Safe that acts for governance (#6194).
