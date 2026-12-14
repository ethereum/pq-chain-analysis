---
id: smartcontract-82ff7d6a-rotate-signer-before-migrating
format: 2
title: Shibuya Girls mint stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  name: SmartContract
  code: verified
  code_url: https://etherscan.io/address/0x82ff7d6ae0b04408558b91075761034ec35a2efd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x647f35113079d3e1a8b384bd2a358ef29ca66c60'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new signer key with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: sig
  source: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  file: contracts/SmartContract.sol
  line: 61
  has: require(verifySigner(msg.sender, _signature) == _signerAddress, "Direct mint is not allowed");
  says: mint requires the signature to recover the stored signer, for every caller
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  file: contracts/SmartContract.sol
  lines:
  - 74
  - 78
  has: return ECDSA.recover(_prefixedHash, _signature);
  says: verifySigner recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: setter
  source: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  file: contracts/SmartContract.sol
  lines:
  - 140
  - 142
  has: function setSignerAddress(address addr) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause
  source: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  file: contracts/SmartContract.sol
  lines:
  - 131
  - 133
  has: function pause(bool _state) external onlyOwner {
  says: the owner can pause or resume minting
  for:
  - what
- id: withdraw
  source: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  file: contracts/SmartContract.sol
  lines:
  - 135
  - 138
  has: payable(msg.sender).transfer(address(this).balance);
  says: mint proceeds go to the owner (and 5% to an advisor)
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: paused
  call: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: slot19
  storage: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  slot: 19
  is: '0x00000000000000000000236f922715d6ca84d56232abd1df938331da56340101'
  says: the stored signer is 0x236f922715d6ca84d56232abd1df938331da5634, beside the reserved and paused flags
  for:
  - what
- id: owner
  call: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  fn: owner()(address)
  is: '0x647f35113079d3e1a8b384bd2a358ef29ca66c60'
  says: the owner that can replace the key and resume minting
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x647f35113079d3e1a8b384bd2a358ef29ca66c60'
  is: 60
  says: the owner account has sent 60 transactions
  for:
  - evidence-2
  - justification
- id: minttx
  tx: '0xa960b2db57aaa6243cc4cd2de4c8a94ab87d140b1d7bab21ed76e9c5f0951742'
  to: '0x82ff7d6ae0b04408558b91075761034ec35a2efd'
  ok: true
  says: a signed mint call that succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-82ff7d6a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Shibuya Girls mint needs a signature from one stored signer, which
    the live owner can replace (setSignerAddress). Dormant: paused, owner can resume, 1,836 of 10,000. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires recovery to the stored signer, owner setSignerAddress; state stated: paused, live owner can resume"
  claims: "7c5d1da9e6a36a185d4339fead2aebc58eb444e7373dda0aeaa9f66701e0457c"
related: []
---

## What happens

This NFT sale mints only with a signature from one stored signer key; minting is paused at the block, and the owner can resume it. If the signer's account moves to real code, every mint is refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x82ff7d6ae0b04408558b91075761034ec35a2efd#code) requires every caller, the owner included, to bring a signature that recovers the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x82ff7d6ae0b04408558b91075761034ec35a2efd#code) lets the owner replace the signer key; the owner account has sent 60 transactions.
- [A signed mint](https://etherscan.io/tx/0xa960b2db57aaa6243cc4cd2de4c8a94ab87d140b1d7bab21ed76e9c5f0951742) in 2022 shows the path in use.

## Reviewer notes

### Mechanism

mint (lines 54-72) checks the pause flag, amounts and supply, then requires verifySigner(msg.sender, signature) == _signerAddress (line 61) for every caller, owner included. verifySigner (lines 74-78) hashes the caller's address with the personal-sign prefix and recovers it with OpenZeppelin ECDSA.recover, which reverts on a zero result. _signerAddress sits in slot 19 beside the reserved and paused flags; at the block it is 0x236f922715d6ca84d56232abd1df938331da5634 (an account with no code and nonce 0, a key that only signs off chain) and paused is true. setSignerAddress (lines 140-142) and pause (lines 131-133) are onlyOwner; the owner 0x647f35113079d3e1a8b384bd2a358ef29ca66c60 has no code and nonce 60. Under EIP-8151 the recovery returns nothing once the signer's account has real code, so mint reverts for everyone until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path without a signature: reserveSG (lines 43-52) is the only other mint and has run already (reserved is true, amountReserved 30); the owner also needs a signature in mint (line 61).
- Ruled out: an ERC-1271 path for a signer with code: verifySigner has none (lines 74-78).
- Ruled out: a rated issue: no fixed gas amount (the scanner records no gas constant) and the signature is checked once, when the minter submits it; nobody relies on it later.
- Ruled out: the recent calls: the 22 calls in 90 days the dossier lists are setApprovalForAll (selector 0xa22cb465) with no recoveries; the last recoveries the public table records are at block 14,211,697 (2022), all of the stored signer.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
