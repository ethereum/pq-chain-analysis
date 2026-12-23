---
id: luckydropv2-70e548d1-rotate-signer-before-migrating
format: 2
title: LuckyDrop stops creating red packets if its backend key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the backend account moves to real code, and the owner can install a new backend key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  name: LuckyDropV2
  code: verified
  code_url: https://etherscan.io/address/0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30#code
  proxy_of: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  copies: 1
  upgradeable: 'yes'
  admin: '0x35c08039cd4d6094340e22612c159dc25bfc0951'
value:
  usd: 13
  whose: users
  basis: held
activity: {}
impact: liveness
action: Install a new backend key with setBackend before moving the backend account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 115
  - 121
  has: return digest.recover(signature);
  says: _verify recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp1
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 155
  - 156
  has: if (_verify(structHash, signature) != backend) revert LuckyDropError(1006);
  says: createRedPacket reverts unless the recovered signer is the stored backend
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 219
  - 220
  has: if (_verify(structHash, signature) != backend) revert LuckyDropError(1006);
  says: createNativeRedPacket reverts unless the recovered signer is the stored backend
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 321
  - 324
  has: function setBackend(address _backend) external onlyOwner { if (_backend == address(0)) revert LuckyDropError(5001);
    backend = _backend; }
  says: the owner can replace the backend key
  for:
  - action
  - evidence-2
  - justification
- id: claim
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 287
  - 294
  has: if (msg.sender != backend) revert LuckyDropError(2001); _claimRedPacket(redPacketId, user, amount);
  says: claims are paid out on a direct call from the backend
  for:
  - what
- id: refund
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  lines:
  - 386
  - 396
  has: '(bool success, ) = payable(sender).call{value: refundAmount}("");'
  says: what a packet still holds is refunded to the packet's sender
  for:
  - whose
- id: owner
  call: '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  fn: owner()(address)
  is: '0x35c08039cd4d6094340e22612c159dc25bfc0951'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x35c08039cd4d6094340e22612c159dc25bfc0951'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x35c08039cd4d6094340e22612c159dc25bfc0951'
  is: 10
  says: the owner has sent 10 transactions
  for:
  - notes
- id: backend
  call: '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  fn: backend()(address)
  is: '0x66f685359056bc6c3643d161e320c2dcc1167266'
  says: the stored backend key at the block
  for:
  - what
- id: backendcode
  code: '0x66f685359056bc6c3643d161e320c2dcc1167266'
  is: empty
  says: the backend has no code at the block
  for:
  - what
- id: backendnonce
  nonce: '0x66f685359056bc6c3643d161e320c2dcc1167266'
  is: 32
  says: the backend has sent 32 transactions
  for:
  - notes
- id: upgrade
  source: '0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30'
  file: project/contracts/LuckyDrop.sol
  line: 105
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the proxy
  for:
  - notes
- id: next
  call: '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  fn: nextRedPacketId()(uint256)
  is: 23
  says: 22 packets were created
  for:
  - notes
- id: pkt8
  call: '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  fn: getRedPacketInfo(uint256)(address,address,uint256,uint256,uint256,uint256,uint256,bool,uint256,uint8,string)
  args:
  - 8
  is:
  - '0x1948dafe0320f8ecb8f646eec65739a7d3b61d7f'
  - '0x0000000000000000000000000000000000000000'
  - 6000000000000000
  - 6000000000000000
  - 1
  - 0
  - 1770993167
  - false
  - 1771079567
  - 2
  - '4929144816'
  says: packet 8, an ETH packet, still holds 0.006 ETH for its sender and is not refunded
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  is: 6000000000000000
  says: the contract holds 0.006 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  is: 2000000
  says: the contract holds 2 USDC (6 decimals)
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x70e548d15d8f1b43d2f5da921c1fee2347762530'
  is: 700
  says: the contract holds 0.0007 USDT (6 decimals)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-70e548d1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LuckyDropV2 (UUPS proxy, implementation on OpenZeppelin 5.4.0 ECDSA.recover, no ERC-1271): a
    red packet is created only with an ECDSA signature from the stored backend, an account without code; the owner,
    an account without code that has sent transactions, replaces it with setBackend. Nothing closes the path (last
    packet in February 2026). INFORMATIONAL migration notice (PQ-17), re-rated from LOW. whose is users: the 0.006
    ETH and 2 USDC sit in unrefunded packets that refund to their senders. Author and refuter agree; no corrections
    by the reader.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp1/cmp2 (LuckyDrop.sol 115-121, 155, 219) and setter/owner/ownercode/ownernonce settle it; source has no pause or cap beyond deadline and nonce, so 'live' holds."
  claims: "3127527bd4e5fb9c21765c6ac5ac04dc4fc673c6a21527364884a63980bcae0b"
related: []
---

## What happens

LuckyDrop holds red packets of tokens or ETH that its backend pays out to claimers. A packet is created only with an ECDSA signature of the stored backend key. If the backend account moves to real code, no new packet can be created; an EIP-7702 delegation keeps working.

## Evidence

- [createRedPacket and createNativeRedPacket](https://etherscan.io/address/0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30#code) revert unless the ECDSA-recovered signer is the stored backend.
- [setBackend](https://etherscan.io/address/0x4ca7c75e1afe8bda2620bd9ebc50b28143e5dc30#code) lets the owner, an account without code, replace the backend key.

## Reviewer notes

### Mechanism

The proxy delegates to LuckyDrop (V2). createRedPacket (lines 123-190) and createNativeRedPacket (lines 192-252) hash the request with EIP-712, recover the signer with OpenZeppelin ECDSA.recover in _verify (lines 115-121) and revert unless it equals the stored backend (lines 155, 219). Their other guards are arguments of the caller (token, amount, group id, a deadline chosen by the backend) and a per-sender nonce; there is no pause or cap, so the path is live. setBackend (lines 321-324) is onlyOwner; the owner is an account without code at the block, with nonce 10. The backend is an account without code with nonce 32. Claims are direct calls from the backend (msg.sender check, lines 292, 301) and refunds go to the packet's sender (lines 386-396); neither recovers a signature. The contract is UUPS-upgradeable by the owner (line 105). nextRedPacketId is 23, so 22 packets were created. At the block it holds 0.006 ETH, 2 USDC and 0.0007 USDT; packet 8 still holds 0.006 ETH for its sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a backend with code: _verify calls ECDSA.recover only (lines 115-121).
- Ruled out: a direct path to create a packet without the backend's signature: both create functions require it (lines 155, 219); only an upgrade by the owner would add one.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: claims and refunds: they check msg.sender or send to the packet's sender and recover no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
