---
id: tdhtreasuryv2-a177794e-rotate-signer-before-migrating
format: 2
title: Treasury stops buying NFTs if its oracle account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle account moves to real code, and the owner can name a new oracle
  with setOracle.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  name: TDHTreasuryV2
  code: verified
  code_url: https://etherscan.io/address/0xa177794ec01087fd6d15f0649272e3b1d6cde3b0#code
  copies: 3
  family: cca6d435f66db9104c59509c1c955ed3
  upgradeable: 'no'
  admin: '0x58d0baf04ca56398776343ae5f79bf1454a47083'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new oracle key with setOracle before moving the oracle account to real code.
evidence_level: source
checks:
- id: onlyoracle
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  line: 131
  has: if (msg.sender != oracle) revert Unauthorized();
  says: the purchase functions accept only the stored oracle as caller
  for:
  - what
- id: rec1
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  line: 301
  has: address signer = ECDSA.recover(digest, signature);
  says: executePurchase recovers the order signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp1
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  line: 303
  has: if (signer != oracle) revert InvalidSignature();
  says: the recovered address must be the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  lines:
  - 344
  - 346
  has: if (signer != oracle) revert InvalidSignature();
  says: executeDirectPurchase recovers with ECDSA and requires the stored oracle too
  for:
  - what
- id: zero
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is treated as an invalid signature, which recover turns into a revert
  for:
  - what
- id: setoracle
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  lines:
  - 361
  - 364
  has: function setOracle(address _oracle) external onlyOwner {
  says: the owner replaces the stored oracle
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  fn: owner()(address)
  is: '0x58d0baf04ca56398776343ae5f79bf1454a47083'
  says: the owner who can call setOracle
  for:
  - action
  - justification
  - what
- id: oracle
  call: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  fn: oracle()(address)
  is: '0x58d0baf04ca56398776343ae5f79bf1454a47083'
  says: the oracle is the same account as the owner
  for:
  - action
  - what
- id: ownercode
  code: '0x58d0baf04ca56398776343ae5f79bf1454a47083'
  is: empty
  says: the oracle and owner account has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  is: '0'
  says: the treasury holds no ETH
  for:
  - what
- id: nonce
  call: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  fn: nonce()(uint256)
  is: '0'
  says: the purchase nonce is 0
  for:
  - what
- id: nonceinc
  source: '0xa177794ec01087fd6d15f0649272e3b1d6cde3b0'
  file: src/TDHTreasuryV2.sol
  line: 307
  has: nonce++;
  says: each purchase increments the nonce, so nonce 0 means none has run
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a177794e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: TDHTreasuryV2''s purchase functions require a plain ECDSA signature from
    the oracle (no ERC-1271); the owner can replace it with setOracle.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executePurchase/executeDirectPurchase require ECDSA.recover == oracle (TDHTreasuryV2.sol:301-303, 344-346); owner can setOracle (361); oracle=owner, no code, paused false, nonce 0"
  claims: "6c70bcb9d632e3def90524687cddc6d45541d5fd5b9123b061dca7f2510e9a1c"
related: []
---

## What happens

This treasury buys NFTs only when its oracle sends the call and signs the order with ECDSA. If the oracle account, also the owner, moves to real code, its signature no longer recovers and purchases fail; an EIP-7702 delegation keeps working. It holds no ETH and has made no purchase.

## Evidence

- [executePurchase](https://etherscan.io/address/0xa177794ec01087fd6d15f0649272e3b1d6cde3b0#code) recovers the order signature with ECDSA and requires the oracle; the owner can replace it with setOracle.

## Reviewer notes

### Mechanism

executePurchase (lines 274-317) and executeDirectPurchase (lines 322-355) are onlyOracle (line 131: msg.sender must be the stored oracle), build an EIP-712 digest of the order, recover it with OpenZeppelin ECDSA.recover and revert unless the recovered address equals the stored oracle (lines 301-303, 344-346). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 142-144, 167), which is what EIP-8151 returns for an account with real code. setOracle (lines 361-366) is onlyOwner, a msg.sender check, so the owner can replace the oracle even after its own account takes real code. At the block the oracle and the owner are the same account, which has no code; the contract is not paused, holds 0 ETH and its nonce, incremented on each purchase, is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: both purchase functions use plain ECDSA.recover only (lines 301, 344).
- Ruled out: a gas amount fixed in the code: the recovery goes through Solidity's ecrecover with all gas.
- Ruled out: locked funds: withdrawETH (line 378) and withdrawNFT (line 386) are onlyOwner, checked on msg.sender, and need no signature.
- Ruled out: a path closed for good: paused() is false and the owner is a live account (nonce 7).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
