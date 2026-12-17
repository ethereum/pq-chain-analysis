---
id: slnft-8fd2a943-signed-shortcut-lost
format: 2
title: SeaLife holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path by taking real code; direct transferFrom and approve still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  name: SLNFT
  code: verified
  code_url: https://etherscan.io/address/0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf71a18023969a3ab7c05453e27692b6fc1409c01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SeaLife holders whose accounts will take real code to call transferFrom, approve and setApprovalForAll
  directly.
evidence_level: source
checks:
- id: erc721
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  line: 226
  has: contract SLNFT is ContextMixin, ERC721Enumerable, NativeMetaTransaction, Ownable {
  says: SLNFT is an ERC-721 token contract
  for:
  - what
- id: recover
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 197
  - 213
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: verify recovers the meta-transaction signer with ecrecover and compares it with the user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-require
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 141
  - 157
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to recover the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-call
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 168
  - 171
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed call and the user address appended
  for:
  - what
- id: msg-sender
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 93
  - 113
  has: if (msg.sender == address(this)) {
  says: the sender is read from the last 20 bytes of calldata only when the contract calls itself
  for:
  - evidence-2
  - justification
  - what
- id: msg-sender-direct
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 109
  - 111
  has: sender = payable(msg.sender);
  says: any other caller is the sender itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: contracts/SeaLife.sol
  lines:
  - 417
  - 420
  has: return ContextMixin.msgSender();
  says: SLNFT takes its sender from this meta-transaction context for ERC-721 checks
  for:
  - evidence-2
  - justification
  - what
- id: transferfrom
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom authorises the sender that _msgSender() returns
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 114
  - 119
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve authorises the sender that _msgSender() returns
  for:
  - action
  - justification
  - what
- id: setapproval
  source: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 135
  - 140
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the sender that _msgSender() returns
  for:
  - action
- id: no-1271
  selector: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: selector-meta
  selector: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed entry point is present in the deployed code
  for:
  - what
- id: supply
  call: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: totalSupply()(uint256)
  is: '176'
  says: 176 tokens exist at the block
  for:
  - evidence-3
  - what
- id: sale
  call: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: saleActive()(bool)
  is: true
  says: the sale is active at the block
  for:
  - evidence-3
  - what
- id: meta-sim
  call: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2d0335ab00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0xa654a95659546e1211fc00510d54f7ef70f34ac15adf2150bea60aa2463f6cab'
  - '0x452433fe47a9f3b20f7562c324362f9ee2d242ca73ca2d57cb9fbe5d77496b37'
  - 28
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid signed meta-transaction executes at the block and relays the call
  for:
  - what
- id: direct-approve
  call: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  from: '0xF71A18023969A3AB7c05453E27692B6Fc1409C01'
  is: 0x
  says: the holder of token 0 approves an operator by a direct call with no signature
  for:
  - justification
  - what
- id: direct-transfer
  call: '0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xF71A18023969A3AB7c05453E27692B6Fc1409C01'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0xF71A18023969A3AB7c05453E27692B6Fc1409C01'
  is: 0x
  says: the holder of token 0 transfers it by a direct call with no signature
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8fd2a943, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SeaLife (SLNFT): executeMetaTransaction recovers the signer with ecrecover and requires it to
    equal the named user (SeaLife.sol 141-157, 197-213), while direct calls use msg.sender through ContextMixin.msgSender
    (93-113, 417-420); no ERC-1271 selector. Supply is 176 and the sale is active. Re-rated LOW to INFORMATIONAL
    (PQ-19): only the relayed path stops when a holder''s account takes real code; direct calls remain. Refuter
    agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: SeaLife executeMetaTransaction recovers the signer with ecrecover and requires it to equal the named user; direct approve and transferFrom act through msg.sender; no ERC-1271 selector is present and 176 tokens exist."
  claims: "367ac9208d52f97f3769eea2a0ff5a96cab809fbacf22437c65549ed40578715"
related: []
---

## What happens

SeaLife is an ERC-721 collection whose executeMetaTransaction runs a call for a user when an ECDSA signature recovers that user; a direct call works too. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working. The sale is active and 176 tokens exist.

## Evidence

- [verify](https://etherscan.io/address/0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5#code) recovers the signer with ECDSA and requires it to equal the user named in the call.
- [transferFrom](https://etherscan.io/address/0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5#code) authorises the sender from the meta-transaction context, so a direct call from the holder is accepted too.
- [The contract](https://etherscan.io/address/0x8fd2a943b681a80c5284e1eeb5a06b65e112f8e5#readContract) has 176 tokens in supply and its sale is active.

## Reviewer notes

### Mechanism

executeMetaTransaction (SeaLife.sol lines 141-175) builds a MetaTransaction from nonces[userAddress] and requires verify (lines 197-213), where signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). ecrecover is Solidity's builtin, called with all remaining gas; no fixed gas amount is set. It increments the nonce and calls address(this).call(abi.encodePacked(functionSignature, userAddress)). ContextMixin.msgSender (lines 94-113) returns the last 20 bytes of calldata when msg.sender == address(this) and msg.sender otherwise, and SLNFT overrides _msgSender() to it (lines 417-420). Inside the relayed call, approve (ERC721.sol lines 114-119), setApprovalForAll (135-140) and transferFrom (158, 183) therefore see userAddress; on a direct call they see the caller. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so verify returns false and executeMetaTransaction reverts; an EIP-7702 delegation still recovers. The code has no ERC-1271 check. At block 26,438,999 totalSupply() is 176 and saleActive() is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: no isValidSignature call in the verified source and neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a failure with nobody migrating: ecrecover is Solidity's builtin with all remaining gas, no fixed gas amount is set, and the relayer chooses the transaction gas limit.
- Ruled out: implementation code unused on its own: not a proxy, and at the block saleActive() is true and totalSupply() is 176.
- Ruled out: a second signed path: the only ecrecover in the verified source is in verify (SeaLife.sol lines 197-213).
- Ruled out: the direct path being closed to a holder: approve, setApprovalForAll and transferFrom authorise _msgSender(), which is msg.sender on a direct call (SeaLife.sol lines 94-113, 417-420), and direct approve and transferFrom from the owner of token 0 succeed at the block.
- Ruled out: a signature another party holds and re-checks later: the meta-transaction signature is checked in the same call that uses it, for the user it names.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
