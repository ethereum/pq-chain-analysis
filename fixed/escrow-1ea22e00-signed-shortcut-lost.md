---
id: escrow-1ea22e00-signed-shortcut-lost
format: 2
title: Escrow's signed instant refund stops if a party's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a sender or receiver moves to real code; the refund after the timelock then still returns
  the funds.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ea22e0064e343ce6e318f490816000080c892df'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x1ea22e0064e343ce6e318f490816000080c892df#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 41
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that both parties must sign an instant refund before either account takes real code; the timed
  refund stays open.
evidence_level: source
checks:
- id: sig-sender
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 419
  - 422
  has: address senderSigner = ECDSA.recover(digest, senderSignature); if (senderSigner != sender) { revert InvalidSignature();
    }
  says: instantRefund recovers the sender's signature with ECDSA and requires the escrow's stored sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-receiver
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 424
  - 427
  has: address receiverSigner = ECDSA.recover(digest, receiverSignature); if (receiverSigner != escrow.receiver)
    { revert InvalidSignature(); }
  says: instantRefund recovers the receiver's signature with ECDSA and requires the escrow's stored receiver
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ir-pays
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 429
  - 433
  has: transfer(escrow.amount, escrow.asset, sender);
  says: a valid instant refund pays the whole escrow back to its sender
  for:
  - what
- id: refund
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 339
  - 356
  has: if (timelock > block.number) { revert TimelockNotExpired(timelock); }
  says: 'refund() takes no signature and no caller check: once the timelock block is reached anyone can call it,
    and it pays the escrow to its sender'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-pays
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  line: 356
  has: transfer(escrow.amount, asset, sender);
  says: refund() pays the escrow amount to the stored sender
  for:
  - what
