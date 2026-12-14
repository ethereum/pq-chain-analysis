---
id: bridge-5abcf7be-signer-key
format: 2
title: CON bridge pays claims on its trusted signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging a trusted signer drains the CON deposits; the fix is a new bridge the owner moves them to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x53da4af6c30487ddb30d3259aebf522af08d464c"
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
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 652
  has: address signedBy = _msgForSign.recover(_signature);
  says: claimTokens recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 653
  has: require(trustedSigner[signedBy] == true, "Signature check failed");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - what
  - evidence-1
- id: setter
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 680
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - justification
  - notes
  - action
- id: pay-token
  call: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  fn: CON_IERC20()(address)
  is: '0x4dd672e77c795844fe3a464ef8ef0faae617c8fb'
  says: The bridge pays out the CON token at 0x4dd672e77c795844fe3a464ef8ef0faae617c8fb
  for:
  - what
  - evidence-2
- id: no-inventory
  call: '0x4dd672e77c795844fe3a464ef8ef0faae617c8fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  is: 0
  says: The bridge holds none of CON at the block, so any _amount > 0 fails the balance gate
  for:
  - notes
- id: deposit-open
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  lines:
  - 589
  - 609
  has: token.safeTransferFrom(msg.sender, address(this), _amount);
  says: depositTokens has no owner gate and pulls CON from any caller who approved it into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: no-upgrade
  selector: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: owner-exit
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 684
  has: function withdraw(uint256 _amount) external onlyOwner
  says: the owner can pay any amount of the CON in the bridge to itself
  for:
  - justification
  - notes
- id: owner-trusted
  call: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  fn: trustedSigner(address)(bool)
  args:
  - '0x53da4af6c30487ddb30d3259aebf522af08d464c'
  is: true
  says: The owner is a trusted signer at the block
  for:
  - what
  - notes
- id: owner-eoa
  code: '0x53da4af6c30487ddb30d3259aebf522af08d464c'
  is: empty
  says: 'the owner, a trusted signer, has no code: an ECDSA key controls it'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: claimTokens (Bridge.sol 641-670) pays CON on a signer recovered by ECDSA (652) and trustedSigner (653); no ERC-1271, pause or deadline; lines and checks match; path dormant (0 CON), refillable."
  claims: "db77e38badfc8b54e0238cda60d34652de8965b2ff36ef3fa72c4e977291da60"
related: []
---

## What happens

The bridge holds CON deposits and pays claims on its stored trusted signer's ECDSA signature. It holds none now; anyone can deposit CON to refill it. The owner is one of the trusted signers. Forging a trusted signer drains whatever is deposited.

## Evidence

- [claimTokens](https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code) recovers the signature with ECDSA and requires a stored trusted signer.
- A valid claim [pays](https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code) the CON out to the claimant.
- [depositTokens](https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code) is open to anyone refilling the pool.

## Reviewer notes

### Mechanism

depositTokens (Bridge.sol 589-) is open to anyone and pulls CON into the bridge (609). claimTokens (641-) recovers the claim signature with ECDSA (652) and requires a stored trusted signer (653), then pays the CON out (670). setTrustedSigner (680) replaces the key. At block 26,600,000 the bridge holds no CON, so any claim for more than zero reverts at the balance check. The code is immutable: no proxy, no upgrade selector. The owner can also pay CON out of the pool to itself (withdraw, 684), so the fix is a new deployment the owner moves the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner acting.

### Checks

- eth_getCode at block 26,600,000: 5,662 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x53da4af6c30487ddb30d3259aebf522af08d464c
- Sourcify/Blockscout for 0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds no CON at block 26,600,000; tokens deposited later are exposed the same way.
- setTrustedSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
