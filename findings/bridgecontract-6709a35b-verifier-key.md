---
id: bridgecontract-6709a35b-verifier-key
format: 2
title: BridgeContract pays ETH deposits on its verifiers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging a verifier key drains the ETH deposits; the fix is a new bridge the owner or the keys move them to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6709a35b20211479849f70e19bc248481a448fa5"
  name: "BridgeContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6709a35b20211479849f70e19bc248481a448fa5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2680be10cd4b6f17948f581af732cd907bc111fa"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 829
  has: address signer = ECDSA.recover(hash, signature);
  says: withdrawEth recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 832
  has: require(isVerifier[signer], 'Invalid signature');
  says: the recovered address must be an address on the signer list it keeps
  for:
  - what
  - evidence-1
- id: setter
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 755
  has: function addVerifier
  says: addVerifier changes who may sign
  for:
  - justification
  - notes
  - action
- id: eth-payout
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 836
  has: recipient.transfer(amount);
  says: A withdrawal admitted by signature ends by paying the amount in ETH held by the bridge
  for:
  - what
  - evidence-2
- id: no-inventory
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6709a35b20211479849f70e19bc248481a448fa5'
  is: 0
  says: The bridge holds 0 ETH at the block, so any positive withdrawal reverts at the transfer
  for:
  - notes
- id: swap-open
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  lines:
  - 807
  - 808
  has: function swapEth(address recipient) external payable nonReentrant whenNotPaused {
  says: swapEth is public, has no owner gate and no cap, and takes ETH from any caller into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: no-upgrade
  selector: '0x6709a35b20211479849f70e19bc248481a448fa5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: owner-exit
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 872
  has: function ownerWithdrawEth(uint amount) external onlyOwner
  says: the owner can withdraw any amount of the bridge's ETH to itself
  for:
  - justification
  - notes
- id: unpaused
  call: '0x6709a35b20211479849f70e19bc248481a448fa5'
  fn: paused()(bool)
  is: false
  says: The bridge is not paused at the block
  for:
  - what
  - notes
- id: erc20-exit
  source: '0x6709a35b20211479849f70e19bc248481a448fa5'
  file: BridgeContractETH.sol
  line: 841
  has: function withdrawERC20(IERC20 token
  says: the same verifier signatures also release ERC-20 tokens
  for:
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEth/withdrawERC20 (829-862) pay on ECDSA.recover vs isVerifier; exits are only these and owner withdraws (867,872); lines match; dormant, 0 ETH, unpaused, no tokens held"
  claims: "dc7cddc43f34c89760d3d77399397907a62ee7d6dd661e02d1fd830fadb18e84"
related: []
---

## What happens

The bridge holds ETH deposits and pays withdrawals on a stored verifier's ECDSA signature. It holds none now; anyone can deposit ETH to refill it. Forging a verifier key drains whatever is deposited. The bridge is not paused.

## Evidence

- [withdrawEth](https://etherscan.io/address/0x6709a35b20211479849f70e19bc248481a448fa5#code) recovers the signature with ECDSA and requires a stored verifier.
- A valid withdrawal [transfers](https://etherscan.io/address/0x6709a35b20211479849f70e19bc248481a448fa5#code) the ETH to the recipient.
- [swapEth](https://etherscan.io/address/0x6709a35b20211479849f70e19bc248481a448fa5#code) is open to anyone refilling the pool.

## Reviewer notes

### Mechanism

swapEth (BridgeContract.sol 807) is open to anyone and pulls ETH into the bridge. withdrawEth (816-839) recovers the withdrawal signature with ECDSA (829) and requires a stored verifier (832), then transfers the ETH out (836). addVerifier (755) replaces keys. At block 26,600,000 the bridge holds no ETH, so every ETH payout reverts at the transfer; the same signatures also release ERC-20 tokens (withdrawERC20, 841), whose balances were not read. The code is immutable: no proxy, no upgrade selector. The owner can also withdraw any ETH or token to itself (ownerWithdrawEth, 872; ownerWithdrawErc20, 867), so the fix is a new deployment the owner or the verifiers move the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner or the verifiers acting.

### Checks

- eth_getCode at block 26,600,000: 15,665 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x2680be10cd4b6f17948f581af732cd907bc111fa
- Sourcify/Blockscout for 0x6709a35b20211479849f70e19bc248481a448fa5: verified, name BridgeContract
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds no ETH at block 26,600,000; ETH deposited later is exposed the same way.
- addVerifier installs other ECDSA keys; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