- id: release
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 263
  - 298
  has: if (hashlock != sha256(abi.encodePacked(preimage))) {
  says: release() pays the receiver on the hashlock's preimage before the timelock, with no signature
  for:
  - what
- id: pull
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 168
  - 173
  has: IERC20(asset).safeTransferFrom( msg.sender, address(this), adjustedAmount );
  says: create() pulls the escrowed tokens from the sender who creates the escrow
  for:
  - whose
- id: exit
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: project/contracts/Escrow.sol
  lines:
  - 614
  - 615
  has: '(bool success, ) = to.call{value: amount}("");'
  says: ETH is paid with a call that forwards all gas, not a 2,300-gas transfer
  for:
  - notes
- id: ecdsa
  source: '0x1ea22e0064e343ce6e318f490816000080c892df'
  file: utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's ECDSA.recover calls the precompile with no fixed gas and has no ERC-1271 branch
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ea22e0064e343ce6e318f490816000080c892df'
  is: 40956630
  says: the escrow holds 40.956630 USDC, the sum of the five open escrows
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ea22e0064e343ce6e318f490816000080c892df'
  is: 0
  says: the escrow holds no ETH
  for:
  - notes
- id: escrow-1
  call: '0x1ea22e0064e343ce6e318f490816000080c892df'
  fn: escrows(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0x6a9016eb4ad452aeedaedf8ff30984a51c9922d25c67e7dc13a64010a00f4677'
  is:
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - '0x41983c55f123e848d1498dab6d174332f39fed07'
  - 25096778
  - 3537748
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: escrow 1 of 5 is still open (status 0) with its timelock before the block; together the five hold 3.54 USDC
    of the 40.96
  for:
  - evidence-2
  - whose
- id: escrow-2
  call: '0x1ea22e0064e343ce6e318f490816000080c892df'
  fn: escrows(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0x159a6c9087fae20c056e109faeabc9e5cd626ce691171334787496b82b0c73ef'
  is:
  - '0xcea2c37c292a7e8667e9ada94b44d163610f4ace'
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - 25222944
  - 4000000
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: escrow 2 of 5 is still open (status 0) with its timelock before the block; together the five hold 4.00 USDC
    of the 40.96
  for:
  - evidence-2
  - whose
- id: escrow-3
  call: '0x1ea22e0064e343ce6e318f490816000080c892df'
  fn: escrows(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0xefed055867506dcc7619694bedd375405830c2a7849b908a6677494b0e5bf6f2'
  is:
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - '0x0952d78ba7cad605f74dd4631718f6d5a96e26ac'
  - 25255324
  - 11079710
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: escrow 3 of 5 is still open (status 0) with its timelock before the block; together the five hold 11.08
    USDC of the 40.96
  for:
  - evidence-2
  - whose
- id: escrow-4
  call: '0x1ea22e0064e343ce6e318f490816000080c892df'
  fn: escrows(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0xa93db63cdd98c86b5eb2572c1ca30506eeb454561adb3fbc916994af8d815b31'
  is:
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - '0x0952d78ba7cad605f74dd4631718f6d5a96e26ac'
  - 25255494
  - 11657446
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: escrow 4 of 5 is still open (status 0) with its timelock before the block; together the five hold 11.66
    USDC of the 40.96
  for:
  - evidence-2
  - whose
- id: escrow-5
  call: '0x1ea22e0064e343ce6e318f490816000080c892df'
  fn: escrows(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0xad4125ab09b12eb6c1af50dc524eb0c77adf8f841cc3f9dfb3ec3441a2c86e0b'
  is:
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - '0x0952d78ba7cad605f74dd4631718f6d5a96e26ac'
  - 25255824
  - 10681726
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: escrow 5 of 5 is still open (status 0) with its timelock before the block; together the five hold 10.68
    USDC of the 40.96
  for:
  - evidence-2
  - whose
- id: ir-tx
  tx: '0x967675f7ac5ef007014e232355bcab00e2339a0e0482bbc575c79e00a0c75104'
  to: '0x1ea22e0064e343ce6e318f490816000080c892df'
  ok: true
  says: its latest known instant refund (block 25,540,896) succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ea22e00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Escrow: instantRefund needs ECDSA signatures from both the stored sender and receiver (no ERC-1271),
    so the early refund fails once either takes real code; refund() pays the sender after the timelock with no signature,
    the same funds by a direct call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. The 40.96 USDC held is
    the sum of five open escrows, all past their timelock. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantRefund recovers both signatures with ECDSA.recover only (Escrow.sol:419-427); refund (339-357) is unsigned after the timelock, and all five open escrows (sum 40956630) are past it."
  claims: "a9bb1253c501eace635301ad2e053248aaf405834abbdaa3b8e0f2578aa85100"
related: []
---

## What happens

This escrow holds tokens for swaps: the receiver claims with a secret, and after a timelock anyone can refund the sender. An earlier refund needs ECDSA signatures from both sender and receiver. If either account takes real code, that refund fails; an EIP-7702 delegation keeps signing.

## Evidence

- [instantRefund](https://etherscan.io/address/0x1ea22e0064e343ce6e318f490816000080c892df#code) recovers both signatures with ECDSA and requires the escrow's stored sender and receiver.
- [refund](https://etherscan.io/address/0x1ea22e0064e343ce6e318f490816000080c892df#code) needs no signature once the timelock passes; the five open escrows, all 40.96 USDC held, are past it.
- [Its latest known instant refund](https://etherscan.io/tx/0x967675f7ac5ef007014e232355bcab00e2339a0e0482bbc575c79e00a0c75104) succeeded.

## Reviewer notes

### Mechanism

instantRefund (lines 396-434) hashes (hashlock, sender, receiver) as EIP-712, recovers both signatures with OpenZeppelin ECDSA.recover, requires them to equal the escrow's stored sender and receiver, marks it Refunded and pays the amount to the sender. refund (339-357) takes no signature and checks no caller: once block.number reaches the timelock anyone can call it, and it pays the stored sender. release (263-299) pays the receiver on the sha256 preimage before the timelock. transfer (599-620) forwards all gas for ETH and calls the token's transfer for ERC-20, so an account with real code can still be paid. The contract has no owner and no upgrade path. At the block, five USDC escrows are open, all past their timelock; their amounts sum to the 40.956630 USDC it holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: instantRefund uses ECDSA.recover only (lines 419-427), and OpenZeppelin's recover has no code branch.
- Ruled out: PQ-15 (signature rechecked later): both signatures are checked in the same call that uses them, and the timed refund returns the same funds to the sender.
- Ruled out: PQ-16 (funds locked): refund() pays the sender after the timelock with no signature, and release() pays the receiver on the preimage; nothing stays locked.
- Ruled out: a fixed gas amount or a 2,300-gas exit: ECDSA.recover calls the precompile with all gas (line 148), and ETH is paid with a call that forwards all gas (line 615).
- Ruled out: unused implementation: the address is not a proxy and is called directly (its latest known instant refund is checked); the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
