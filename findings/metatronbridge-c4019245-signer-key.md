---
id: metatronbridge-c4019245-signer-key
format: 2
title: MetatronBridge pays out tokens and ETH on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out the bridge's tokens and ETH; no upgrade, so the owner must move funds and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc40192456694344a3dae4c739f34d596f78d8e58"
  name: "MetatronBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc40192456694344a3dae4c739f34d596f78d8e58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9a8db93f25a2953bbe39b87f3d49782c43085791"
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the funds out with the owner's failsafe and coinRecovery and deploy a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 706
  has: address src = verifySignature(messageHash, signature);
  says: the signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 707
  has: 'require(signer == src, " claim: unauthorized");'
  says: the recovered address must be the stored signer
  for:
  - what
  - evidence-1
- id: paytoken
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 686
  has: token.safeTransfer(_user,amount);
  says: claimToken pays the token the caller names to the signed user and amount
  for:
  - what
  - evidence-2
  - justification
- id: payeth
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 698
  has: payable(_user).transfer(amount);
  says: coinClaim pays ETH to the signed user and amount
  for:
  - what
  - evidence-2
- id: fund
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 667
  has: function addToken(IERC20 token,uint _amount) public onlyOwner {
  says: the owner funds the bridge with tokens
  for:
  - whose
  - evidence-2
- id: setter
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 730
  has: function setSigner(address _signer)public onlyOwner{
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: failsafe
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 735
  has: function failsafe(IERC20 token,address user,uint amount)public onlyOwner{
  says: the owner can move tokens out without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 626
  has: contract MetatronBridge is Ownable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: tokendeposit
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 676
  has: function tokenDeposit(IERC20 token,uint _amount)public isLock isContractCheck(msg.sender) {
  says: anyone deposits tokens into the bridge
  for:
  - whose
- id: coindeposit
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 691
  has: function coinDeposit() public payable isLock isContractCheck(msg.sender) {
  says: anyone deposits ETH into the bridge
  for:
  - whose
- id: coinrecovery
  source: '0xc40192456694344a3dae4c739f34d596f78d8e58'
  file: MetatronBridge.sol
  line: 741
  has: function coinRecovery(address user,uint amount)public onlyOwner{
  says: the owner can move ETH out without a signature
  for:
  - evidence-3
  - action
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate recovers with ECDSA and requires the stored signer (706-707); claimToken/coinClaim pay any token or ETH (686/698); no upgrade, onlyOwner failsafe/coinRecovery (626)."
  claims: "d76fdb509b631d19317864cf8e7e6fea1b7f8072e9ec28280492e63e2dc4ba14"
related: []
---

## What happens

This bridge pays tokens or ETH to a user when one stored signer signs the user, amount and time with ECDSA; the token is whatever the caller names. A quantum attacker who derives the signer key can sign claims that pay out every token and all the ETH the bridge holds.

## Evidence

- [validate](https://etherscan.io/address/0xc40192456694344a3dae4c739f34d596f78d8e58#code) recovers the signature with ECDSA and requires the stored signer.
- [claimToken and coinClaim](https://etherscan.io/address/0xc40192456694344a3dae4c739f34d596f78d8e58#code) then pay the signed amount of a token or of ETH to the signed user.
- The [bridge](https://etherscan.io/address/0xc40192456694344a3dae4c739f34d596f78d8e58#code) has no upgrade; setSigner installs only another ECDSA key, failsafe moves tokens and coinRecovery moves ETH.

## Reviewer notes

### Mechanism

claimToken (MetatronBridge.sol 682-689) and coinClaim (695-701), any caller while not locked, hash user, amount and time and call validate (703-708): refuse a hash used before, recover with ECDSA (706), require signer (707). claimToken then transfers the token the caller passes (686); coinClaim sends ETH (698). The token is not in the signed message. The owner funds it through addToken (667), and anyone deposits through tokenDeposit (676) and coinDeposit (691); failsafe (735), coinRecovery (741) and setSigner (730) are onlyOwner; the contract inherits only Ownable. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner moving funds out and a new contract.

### Checks

- eth_getCode at block 26,600,000: 5,889 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x9a8db93f25a2953bbe39b87f3d49782c43085791
- Sourcify/Blockscout for 0xc40192456694344a3dae4c739f34d596f78d8e58: verified, name MetatronBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $1
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): whose corrected to mixed (public deposits), coinRecovery named for ETH; MEDIUM kept, confirmed.
