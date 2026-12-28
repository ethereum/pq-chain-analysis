---
id: zagrosbridgegateway-d4c3e452-relayer-signatures
format: 2
title: Paused Zagros gateway unlocks tokens on two relayers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Two forged relayer keys take the tokens once unpaused; an owner contract with a post-quantum check can prevent it.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25"
  name: "ZagrosBridgeGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x00000005668becb40d7eaafdae73ed6347932d49"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Hand ownership to a contract that checks a post-quantum signature and approves a one-time signer for each payout.
evidence_level: source
checks:
- id: recover
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 300
  has: address signer = ECDSA.recover(digest, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 302
  has: 'require(isRelayer[signer], "Gecersiz imza: yetkisiz haberci");'
  says: the recovered address must be a registered relayer
  for:
  - what
  - evidence-1
- id: count
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 291
  has: require(_signatures.length >= requiredSignatures, "Yetersiz imza sayisi");
  says: a claim needs at least the required number of signatures
  for:
  - what
  - evidence-1
- id: required
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two relayer signatures are required
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 314
  has: IERC20(_token).safeTransfer(_recipient, _amount);
  says: a signed claim unlocks the token to the recipient; it is the contract's only transfer out
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 243
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: users lock tokens in the gateway
  for:
  - whose
  - evidence-2
- id: paused
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: paused()(bool)
  is: 'true'
  says: the gateway is paused at the block
  for:
  - action
  - what
  - evidence-2
  - notes
- id: unpause
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 206
  has: function unpause() external onlyOwner {
  says: the owner can unpause it
  for:
  - evidence-2
  - notes
- id: setter
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 169
  has: function setRelayer(address _relayer, bool _status) external onlyOwner {
  says: the owner registers relayers, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 34
  has: contract ZagrosBridgeGateway is ReentrancyGuard, Ownable, Pausable, EIP712 {
  says: the gateway inherits no upgrade mechanism
  for:
  - action
  - evidence-3
  - justification
- id: relayers
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: relayerCount()(uint256)
  is: '6'
  says: six relayers are registered at the block
  for:
  - notes
- id: ownerlive
  nonce: '0x00000005668becb40d7eaafdae73ed6347932d49'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: handover
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: transferOwnership(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0x00000005668becb40d7eaafdae73ed6347932d49'
  is: ''
  says: the owner can hand its role to a contract
  for:
  - justification
  - action
  - notes
- id: owner-key
  nonce: '0x00000005668becb40d7eaafdae73ed6347932d49'
  min: 1
  says: the owner has sent transactions, so its public key is known
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks hold: claimTokens (291-314) pays on 2-of-6 ECDSA relayer signatures, gateway paused but owner-unpausable, no upgrade, no other payout path; PQ-5 fits"
  claims: "823d2fcb1443eb5f681a192d1f78e1469b6c05551e8bd89cf89ebd4724610082"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 registered relayers' ECDSA sigs unlock tokens (291-314); paused, owner unpauses; about $1 matches PAXG 0.000277 x $3762.79 = $1.04 at block; one-time-signer route per #5330"
  claims: "e4408565d3bc3f709044258cc2fe6e99a2fb69614ce58c6b31390e1565f628e6"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM kept: the owner key moves to a contract with its own check; each payout unpauses and re-pauses in that contract's transaction, so the six listed relayers never act alone."
  claims: "b3e5c7a3d8d46eba30dc24be5093ab35aa5f8d5a255b7e07f4ed881bf6df81da"
related: []
---

## What happens

Users lock tokens in this gateway, and claimTokens unlocks them to a recipient when two registered relayers sign the claim with ECDSA. It is paused, and its owner can unpause it. A quantum attacker with two relayer keys could then unlock everything it holds, about $1 today.

## Evidence

- [claimTokens](https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code) recovers each signature with ECDSA and needs two registered relayers.
- It then [unlocks the token](https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code) to the recipient; the gateway is paused at the block, and the owner can unpause it.
- The [gateway](https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code) has no upgrade; setRelayer installs only other ECDSA keys.

## Reviewer notes

### Mechanism

claimTokens (ZagrosBridgeGateway.sol 275-317, whenNotPaused) requires a supported token, an unprocessed source hash and at least requiredSignatures (2) signatures (291), each recovered with OpenZeppelin ECDSA (300), ascending, a relayer (302) active past its activation delay; then it sends the token to the recipient (314). lockTokens takes users' tokens in (243). The gateway is paused, so the path is dormant; unpause (206), setRelayer (169) and setRequiredSignatures are onlyOwner, and no owner function moves locked tokens, so users get them back only through a signed claim once unpaused. Six relayers are registered, and the owner 0x00000005 is a live account (nonce 106). The contract inherits ReentrancyGuard, Ownable, Pausable and EIP712, with no upgrade. Rated MEDIUM (exposure rubric, step 3; the owner, 2026-12-26, #5330): no upgrade, but the owner can make the check unforgeable with a new contract.

The fix: the owner hands its role to a contract that first checks a post-quantum signature, then approves a made-up ECDSA signer for one payout and removes it. Nobody holds that signer's key. Run on a fork at block 26,700,000: it registered two made-up relayers and, a day later, unpaused, paid the whole balance out, paused and removed them. The present six relayers stay listed in that run, so between payouts only the pause keeps their forged keys out; the owner contract can take them off. The post-quantum check itself was run on paradoxbridgeeth-7dfb4c9d. It helps only while the owner still controls its key: 0x00000005 is a key-held account with 106 transactions, so its public key is known, and a forger who recovers it first takes the role.

### Checks

- onlyOwner functions (ZagrosBridgeGateway.sol 151-206): token, relayer and quorum setters, pause and unpause; none moves tokens
- eth_getCode at block 26,600,000: 14,288 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x00000005668becb40d7eaafdae73ed6347932d49
- Sourcify/Blockscout for 0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25: verified, name ZagrosBridgeGateway
- value at block 26,600,000: 0.00 ETH + 1 priced token = $1
- On a fork at block 26,700,000 the owner's and a stranger's calls moved nothing. With test keys as relayers past their activation delay, two signatures took the whole balance; one signature, unlisted keys, or a paused gateway were refused.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): relayer count and owner liveness read; MEDIUM kept, confirmed.
- 2026-12-26: read again for R1; MEDIUM kept by the owner's answer (#5330): the one-time-signer route is a fix. Exits, a signed payout and the route run on a fork.
- 2026-12-28: the notes say what keeps the present keys out once the fix is in place: the pause (#5908).
