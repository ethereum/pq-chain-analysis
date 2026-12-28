---
id: cancorerouter-14b1fa19-rotate-signer-before-migrating
format: 2
title: "Fillers lose delivered funds if two attestors' accounts take real code"
status: confirmed
severity: HIGH
justification: "Two attestors that take real code cost a filler its delivery; only a new set named by the owner beforehand prevents it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-25
block: 26707600
contract:
  address: "0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4"
  name: "CancoreRouter"
  project: cancore
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfd181635ae042bfc2a9db042282b69d1264dde4a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 17
  last: 2026-12-14
impact: funds-loss
unfixed: third-party
action: "Name a new attestor set, then wait until every intent signed under the old one has closed before its keys take real code."
evidence_level: source
checks:
- id: settle-fn
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 636
  has: function settle(Order calldata order, FillProof calldata proof, bytes[] calldata sigs) external nonReentrant {
  says: settle pays the filler once a fill proof carries enough attestor signatures
  for:
  - what
  - evidence-1
- id: settle-verify
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 660
  has: _verifyAttestations(hashFillProof(proof), proof.setId, sigs);
  says: settle checks the attestor signatures over the fill proof
  for:
  - what
  - evidence-1
  - justification
- id: settle-set-rule
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 659
  has: if (_sets[proof.setId].activeFrom >= order.createdAt + SET_DELAY) revert AttestorSetProposedAfterSigning();
  says: a set proposed after the intent was signed cannot settle it
  for:
  - what
  - evidence-2
  - justification
  - action
- id: settle-pay
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 669
  has: IERC20(order.inputToken).safeTransfer(repayTo, payout);
  says: settle pays the filler's chosen payout address
  for:
  - what
  - evidence-1
- id: refund-fn
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 710
  has: function refund(Order calldata order) external nonReentrant {
  says: after refundAfter a caller returns the input to the user
  for:
  - what
  - justification
- id: att-recover
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 297
  has: address signer = ECDSA.recover(digest, sigs[i]);
  says: each attestor signature is recovered with ECDSA; a signer with real code reverts
  for:
  - what
  - evidence-1
  - justification
- id: att-threshold
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 292
  has: if (sigs.length < s.threshold) revert InsufficientSignatures();
  says: settle needs at least threshold valid attestor signatures
  for:
  - what
  - evidence-2
- id: att-redundancy
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 310
  has: if (members.length < uint256(threshold) + 1) revert InsufficientRedundancy();
  says: a set always carries one more member than its threshold
  for:
  - evidence-2
  - notes
- id: set-delay
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 79
  has: uint64 public constant SET_DELAY = 72 hours;
  says: a proposed attestor set activates after 72 hours
  for:
  - justification
  - action
- id: propose
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 217
  has: function proposeAttestorSet(address[] calldata members, uint8 threshold) external onlyOwner {
  says: the owner can propose a new attestor set
  for:
  - action
  - justification
- id: revoke
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 262
  has: function revokeAttestor(address attestor) external onlyOwner {
  says: the owner can revoke an attestor immediately
  for:
  - action
  - notes
- id: get-set1
  call: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  fn: getAttestorSet(uint32)(address[],uint8,uint64,uint64)
  args: ["1"]
  is:
  - ["0x5ac8df64a106c57bd39b4e3b10414229cfb36f3d", "0x8b3d58542b21815d090b119afc5cd2035ebee710", "0xf3e1005fa597ddf805e0d7f56d259ba588ae5ea9"]
  - 2
  - 1796994887
  - 0
  says: set 1 has three attestors and threshold two
  for:
  - what
  - evidence-2
- id: current-set
  call: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  fn: currentSetId()(uint32)
  is: 1
  says: the live attestor set is set 1
  for:
  - evidence-2
  - notes
- id: set2-empty
  call: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  fn: getAttestorSet(uint32)(address[],uint8,uint64,uint64)
  args: ["2"]
  is:
  - []
  - 0
  - 0
  - 0
  says: no second attestor set has been proposed
  for:
  - notes
  - evidence-2
- id: min-threshold
  call: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  fn: MIN_THRESHOLD()(uint8)
  is: 2
  says: the threshold can never be lowered below two
  for:
  - notes
- id: owner
  call: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  fn: owner()(address)
  is: '0xfd181635ae042bfc2a9db042282b69d1264dde4a'
  says: the router owner is the Safe that can propose sets
  for:
  - evidence-3
  - notes
  - action
- id: safe-threshold
  call: '0xfd181635ae042bfc2a9db042282b69d1264dde4a'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a three-of-four Safe
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0xfd181635ae042bfc2a9db042282b69d1264dde4a'
  fn: getOwners()(address[])
  is: ["0x02e368de587bed0341c9f97344c184b7b738a85d", "0xda25430353a49a858dee9fa6e30335be86028b1a", "0x9ffd7bd381641feeae7166dab9d25c33f1664927", "0x64314efbf0e2a72db91104a784975b9964516958"]
  says: four owners hold the Safe
  for:
  - evidence-3
  - notes
- id: no-upgrade
  storage: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the router is not a proxy and has no upgrade
  for:
  - justification
  - action
- id: project
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/CancoreRouter.sol
  line: 18
  has: "@author Cancore Team"
  says: the verified source names the team Cancore Team
  for:
  - project
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code; only its own code can vouch
  for:
  - what
  - justification
- id: grace
  source: '0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4'
  file: project/contracts/lib/AttestorSet.sol
  line: 229
  has: uint64 retiredAt = activeFrom + GRACE;
  says: the old set goes on working for 28 hours after the new one starts
  for: [action, notes]
- id: attestor-1
  code: '0x5ac8df64a106c57bd39b4e3b10414229cfb36f3d'
  is: empty
  says: attestor 1 is a plain account at the block
  for: [what, notes]
- id: attestor-2
  code: '0x8b3d58542b21815d090b119afc5cd2035ebee710'
  is: empty
  says: attestor 2 is a plain account at the block
  for: [what, notes]
- id: attestor-3
  code: '0xf3e1005fa597ddf805e0d7f56d259ba588ae5ea9'
  is: empty
  says: attestor 3 is a plain account at the block
  for: [what, notes]
sources:
- who: "skylenet:T-01a2ad2a-3061-715f-9494-63063fdbffa3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three attestors with real code stop settle, and the refund leaves the filler unpaid. The owner Safe can prevent it by naming a new set first, so HIGH. No other card has these keys."
  claims: "be62e89b6b2dc03425eaa1d09e9ab2d611ba4838672a47eaa63d66e95081477d"
related: []
---

## What happens

A filler delivers an intent and settle pays it on k-of-n attestor signatures. If two of the three attestors' accounts take real code, their ECDSA signatures fail, settle reverts, and after the refund window the user takes the input back while the filler loses what it delivered.

## Evidence

- [CancoreRouter](https://etherscan.io/address/0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4#code) settle pays the filler on a fill proof signed by threshold attestors; ECDSA.recover reverts on a signer with real code.
- [AttestorSet](https://etherscan.io/address/0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4#code) set 1 has three attestors and threshold two; settle rejects any set proposed after the intent was signed.
- [The router](https://etherscan.io/address/0x14b1fa19ff8e9b966caa85ec72b8e522b611aed4) holds no priced tokens and had 17 calls in the 90 days to the block; its owner is a 3-of-4 Safe.

## Reviewer notes

### Mechanism

openFor (419) locks the user's input; fill (538) delivers on the destination chain under a ticket; settle (636) pays the filler's repayTo on a FillProof signed by at least threshold attestors of a set (AttestorSet._verifyAttestations, 289-301), each recovered with ECDSA.recover (297). settle rejects any set whose activeFrom is at or after order.createdAt + SET_DELAY (659), so a set proposed after the intent was signed cannot settle it (SET_DELAY 72 hours, AttestorSet.sol 79). Set 1 has three attestors and threshold 2 (getAttestorSet(1)); if two of the three accounts take real code, ECDSA.recover reverts for their signatures, only one valid attestor remains below threshold, and settle reverts for every intent created before any new set could be proposed. After refundAfter, refund (710) returns the input to the user; the filler who delivered loses its advance. The owner is a 3-of-4 Safe; proposeAttestorSet (217) and revokeAttestor (262) cannot fix an existing intent because a new set activates 72 hours later and is barred by line 659. No ERC-1271 path; the router is not a proxy. The amended EIP-8151 vouch does not help: only an attestor's own code can vouch, and the filler that sends settle cannot make an attestor's account run code.

### Checks

- Header facts from the scaffold at block 26,707,600: 22,120 bytes, verified, not a proxy, owner 0xfd18 (3-of-4 Safe with owners 0x02e3, 0xda25, 0x9ffd, 0x6431), value 0 ETH + 0 priced tokens.
- Set 1 members are EOAs with no code at the block; set 2 is empty; currentSetId 1; MIN_THRESHOLD 2.
- Ruled out: ERC-1271: _verifyAttestations calls ECDSA.recover only (297-300).
- Ruled out: owner replacement for existing intents: settle checks activeFrom against order.createdAt + SET_DELAY (659) and set 2 does not exist; revoke only removes a signer.
- Ruled out: alternative exit for the filler: refund (710) pays order.user only; there is no rescue.
- Activity: 17 calls in the 90 days to the block, last 2026-12-14.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26707600; found by the #5339 PQ-15 scan of code created in blocks 26,439,000 to 26,707,600.
- 2026-12-25: re-rated CRITICAL to HIGH on a second reading (#5375). The owner's Safe can prevent the loss with a setting: proposeAttestorSet starts a new set after 72 hours while the old one keeps settling its intents for 28 more. Its owners aren't the attestors (the owner's R4 and the lead's reading of key replacement, 2026-12-25). A set named after an intent was signed can't settle it, so it has to come first.
