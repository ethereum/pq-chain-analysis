---
id: diamond-fbbc47e8-own-signature-only-exit
format: 2
title: Escrow depositors whose accounts take real code can no longer pay an agent
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the depositor moves to real code; the agent sends the claim and is paid, so it calls the wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0xfbbc47e86768fd896cc71b2b5717d0eae27f2152#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xe212d2db28d09eb7e6bff1e8f370e156d2d1fc7b'
value:
  usd: 10
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell depositors to let open deposits be claimed or refunded before moving their accounts to real code.
evidence_level: source
checks:
- id: route-claim
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xdc899a29'
  is: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  says: claimWithSignature runs the escrow facet's code
  for:
  - evidence-1
  - what
- id: route-refund
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x7249fbb6'
  is: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  says: refund runs the same facet's code
  for:
  - evidence-2
  - what
- id: agent-named
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 230
  - 239
  has: CLAIM_AUTH_TYPEHASH, transactionId, msg.sender, deadline, nonce, block.chainid
  says: the signed message names the sender of the call as the agent, so only that agent can send the claim
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 241
  - 242
  has: address signer = ECDSA.recover(digest, signature); require(signer == txData.sender, "Invalid signature");
  says: the recovered signer must be the depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pays-agent
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 309
  - 316
  has: IERC20(txData.token).safeTransfer(claimer, payoutAmount);
  says: the claim pays the agent that sent it
  for:
  - evidence-1
  - justification
  - what
- id: passes-sender
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  line: 254
  has: _finalizeClaim(transactionId, txData, msg.sender);
  says: the claimer that is paid is the sender of the call
  for:
  - evidence-1
  - justification
  - what
- id: claim-fee
  storage: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  slot: '0x797aa6e5e353a4c329529950a0c7896fea4c401147fe5d4cd29357d7278aaae1'
  is: '0'
  says: the claim fee rate is 0 at the block, so the claimer is paid the whole deposit
  for:
  - justification
  - what
- id: refund-sender
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  line: 263
  has: require(txData.sender == msg.sender, "Not sender");
  says: the depositor calls refund itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-expiry
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  line: 265
  has: require(block.timestamp >= txData.timeout, "Not expired");
  says: the refund opens when the deposit expires
  for:
  - action
  - evidence-2
  - what
- id: refund-pays
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 270
  - 276
  has: IERC20(txData.token).safeTransfer(txData.sender, txData.amount);
  says: the refund returns the whole deposit to the depositor, in tokens or ETH
  for:
  - evidence-2
  - what
- id: one-day
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 88
  - 91
  has: timeoutDuration > 0 && timeoutDuration <= 1 days
  says: a deposit expires after at most one day
  for:
  - notes
