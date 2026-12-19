---
id: spltokenswap-eae57ce9-rotate-signer-before-migrating
format: 2
title: SplTokenSwap owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; transferOwnership can then install a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  name: SplTokenSwap
  code: verified
  code_url: https://etherscan.io/address/0xeae57ce9cc1984f202e15e038b964bb8bdf7229a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x067d382e61c06cea2815069d9d97fd3ee5df2361'
value:
  usd: 46
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key without real code before the owner's account takes real code, then re-sign pending
  withdrawals.
evidence_level: source
checks:
- id: rec-erc20
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 835
  has: address signer = ECDSA.recover(hash, signature);
  says: withdrawErc20 recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp-erc20
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 836
  has: require(signer == this.owner(), "Invalid signature");
  says: withdrawErc20 requires the recovered address to be the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-eth
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 849
  has: address signer = ECDSA.recover(hash, signature);
  says: withdrawEth recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp-eth
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 850
  has: require(signer == this.owner(), "Invalid signature");
  says: withdrawEth requires the recovered address to be the stored owner
  for:
  - action
  - evidence-1
  - what
- id: msg-recipient
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 833
  has: bytes32 message = keccak256(abi.encodePacked("withdrawErc20", this, address(token), recipient, amount, nonce));
  says: the owner signs the token, recipient, amount and nonce of each withdrawal
  for:
  - what
- id: oz-ecrecover
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 775
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with no fixed gas amount
  for:
  - what
- id: no1271
  bytecode: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the bridge's code
  for:
  - evidence-1
  - what
- id: no1271l
  bytecode: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the bridge's code
  for:
  - evidence-1
  - what
- id: xfer-own
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 90
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand over ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xfer-set
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 93
  has: _owner = newOwner;
  says: transferOwnership stores the new owner, which then signs withdrawals
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 70
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner checks the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  fn: owner()(address)
  is: '0x067d382e61c06cea2815069d9d97fd3ee5df2361'
  says: the owner is 0x067d382e61c06cea2815069d9d97fd3ee5df2361
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x067d382e61c06cea2815069d9d97fd3ee5df2361'
  is: empty
  says: the owner is a plain account with no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x067d382e61c06cea2815069d9d97fd3ee5df2361'
  is: 174
  says: the owner's nonce is 174
  for:
  - evidence-2
- id: paused
  call: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - evidence-2
  - what
- id: swap-erc20
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 820
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: swapErc20 takes a user's tokens for a Solana recipient
  for:
  - whose
