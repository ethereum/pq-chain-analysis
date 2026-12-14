---
id: bridge-e55fade7-signer-key
format: 2
title: Idle bridge pays redeems on its one stored signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the signer key pays the 0.57 ETH held out; the fix is the owner withdrawing it to a new deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe55fade7825ad88581507c51c9f1b33827aae5e8"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe55fade7825ad88581507c51c9f1b33827aae5e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5510f178a57c4f4b456d747cdbfcd0a5b1b5473b"
value:
  usd: 886
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the funds through the owner and move users to a bridge checking post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 112
  has: return hash.recover(signature) == signer;
  says: the recovered address is compared with the signer and nothing else is asked
  for:
  - what
  - evidence-1
  - justification
- id: pick
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 44
  has: signers[signerId],
  says: the signer is read from the stored array
  for:
  - what
  - evidence-1
- id: rotate
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  lines:
  - 22
  - 24
  has: function setSigners(address[] memory _signers) public onlyOwner {
  says: the owner replaces the signer array
  for:
  - justification
  - notes
- id: owner
  call: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  fn: owner()(address)
  is: '0x5510f178A57C4f4B456d747CdbfcD0A5b1b5473b'
  says: the owner is this address
  for:
  - action
  - justification
  - evidence-3
- id: ownercode
  code: '0x5510f178a57c4f4b456d747cdbfcd0a5b1b5473b'
  is: contract
  says: the owner is a contract account, not a zero or dead address
  for:
  - notes
- id: signer0
  call: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x418b993B7d17B45937EF4F69A06A3433CD30b5cE'
  says: the first stored signer
  for:
  - what
  - notes
- id: signercode
  code: '0x418b993b7d17b45937ef4f69a06a3433cd30b5ce'
  is: empty
  says: the signer is a plain account today
  for:
  - notes
- id: idle-eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  is: '572794596000000000'
  says: the bridge holds 0.572794596 ETH at the pinned block
  for:
  - what
  - evidence-2
  - notes
- id: idle-eth-15m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  at: 15000000
  is: '572794596000000000'
  says: 'the same balance at block 15,000,000: no ETH has moved in or out since'
  for:
  - notes
- id: pay
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 51
  has: transferETH(msg.sender, scaledAmount);
  says: redeem pays the caller the amount the voucher names
  for:
  - what
  - evidence-2
  - whose
- id: sweep
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 121
  has: function withdraw(uint256 amount, ERC20 token) public onlyOwner {
  says: the owner can withdraw the held funds, the way out toward a new deployment
  for:
  - action
  - justification
- id: signer-count
  storage: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  slot: '0x1'
  is: 1
  says: the signers array (slot 1, per the verified storage layout) holds one address
  for:
  - what
  - evidence-1
- id: no-proxy
  storage: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem compares the recovered signer with signers[signerId]; the array holds one address; the owner can withdraw funds; no proxy or upgrade"
  claims: "8c28865984ada1a4e1378af7501a5cb5c8d4bf7bc0532c8dad7756b923eb4cc9"
related: []
---

## What happens

The bridge holds 0.57 ETH and a token, untouched for months. redeem pays the caller once the one stored signer signs the redeem voucher with ECDSA. Forging the signer key drains the bridge.

## Evidence

- [validSignature](https://etherscan.io/address/0xe55fade7825ad88581507c51c9f1b33827aae5e8#code) recovers the signature and compares it with the stored signer, and nothing else is asked.
- [redeem](https://etherscan.io/address/0xe55fade7825ad88581507c51c9f1b33827aae5e8#code) then pays the caller the voucher's amount in ETH or tokens.
- The [owner](https://etherscan.io/address/0x5510f178A57C4f4B456d747CdbfcD0A5b1b5473b#code) can withdraw the held funds toward a new deployment.

## Reviewer notes

### Mechanism

redeem (contracts/Bridge.sol 26-56) is open to any caller: it requires an unexpired, unused redeemId and a signature over (sender, amount, token, expiry, redeemId, this address) that recovers to signers[signerId] (44, 112), then pays msg.sender the scaled amount in ETH (51) or tokens (53). The voucher's sender field is the caller, so a forged signer key names the attacker as recipient. setSigners (22-24) is onlyOwner and replaces the array; at the block it holds one signer, 0x418b993b, a plain account. The owner 0x5510f178 is a contract account and can withdraw the held funds (121-125), the way out toward a new deployment. At block 26,600,000 the bridge holds 0.5728 ETH, unchanged since block 15,000,000, and no calls in 90 days. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment the owner moves the funds and users to.

### Checks

- eth_getCode at block 26,600,000: 6,733 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x5510f178a57c4f4b456d747cdbfcd0a5b1b5473b
- Sourcify/Blockscout for 0xe55fade7825ad88581507c51c9f1b33827aae5e8: verified, name Bridge
- value at block 26,600,000: 0.57 ETH + 1 priced token = $886
- Holds 0.5728 ETH at block 26,600,000, unchanged since block 15,000,000; no calls in 90 days.
- setSigners installs other ECDSA keys; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 against verified source; read the signer array's length and backed immutability with checks.