- id: stake-lock
  source: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  file: contracts/diamond/facets/EscrowFacet.sol
  lines:
  - 288
  - 296
  has: LibStaking.recordClaim(
  says: the agent's stake is locked and the dispute window starts in the claim itself
  for:
  - notes
- id: no-1271
  bytecode: '0x9c0711739a9869a5fb89063211fb8a9d80f24d68'
  has: 1626ba7e
  absent: true
  says: the escrow facet holds no ERC-1271 selector
  for:
  - notes
- id: live
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: tier
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: tierParams(uint8)((uint256,uint256))
  args:
  - 0
  is:
  - 10000000
  - 0
  says: the lowest agent tier may claim deposits worth up to 10 USDT
  for:
  - what
- id: price
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: getUSDTAmount(address,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1000000000000000000
  is: 1804560002
  says: the price a deposit needs is available at the block
  for:
  - what
- id: open-eth
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: lockedBalances(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no ETH deposit is open at the block
  for:
  - notes
- id: open-usdt
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: lockedBalances(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: no USDT deposit is open at the block
  for:
  - notes
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  is: 10308461
  says: the contract holds 10.308461 USDT
  for:
  - whose
- id: stake
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: stakedBalances(address)(uint256)
  args:
  - '0x843e9951a2ed138edb21d6bdfef570d1b9dae308'
  is: 10308461
  says: one agent's stake is the same amount as the whole USDT balance
  for:
  - whose
- id: unstake
  source: '0x6415bd8a3b27e76e74241afd1d5c34c6e24d0533'
  file: contracts/diamond/facets/StakingFacet.sol
  lines:
  - 140
  - 145
  has: IERC20(s.stakingToken).safeTransfer( msg.sender,
  says: an agent takes its free stake back by a direct call
  for:
  - whose
- id: claim-tx
  tx: '0x84be0dd4fa2ec9247971451999eb95d80a5e56314c1b9ae4114afdbb423e47d9'
  to: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  ok: true
  says: an agent's claim on this contract succeeded
  for:
  - evidence-3
- id: claim-log
  logs: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  topic: '0x3ac447c79110a47b73cbf4a9880a9cffc1f2e3f5a5f2148e8d36c605dfd9a9a1'
  from: 25842149
  to: 25842149
  has: 000000000000000000000000843e9951a2ed138edb21d6bdfef570d1b9dae308000000000000000000000000b6be4333c04bd7b700132a6d64bc30cd34bf9371
  says: the claim records the agent 0x843e and a different account, 0xb6be, as the depositor
  for:
  - evidence-3
- id: route-cut
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0xfee67b337ba846abd3ec1abb336cf5fb642aa1e8'
  says: diamondCut, which replaces functions, is still routed
  for:
  - upgradeable
- id: cut-owner
  source: '0xfee67b337ba846abd3ec1abb336cf5fb642aa1e8'
  file: contracts/diamond/facets/DiamondCutFacet.sol
  lines:
  - 23
  - 26
  has: LibDiamond.enforceIsContractOwner(); LibDiamond.diamondCut(_diamondCut, _init, _calldata);
  says: the owner can add, replace or remove functions
  for:
  - upgradeable
- id: owner-gate
  source: '0xfee67b337ba846abd3ec1abb336cf5fb642aa1e8'
  file: contracts/diamond/libraries/LibDiamond.sol
  lines:
  - 90
  - 95
  has: msg.sender == diamondStorage().contractOwner
  says: the gate admits the stored owner
  for:
  - upgradeable
- id: owner
  call: '0xfbbc47e86768fd896cc71b2b5717d0eae27f2152'
  fn: owner()(address)
  is: '0xe212d2db28d09eb7e6bff1e8f370e156d2d1fc7b'
  says: the owner at the block
  for:
  - upgradeable
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbbc47e8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An escrow diamond: a depositor signs, the agent named in the signature claims the deposit, and the
    depositor loses that payment path once its account has real code: PQ-16, INFORMATIONAL, liveness, no-vouch;
    an expired deposit comes back by a direct refund. The census''s third-party does not hold: the agent is paid
    in the same call. The refuter agreed. Mine: the card now says the path is open, and the notes that it is idle.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. An escrow diamond: a depositor signs, the agent named in the signature claims the deposit, and the depositor loses that payment path once its account h"
  claims: "ab97b5cc52961804fdf4d8e773ed7b3269036605612c6437743ecdaeec896602"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the agent sends claimWithSignature and is paid the deposit less the fee, so it can call the depositor's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: claimWithSignature recovers the depositor and pays the sender-agent, who can call the depositor's wallet first; refund stays direct; checks ok on node"
  claims: "2e4b29f9b579b88a5f6a03163c810cc5f4ab83a71ec72e1822955f967e28ff7c"
related: []
---

## What happens

This escrow pays a deposit to an agent when the agent submits the depositor's ECDSA signature. The agent sends the claim and is paid the deposit less the fee, so it can call the depositor's wallet first. The depositor gets the deposit back by a direct call once it expires. The path is open.

## Evidence

- [claimWithSignature](https://etherscan.io/address/0x9c0711739a9869a5fb89063211fb8a9d80f24d68#code) requires the recovered signer to be the depositor and pays the sender of the call.
- [refund](https://etherscan.io/address/0x9c0711739a9869a5fb89063211fb8a9d80f24d68#code) needs no signature: the depositor calls it after the deposit expires.
- In [this claim](https://etherscan.io/tx/0x84be0dd4fa2ec9247971451999eb95d80a5e56314c1b9ae4114afdbb423e47d9) an agent collected another account's ETH deposit.

## Reviewer notes

### Mechanism

The address is an ERC-2535 diamond that delegates each function to a facet. claimWithSignature (EscrowFacet, lines 212-255) loads the deposit, builds an EIP-712 digest that names msg.sender as the agent, recovers the signer with ECDSA.recover and requires it to equal the deposit's sender (lines 241-242). _finalizeClaim then records the claim against the agent's stake and pays the agent (lines 281-335). Under EIP-8151 the recovery returns nothing for a depositor with real code, and ECDSA.recover reverts. An EIP-7702 delegation keeps recovering. No other function pays an agent from a deposit. The claimer sends the call and is paid the deposit (the claim fee is 0 at the block; checks pays-agent, passes-sender, claim-fee); under the owner's sender ruling it can call the depositor's wallet first, whose code vouches: covered by the amended EIP-8151. refund (lines 258-277) returns an expired deposit to its depositor by a direct call; a deposit lasts at most one day. Path state at the block: open. The contract is not paused, prices are read from a live oracle, and the lowest agent tier may claim up to 10 USDT; an agent needs free stake worth 103% of the deposit, which any account can add. No ETH or USDT deposit is open at the block, so the path is idle. The owner can change the facets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for depositors with code: claimWithSignature has none (lines 212-255) and the facet holds no isValidSignature selector.
- Ruled out: a direct call for the same act: no routed function lets a depositor release a deposit to an agent; refund only returns it to the depositor.
- Ruled out: the depositor sending the claim itself: the digest names the sender as the agent and the sender is paid, so a depositor can only claim its own deposit back to itself.
- Covered by the amended text: the claimer sends claimWithSignature and is paid the deposit (checks pays-agent, passes-sender, claim-fee), so it can call the depositor's wallet first.
- Ruled out: a signature relied on earlier and checked later: the contract checks the signature once, in the call that pays the agent. The agent's stake is locked and the depositor's dispute window starts in that same call, so the code expects the agent to be paid first. The contract records no delivery before the claim.
- Ruled out: a closed path: the pause is off, limits are set, and an agent claimed another account's deposit through the facet in use at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the agent sends and is paid the deposit, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
