---
id: campaign-ae01b474-rotate-signer-before-migrating
format: 2
title: Campaign's owner must add another operator key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if operator 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87 takes real code; as owner it can
  add a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  name: Campaign
  code: verified
  code_url: https://etherscan.io/address/0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0#code
  proxy_of: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  copies: 2
  family: f7c40786fa83a043c6f705b9296e52f7
  upgradeable: 'yes'
  admin: '0x26373dfb50f310fccfea747ec3d8b182086798e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new operator key with addOperator from owner 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87 before that
  account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  lines:
  - 609
  - 610
  has: address signer = getSignerAddress(ethSignedMessageHash, signature); return isOperator[signer] == 1;
  says: the recovered signer is accepted only if it is a stored operator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  line: 617
  has: return ECDSAUpgradeable.recover(messageHash, signature);
  says: the signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: paths
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  lines:
  - 327
  - 335
  has: function withdrawFundCampaign(
  says: withdrawFundCampaign calls verifySignatureAndUpdateNonce and reverts when it fails
  for:
  - what
- id: rotate
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  lines:
  - 139
  - 145
  has: function addOperator(address operatorAddress) external onlyOwner {
  says: addOperator, callable by the owner, sets isOperator for a new address to 1
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  lines:
  - 147
  - 153
  has: function removeOperator(address operatorAddress) external onlyOwner {
  says: removeOperator, callable by the owner, sets isOperator for an address to 0
  for:
  - evidence-2
- id: owner
  call: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  fn: owner()(address)
  is: '0xe2505932b91c08f0759fb59cfe47a0e9a681fa87'
  says: owner() returns 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isop
  call: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  fn: checkOperator(address)(uint8)
  args:
  - '0xe2505932b91c08f0759fb59cfe47a0e9a681fa87'
  is: 1
  says: checkOperator returns 1 for 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87
  for:
  - justification
  - what
- id: ownercode
  code: '0xe2505932b91c08f0759fb59cfe47a0e9a681fa87'
  is: empty
  says: 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87 has no code
  for:
  - what
- id: canadd
  call: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  fn: addOperator(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xe2505932b91c08f0759fb59cfe47a0e9a681fa87'
  is: ''
  says: a call of addOperator from 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87 does not revert
  for:
  - action
  - evidence-2
  - justification
- id: junk
  call: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  fn: withdrawFundCampaign(bytes,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0xb8d61dc88c4cb9e4590992a2e3a70bd75a187989'
  reverts_with: 'ECDSA: invalid signature'
  says: 'withdrawFundCampaign with a junk signature reverts with ''ECDSA: invalid signature'''
  for:
  - what
- id: no1271
  selector: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code has no isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: state
  storage: '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  slot: 160
  is: '0x0000000000000000000000000000000000000000000000050000000006000003'
  says: slot 160 holds 3 as next campaign id, 6 as next task id, 0 as share and 5 as nonce
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  is: 371512605043
  says: the address holds 371,512,605,043 wei
  for:
  - notes
- id: pepe
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  is: 0
  says: the address holds no PEPE
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae01b474db9788d2f4c0c180564ff28724ac8c9f'
  is: 0
  says: the address holds no USDT
  for:
  - notes
- id: padmin
  call: '0x26373dfb50f310fccfea747ec3d8b182086798e1'
  fn: owner()(address)
  is: '0x55066e19abdb8cb38f6a98a96186c0b657ce3295'
  says: owner() of the proxy admin returns 0x55066e19abdb8cb38f6a98a96186c0b657ce3295
  for:
  - notes
- id: claim
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  line: 457
  has: if (verifySignatureAndUpdateNonce(getMessageHash(msg.sender, data), signature) == false) {
  says: claimReward calls verifySignatureAndUpdateNonce on the caller's data and signature
  for:
  - what
- id: merge
  source: '0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0'
  file: contracts/Campaign.sol
  line: 374
  has: if (verifySignatureAndUpdateNonce(getMessageHash(msg.sender, data), signature) == false) {
  says: claimMergeReward calls verifySignatureAndUpdateNonce on the caller's data and signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae01b474, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''The path is live'' should state the dormancy: only five signed calls ever (nonce 5),
    the last in November 2023, though the owner could restart it; what-1: the reward paths (claimReward line 457,
    claimMergeReward line 374) are stated but no author check backs them; add source checks (the card was edited
    after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Campaign claims and withdrawals need one operator key; the owner can add
    or remove operators today; dormant with five signed calls ever. Refuter''s objections (dormancy; claim lines)
    were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b5f7ef0c662f3fb2c9e985d30dbb389d20ea12767c26f3090cb12474f6e35390"
related: []
---

## What happens

Campaign pays rewards and campaign withdrawals only on one ECDSA signature from a stored operator key. Only five signed calls ever passed; it is dormant. Owner 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87 is an operator and can restart it; its signatures fail once its account has real code.

## Evidence

- [verifySignatureAndUpdateNonce](https://etherscan.io/address/0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0#code) recovers the signer with ECDSA and accepts it only if it is a stored operator.
- [addOperator and removeOperator](https://etherscan.io/address/0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0#code) let the owner replace operator keys, and the owner can call them at the block.

## Reviewer notes

### Mechanism

The proxy runs Campaign at 0xbb057aeecd4d243e59397c1e2ecdbcfb96df31e0. claimReward (line 457), claimMergeReward (line 374) and withdrawFundCampaign (line 333) each call verifySignatureAndUpdateNonce, which bumps a global nonce, recovers one signer with OpenZeppelin ECDSA (line 617) and accepts it only if isOperator[signer] is 1 (line 610). One operator key is the fewest on every signed path. The owner 0xe2505932b91c08f0759fb59cfe47a0e9a681fa87, an account without code, is also an operator and was the address recovered in the study's traces; addOperator and removeOperator (lines 139-153) are onlyOwner, and a simulated addOperator from the owner succeeds at the block. onlyOwner checks msg.sender, so the owner can still rotate after its account takes real code. The ProxyAdmin 0x26373dfb50f310fccfea747ec3d8b182086798e1, owned by 0x55066e19abdb8cb38f6a98a96186c0b657ce3295, can also upgrade the code. Slot 160 packs three campaigns, six tasks, a zero fee share and a nonce of 5: five signed calls accepted in all. The address holds 371,512,605,043 wei; campaigns 0 and 2 paid in PEPE and USDT, whose balances here are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector and verifySignatureAndUpdateNonce asks only ECDSA (lines 601-618).
- Ruled out: a junk signature passing: OpenZeppelin recover reverts with 'ECDSA: invalid signature' and isOperator of the zero address is 0.
- Ruled out: a direct path without a signature: claimReward, claimMergeReward and withdrawFundCampaign all require the operator signature, and no owner sweep exists in the source.
- Ruled out: a rechecked signature (rated): each signature binds the global nonce and is used in the same call, so any later signed call voids it; the operator can reissue it.
- Ruled out: a fault breaking with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA; no replay is listed for this family.
- Ruled out: a contract relying on an isValidSignature answer from here: the dossier lists no dependents, and the contract has no isValidSignature function.
- Ruled out: another copy: the family has 2 addresses; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