- id: swap-eth
  source: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  file: SplTokenSwap.sol
  line: 825
  has: function swapEth(string calldata recipient) external payable nonReentrant whenNotPaused {
  says: swapEth takes a user's ETH for a Solana recipient
  for:
  - whose
- id: dec-tx
  tx: '0xbfa468aadf234609a268f6dff9fa51d170671049f614f7e8d49ddc3baed58e1f'
  to: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  ok: false
  says: the withdrawal sent on 3 December 2025 failed
  for:
  - evidence-3
- id: dec-call
  call: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  data: '0x1606f887000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000aa701a478b2fbd923133df0c2ad54496fdbed88a0000000000000000000000000000000000000000000000000000000017d7840017061eecf5f25bbe7b364f38e56a6e9e2cdb8a0a025ff62916cef2694c438cdf00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041315cfa45be49296349e1fadb4139b6c0c488a7f9667e2d1e1555769a4c0583e7764a22f972d4bc1e48ec1f430fbf7aa6be67cbd5ce1ecbf4c45e8be6a2004a751b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa701a478b2fbd923133df0c2ad54496fdbed88a'
  at: 23930542
  reverts_with: 'SafeERC20: low-level call failed'
  says: sent again at the block before, it passes the owner check and fails in the USDT transfer
  for:
  - evidence-3
- id: dec-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  at: 23930542
  is: '0'
  says: the bridge held no USDT at that block
  for:
  - evidence-3
- id: dec-owner
  call: '0xeae57ce9cc1984f202e15e038b964bb8bdf7229a'
  fn: owner()(address)
  at: 23930542
  is: '0x067d382e61c06cea2815069d9d97fd3ee5df2361'
  says: the owner was the same account at that block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eae57ce9, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness. If the owner migrates unprepared, withdrawEth needs
    its ECDSA signature and the only other ETH exit, ownerWithdrawEth, pays the owner with a 2,300-gas transfer
    (msg.sender.transfer, line 874); no signature-free route moves the 0.0228 ETH (most of the $46). AGENTS.md (migration
    notice, 2,300-gas only exit, every other path needs its signature) and the ruling on a notice''s 2,300-gas exit
    to the holder make it funds-locked. Optionally add to What happen'
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SplTokenSwap: withdrawErc20/withdrawEth pay users only with an ECDSA signature of the stored
    owner (no ERC-1271); ownerWithdraw pays only the owner, so not the automation ruling; owner plain and live.
    LOW -> INFORMATIONAL PQ-17, whose users. Refuter agreed on all but impact; impact stays liveness: an owner whose
    account takes code can still call transferOwnership (caller-checked, no signature) to a plain key, which restores
    both signed withdrawals, so the 2,300-gas exit is not the only way out.'
related: []
---

## What happens

The bridge releases tokens and ETH to a recipient when its owner signs the withdrawal with ECDSA; anyone can submit it. If the owner's account takes real code, new and pending signed withdrawals fail until a new owner signs them; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawErc20](https://etherscan.io/address/0xeae57ce9cc1984f202e15e038b964bb8bdf7229a#code) and withdrawEth recover the signer with ECDSA and require the stored owner; the code never asks ERC-1271.
- [transferOwnership](https://etherscan.io/address/0xeae57ce9cc1984f202e15e038b964bb8bdf7229a#code) lets the owner, a plain account with nonce 174, hand over ownership by a direct call; not paused.
- [The last signed withdrawal found](https://etherscan.io/tx/0xbfa468aadf234609a268f6dff9fa51d170671049f614f7e8d49ddc3baed58e1f), on 3 December 2025, passed the owner check and failed for lack of USDT.

## Reviewer notes

### Mechanism

withdrawErc20 (lines 832-844) and withdrawEth (846-858) are open to any caller. Each hashes the action, this contract, the token, the recipient, the amount and a nonce (833, 847), recovers the signer with OpenZeppelin ECDSA.recover (Solidity ecrecover with no fixed gas amount, 775) and requires it to equal this.owner() (836, 850), then marks the nonce used and pays the recipient (token safeTransfer, or ETH by transfer). The owner is a standard Ownable: transferOwnership (90-94, onlyOwner, a msg.sender check at 70) installs a new owner by a direct call. Under EIP-8151 an owner whose account has real code stops recovering, so every signed withdrawal, including ones signed before the move, reverts until a new owner signs again. At the block the owner is 0x067d...2361, a plain account with nonce 174, and the bridge is not paused. The last signed withdrawal found (tx 0xbfa4...8e1f, block 23,930,543) passed the signature check and reverted in the USDT transfer, as the bridge held no USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: ownerWithdrawErc20 and ownerWithdrawEth (868-876) pay only the owner itself, not a chosen recipient, so the signed withdrawal is not an automation of an open owner function.
- Ruled out: a signature another party relied on (bridge release): the owner can re-sign a pending release after handing over ownership, and migrating adds nothing it cannot already refuse; a notice, not a rated finding.
- Ruled out: a fixed gas budget: ECDSA.recover uses Solidity ecrecover with no fixed gas amount; the dossier lists no replays.
- Ruled out: locked funds: withdrawEth and ownerWithdrawEth pay ETH by a 2,300-gas transfer, but transferOwnership to a plain account first lets the new owner sign or withdraw, so impact stays liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
