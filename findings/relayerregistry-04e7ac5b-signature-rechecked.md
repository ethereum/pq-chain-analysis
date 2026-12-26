---
id: relayerregistry-04e7ac5b-signature-rechecked
format: 2
title: Late-delivery slashes fail for relayers whose receipt signer takes real code
status: confirmed
severity: MEDIUM
justification: "A relayer whose receipt signer has real code escapes the late-delivery slash; no update path, and nothing is locked."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-25
block: 26707600
contract:
  address: "0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c"
  name: "RelayerRegistry"
  project: ephemeral
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c#code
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
  txs_90d: 2
  last: 2026-12-15
impact: liveness
action: "Deploy a registry that records each receipt on chain when it is given, so a later slash needs no signature."
evidence_level: source
checks:
- id: slashlate-fn
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 181
  has: function slashLate(Receipt calldata rc, bytes calldata relayerSig) external {
  says: a claimant proves a broken receipt by submitting the relayer's signed Receipt
  for:
  - what
  - evidence-1
- id: slashlate-recover
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 184
  has: if (ECDSA.recover(hashReceipt(rc), relayerSig) != r.signer) revert BadReceipt();
  says: slashLate recovers the receipt signer and reverts unless it equals the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: signer-fixed
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 31
  has: address signer; // key that signs Receipts; fixed for the life of the registration
  says: the receipt signer is fixed for the life of the registration
  for:
  - what
  - evidence-2
  - justification
  - action
- id: register-fn
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 117
  has: function register(uint256 bond, address signer, bytes32 metaHash) external {
  says: the signer is set only when a relayer registers
  for:
  - what
  - evidence-2
  - justification
- id: slash-pay
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  lines:
  - 341
  - 349
  has: uint256 reward = (amount * params.get(RelayerParams.Param.CLAIMANT_REWARD_BPS)) / 10_000;
  says: a proven fault pays the claimant a reward and the rest to the bounty pool
  for:
  - what
  - evidence-3
  - justification
- id: slash-bond
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 346
  has: r.bond -= uint128(amount);
  says: the slash is taken from the relayer's bond
  for:
  - what
  - evidence-3
- id: relayer1
  call: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  fn: relayers(address)(uint128,uint64,bool,bool,address,bytes32)
  args: ["0x199734fee040ceb0853246d8f96713a5e93d1990"]
  is:
  - 1000000000000000000000000
  - 0
  - true
  - false
  - "0x199734fee040ceb0853246d8f96713a5e93d1990"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: relayer 1 holds 1,000,000 EPH and its receipt signer is 0x199734
  for:
  - what
  - evidence-3
- id: relayer2
  call: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  fn: relayers(address)(uint128,uint64,bool,bool,address,bytes32)
  args: ["0x4e89f34c8560c5a52b887b373bd0ba5b17fde128"]
  is:
  - 1000000000000000000000000
  - 0
  - true
  - false
  - "0x199734fee040ceb0853246d8f96713a5e93d1990"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: relayer 2 holds 1,000,000 EPH and the same receipt signer
  for:
  - evidence-3
- id: eph-balance
  call: '0xc1a5d2a623c44408553fe720570530e1710b9f46'
  fn: balanceOf(address)(uint256)
  args: ["0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c"]
  is: 2000000000000000000000000
  says: the registry holds 2,000,000 EPH of bonds
  for:
  - what
  - notes
- id: min-bond
  call: '0xec1933f83b859d63774e03b8cc768ce272fbb49e'
  fn: get(uint8)(uint256)
  args: ["0"]
  is: 1000000000000000000000000
  says: the minimum bond is 1,000,000 EPH
  for:
  - evidence-3
- id: slash-bps
  call: '0xec1933f83b859d63774e03b8cc768ce272fbb49e'
  fn: get(uint8)(uint256)
  args: ["4"]
  is: 200
  says: a liveness slash is 2% of the minimum bond
  for:
  - evidence-3
  - justification
- id: reward-bps
  call: '0xec1933f83b859d63774e03b8cc768ce272fbb49e'
  fn: get(uint8)(uint256)
  args: ["5"]
  is: 1000
  says: the claimant receives 10% of the slash
  for:
  - evidence-3
- id: unbond-delay
  call: '0xec1933f83b859d63774e03b8cc768ce272fbb49e'
  fn: get(uint8)(uint256)
  args: ["1"]
  is: 604800
  says: a relayer can withdraw its bond 7 days after requesting exit
  for:
  - what
  - justification
- id: claim-window
  call: '0xec1933f83b859d63774e03b8cc768ce272fbb49e'
  fn: get(uint8)(uint256)
  args: ["3"]
  is: 86400
  says: a late delivery can be proven for one day after relayBy
  for:
  - notes
- id: signer-code
  code: '0x199734fee040ceb0853246d8f96713a5e93d1990'
  is: delegation
  bytes: 23
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the receipt signer is an EIP-7702 delegated account at the block
  for:
  - what
  - evidence-3
  - notes
- id: signer-nonce
  nonce: '0x199734fee040ceb0853246d8f96713a5e93d1990'
  is: 7
  says: the signer account has sent transactions
  for:
  - notes
- id: no-setter
  selector: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  fn: setSigner(address)
  absent: true
  says: the registry has no function to replace a relayer's signer
  for:
  - action
  - justification
- id: no-upgrade
  storage: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the registry is not a proxy and cannot be upgraded
  for:
  - action
  - justification
- id: project
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 108
  has: 'EIP712("ephemeral RelayerRegistry", "1")'
  says: the verified source names the team ephemeral
  for:
  - project
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
- id: other-slash
  source: '0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c'
  file: src/RelayerRegistry.sol
  line: 264
  has: 'function slashCensored(bytes32 digest, address relayer) external {'
  says: a relayer challenged on chain can still be slashed without any signature
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: slashLate recovers a stored signer that no function replaces, so real code there voids the proof; the claimant and pool miss a bounty, nothing is locked. MEDIUM, like the other fraud-proof cards."
  claims: "af9956a5cced62712471a8bf3bfed3fb9335d3a0dc150c1a123bd0ed9a3e75e7"
related: []
---

## What happens

RelayerRegistry holds EPH bonds behind signed Receipts. If a relayer delivers late, anyone can prove it with its signed receipt and have part of its bond slashed. A receipt signer whose account takes real code recovers to nothing, so the proof fails and the relayer keeps that part.

## Evidence

- [RelayerRegistry](https://etherscan.io/address/0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c#code) slashLate recovers the Receipt signer with ECDSA.recover and reverts unless it equals the relayer's stored signer.
- [The registry](https://etherscan.io/address/0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c#code) fixes the signer for the life of the registration; register sets it once, and no function replaces it.
- [Two relayers](https://etherscan.io/address/0x04e7ac5b1ee207e8576d8446d38ea1dc1d25ef4c#code) hold 1,000,000 EPH each with signer 0x199734, an EIP-7702 delegation; a slash is 20,000 EPH, 2,000 to the claimant.

## Reviewer notes

### Mechanism

slashLate (RelayerRegistry.sol 181) is open to anyone. It recovers the signer of the Receipt the relayer signed with ECDSA.recover(hashReceipt(rc), relayerSig) (184) and reverts BadReceipt unless it equals r.signer; the library's recover reverts BadSignature when ecrecover returns nothing. It then requires the withdrawal to have run after relayBy + LATE_GRACE and within CLAIM_WINDOW (192-196), checks excusedAt, and calls _slashLiveness (341-349): it deducts 2% of MIN_BOND (20,000 EPH) from the relayer's bond, pays CLAIMANT_REWARD_BPS (10%, 2,000 EPH) to msg.sender and the rest to params.bountyPool(). The Receipt is the relayer's off-chain promise; the user who holds it relies on it, and the slash is the later on-chain check. If the receipt signer's account takes real code, ECDSA.recover reverts, the relayer escapes the slash and keeps its bond. register (117) sets signer once; no function changes it (no setSigner selector). The relayer can requestExit (143), wait UNBOND_DELAY (7 days) and withdrawBond (151) to delete its record and re-register with a new signer, but that is the relayer's own action and does not let a pending claim land. The registry is not a proxy. No ERC-1271 path.

### Checks

- Header facts from the scaffold at block 26,707,600: 13,289 bytes, verified, not a proxy, no owner, value 0 ETH + 0 priced tokens (EPH is not a priced token).
- Two relayers registered: 0x199734 and 0x4e89; each bond 1,000,000 EPH, signer 0x199734, registered true; the registry holds 2,000,000 EPH.
- Params: MIN_BOND 1,000,000 EPH, UNBOND_DELAY 7 days, LATE_GRACE 120s, CLAIM_WINDOW 1 day, LIVENESS_SLASH_BPS 200 (20,000 EPH), CLAIMANT_REWARD_BPS 1000 (2,000 EPH).
- The signer 0x199734 is an EIP-7702 delegation to 0x63c0 (still recovers under EIP-8151); it has nonce 7.
- Ruled out: ERC-1271: slashLate uses ECDSA.recover only (184).
- Ruled out: a setter or upgrade: no setSigner selector, no proxy.
- Ruled out: fixed gas: ECDSA.recover calls ecrecover with Solidity's forwarded gas.
- Activity: 2 calls in the 90 days to the block, last 2026-12-15 (the two registrations).
- Severity MEDIUM: the affected function dies for a signer with real code, but the bond is the relayer's own money and can be withdrawn after exit; nothing is locked.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26707600; found by the #5339 PQ-15 scan of code created in blocks 26,439,000 to 26,707,600.
- 2026-12-25: MEDIUM kept on confirmation (#5375). The claimant misses a reward of 2,000 EPH and the bounty pool 18,000; neither has money in the registry. slashCensored and the governance slash need no signature. The advice no longer asks for a signer setter: a relayer could use one to void its own receipts.
- 2026-12-26: #5638: at block 26,714,000 the two relayers still have 1,000,000 EPH each at stake; their one signer is still a delegation, which recovers.
