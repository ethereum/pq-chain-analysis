---
id: qgastoken-2952ccba-rotate-signer-before-migrating
format: 2
title: QGas minting stops if the owner's account moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2952ccba7ef0c9a11b4560fabda062499bbabf9f'
  name: QGasToken
  code: verified
  code_url: https://etherscan.io/address/0x96e27ac22592bdacfaa0f788530727d71bbd21fb#code
  proxy_of: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  copies: 2
  family: 426c1d30fef42b1dbba93d5b7fa5ed7f
  upgradeable: 'yes'
  admin: '0xff56c86b32de2eea96904c1ed57c4209e47c511b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: match
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  line: 971
  has: require(h.recover(signature) == owner(), "invalid signature");
  says: mint requires the signature to recover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: mintfn
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  lines:
  - 967
  - 974
  has: _mint(msg.sender, amount);
  says: mint credits the caller once the owner's signature matches
  for:
  - what
- id: ecrec
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  line: 863
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ECDSA through the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  line: 864
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts
  for:
  - what
- id: xfer
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  line: 179
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address
  for:
  - action
  - evidence-1
  - justification
- id: xferset
  source: '0x96e27ac22592bdacfaa0f788530727d71bbd21fb'
  file: QGasToken.sol
  line: 182
  has: _owner = newOwner;
  says: transferOwnership replaces the stored owner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x2952ccba7ef0c9a11b4560fabda062499bbabf9f'
  fn: owner()(address)
  is: '0xe46ada59c4ba9cc46499c34e3ef9612b6eea5d60'
  says: the owner whose signature mints
  for:
  - action
  - justification
  - what
- id: ownernocode
  code: '0xe46ada59c4ba9cc46499c34e3ef9612b6eea5d60'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - what
- id: active
  call: '0x2952ccba7ef0c9a11b4560fabda062499bbabf9f'
  fn: active()(bool)
  is: true
  says: minting is switched on
  for:
  - what
- id: supply
  call: '0x2952ccba7ef0c9a11b4560fabda062499bbabf9f'
  fn: totalSupply()(uint256)
  is: 337000000000
  says: 3,370 QGas (8 decimals) are in circulation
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
- who: r-2952ccba, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: QGasToken mints only on an ECDSA signature by owner(); the live owner can hand
    ownership to a new key with transferOwnership; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires recover(signature) == owner() (QGasToken.sol:971), owner 0xe46a... has no code, active() is true, and transferOwnership (lines 179-183) lets the owner rotate first."
  claims: "5bef0991b3dbc0a7a203a875437f93df516f34bccae1cf23892eb785d47a3d9e"
related: []
---

## What happens

This token mints QGas to a user only with an ECDSA signature that recovers to the owner, an account with no code. If the owner's account takes real code, mint signatures fail and minting stops; an EIP-7702 delegation keeps working. Minting is on and 3,370 QGas are in circulation.

## Evidence

- The [verified source](https://etherscan.io/address/0x96e27ac22592bdacfaa0f788530727d71bbd21fb#code) mints only when the signature recovers to owner(); transferOwnership replaces the owner.

## Reviewer notes

### Mechanism

The proxy delegates to QGasToken. mint(amount, qlcHash, signature) (lines 967-976) requires isActive, hashes amount, msg.sender, qlcHash and id with sha256, and requires ECDSA.recover(h, signature) == owner() (line 971); recover reverts when ecrecover returns zero (lines 863-864). Under EIP-8151 a signature by an owner whose account holds real code recovers nothing, so every mint reverts. The owner is set by transferOwnership (lines 179-183, onlyOwner by msg.sender), which an owner with code can still call directly. The same EOA owns the ProxyAdmin, which can also upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: mint has none (line 971).
- Ruled out: a mint path without a signature: _mint is called only in initialize (amount 0, line 952) and mint (line 974).
- Ruled out: the key being unset or already code: owner() is an EOA with nonce 28 and no code at the block.
- Ruled out: a lock: transferOwnership checks msg.sender only, so an owner that already moved to code can still hand ownership on; users burn without any signature.
- Ruled out: copies: the copy tables list no other address running this implementation; activity in the last 90 days was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
