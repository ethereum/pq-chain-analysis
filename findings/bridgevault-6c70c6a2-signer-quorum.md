---
id: bridgevault-6c70c6a2-signer-quorum
format: 2
title: BridgeVault pays redeems on three of four signers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: "Forged signer keys redeem the locked tokens; the owner can hand signing to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b"
  name: "BridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5"
value:
  usd: 100957
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: recover
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 97
  has: address recovered = ECDSA.recover(message, signatures[i]);
  says: redeem recovers each signature with ECDSA
  for:
  - action
  - what
  - evidence-1
  - justification
- id: match
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 99
  has: if (recovered == signers[j] && !usedSignatures[j]) {
  says: a recovery counts only when it is a stored signer not yet counted
  for:
  - what
  - evidence-1
- id: threshold
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 117
  has: require(validSignatures >= k, 'Invalid or insufficient valid signatures');
  says: redeem requires k valid signer signatures
  for:
  - what
  - evidence-1
- id: k
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: k()(uint256)
  args: []
  is: '3'
  says: the threshold k is three signatures
  for:
  - what
  - evidence-1
  - justification
- id: pay
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 122
  has: IERC20(tokenContract).safeTransfer(recipient, redeemableAmount);
  says: a valid redeem pays the recipient from the vault
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 73
  has: IERC20(tokenContract).safeTransferFrom(msg.sender, address(this), amount);
  says: lock pulls the users' tokens into the vault
  for:
  - what
  - whose
- id: paused
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: add
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 199
  - 204
  has: function addSigner(address newSigner) external onlyOwner {
  says: the owner adds a signer
  for:
  - evidence-3
  - notes
- id: setk
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 240
  - 244
  has: function setThreshold(uint _k) external onlyOwner {
  says: the owner sets the threshold k
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: owner()(address)
  args: []
  is: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  says: the vault's owner is 0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5
  for:
  - evidence-3
  - notes
- id: mindelay
  call: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  fn: getMinDelay()(uint256)
  args: []
  is: '172800'
  says: the owner is a timelock with a two-day minimum delay
  for:
  - evidence-3
  - notes
- id: no-proxy
  storage: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
  - justification
- id: fees-only
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 184
  has: 'uint amount = fees[token];'
  says: 'withdrawFees pays each token''s booked fees, not its balance'
  for: [justification, notes]
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_bridgevault_6c70c6a2 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
- id: tl-order
  call: "0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5"
  data: "0x01d5062a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb"
  is: "0x"
  at: 26738500
  says: "0xdb1a35b0 can schedule a call in the timelock"
  for: [evidence-3, notes]
- id: tl-run
  call: "0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb"]
  is: true
  at: 26738500
  says: "the same account may run it once the wait is over"
  for: [evidence-3, notes]
- id: tl-keys
  call: "0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 26738500
  says: "that account is a Safe that needs one signature"
  for: [evidence-3, notes]
- id: tl-owners
  call: "0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb"
  fn: "getOwners()(address[])"
  is: ["0x675ebdc155e89c31229b0c7af38d8d355e61f50d"]
  at: 26738500
  says: "its owner"
  for: [evidence-3, notes]
- id: tl-owner-1
  code: "0x675ebdc155e89c31229b0c7af38d8d355e61f50d"
  is: empty
  at: 26738500
  says: "this owner is a plain key"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers k stored signers' ECDSA signatures, three of four, and pays the recipient; no upgrade, timelock owner sets signers"
  claims: "64f2ada06cee313aed0ea6bb2484668b5df579abaa6f86ff1f49aba4705110b5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem needs three of four stored ECDSA signers (97-117); my own fork run also paid out the vault's WETH, booked fees aside, by the timelock owner's one-time-signer route, so MEDIUM holds."
  claims: "8f7a7467f709f69f309090cfbe765e037c4521a768d3cf741911bdf849de5020"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Count holds: mindelay 172,800 s, tl-order, tl-run, tl-keys (1 of 1) and tl-owner-1 (plain key) back one key plus two days; Evidence 3 says so; MEDIUM stands; the diff is only the added lines."
  claims: "e77b3fe9a03b289c8fac240de1634cbc5b8a2a2efb66e4819f78eabf76c80647"
related: []
---

## What happens

BridgeVault holds tokens users lock to bridge out and pays a redeem when three of its four stored signers sign it, each signature recovered with ECDSA. A quantum attacker who derives three signer keys can redeem the vault's tokens to any address.

## Evidence

- [redeem](https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code) recovers each signature with ECDSA and needs k stored signers, three at the block.
- It then pays the recipient from the [vault](https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code), less the redeem fee.
- The [vault](https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b) has no upgrade; its owner, a timelock one key can use after two days, can only add or remove ECDSA signers and set k.

## Reviewer notes

### Mechanism

redeem (BridgeVault.sol 77-125) builds an eth-signed hash of amount, recipient, burn id, token and chain id, recovers each signature with ECDSA.recover (97), counts a stored signer once (99), requires k (117), marks the burn id executed and pays the recipient less the fee (122). paused() is false at the block. The owner, timelock 0x99d3cf6a (172,800 s), whose proposer and executor is a 1-of-1 Safe, can add and remove signers and set k, all ECDSA. Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the timelock owner can, after its two-day delay, hand its ownership, and with it addSigner, removeSigner and setThreshold, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: the four signers are replaced by three addresses nobody holds a key for, and the users' WETH, DAI, USDC and WBTC are paid out, the booked fees left, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused. Users have no withdrawal without signatures.

### Checks

- eth_getCode at block 26,600,000: 7,996 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5
- Sourcify/Blockscout for 0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b: verified, name BridgeVault
- value at block 26,600,000: 0.00 ETH + 4 priced tokens = $100,957
- Ruled out: another guard on redeem besides paused, the burn id and the signatures.
- Project left empty: no check names the team.
- Who can use the timelock 0x99d3cf6a, at block 26,738,500: the one owner key of Safe 0xdb1a35b0 orders any call, and two days later the same Safe runs the call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543 against verified source; tied the action to its checks.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
- 2026-12-31: who can start the timelock, with checks (#209).
