---
id: pandorummainperiphery-f823cafa-rotate-signer-before-migrating
format: 2
title: Pandorum bridge redemptions stop if its oracle key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner can replace the oracle
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf823cafaf38593f7ba23cd1503d9203603fe1247'
  name: PandorumMainPeriphery
  code: verified
  code_url: https://etherscan.io/address/0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770#code
  proxy_of: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  copies: 1
  upgradeable: 'yes'
  admin: '0x002df1763a83da4837dc1bb9a9c64203526316d4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new oracle key with setOracle before the current oracle's account moves to real code.
evidence_level: source
checks:
- id: redeem
  source: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  file: PandorumMainPeriphery.sol
  line: 399
  has: 'require(Signature.verify(_token, _user, _amount, _fee, _chainId, _hash, _deadline, oracle, _signature),
    "PandorumMainPeriphery: Bad signature");'
  says: redeemToken requires a signature from the stored oracle
  for:
  - evidence-1
  - what
- id: verify
  source: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  file: PandorumMainPeriphery.sol
  line: 279
  has: return recoverSigner(ethSignedMessageHash, _signature) == _signer;
  says: the recovered address must equal the oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  file: PandorumMainPeriphery.sol
  line: 284
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: mint
  source: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  file: PandorumMainPeriphery.sol
  line: 405
  has: IERC20(_token).mint(_user, _amount);
  says: a redemption of WZYX mints it to the user
  for:
  - what
- id: minter
  call: '0xdc540d5d2b6ca8fe0cfe8e975c944e0b4a9dab87'
  fn: minters(address)(bool)
  args:
  - '0xf823cafaf38593f7ba23cd1503d9203603fe1247'
  is: true
  says: the WZYX token lets this bridge mint
  for:
  - what
- id: setoracle
  source: '0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770'
  file: PandorumMainPeriphery.sol
  lines:
  - 471
  - 472
  has: function setOracle(address _oracle) public onlyOwner {
  says: the owner can replace the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle
  call: '0xf823cafaf38593f7ba23cd1503d9203603fe1247'
  fn: oracle()(address)
  is: '0x1205d5e353a80831b5e97e54f8c1c0d4afb27037'
  says: the oracle key set at the block
  for:
  - what
- id: oracle-eoa
  code: '0x1205d5e353a80831b5e97e54f8c1c0d4afb27037'
  is: empty
  says: the oracle has no code at the block
  for:
  - what
- id: owner
  call: '0xf823cafaf38593f7ba23cd1503d9203603fe1247'
  fn: owner()(address)
  is: '0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42'
  says: the owner that can call setOracle
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42'
  min: 19
  says: the owner is a key that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xf823cafaf38593f7ba23cd1503d9203603fe1247'
  fn: pause()(bool)
  is: false
  says: the bridge is not paused at the block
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
- who: r-f823cafa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Pandorum bridge proxy pays redemptions and mints WZYX only on the stored oracle''s
    ECDSA signature; the live owner can replace it with setOracle; not paused; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemToken (line 399) needs an ecrecover signature equal to the stored oracle, a keyless account; setOracle (471) lets the live owner key replace it; pause is false."
  claims: "4ed8633db904da56c2f1de313e6d3da8d9ba106121107d51627904d188f6d0f4"
related: []
---

## What happens

This bridge pays out a redemption, or mints WZYX, only when the stored oracle key signs it with ECDSA. If the oracle's account takes real code, every redemption fails until the owner sets a new oracle; an EIP-7702 delegation keeps working.

## Evidence

- [redeemToken](https://etherscan.io/address/0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770#code) requires an ECDSA signature that recovers to the stored oracle address.
- The [owner](https://etherscan.io/address/0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42), a key with no code, can replace the oracle with [setOracle](https://etherscan.io/address/0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770#code).

## Reviewer notes

### Mechanism

redeemToken (lines 388-426 of the implementation) is open while pause is false. It calls Signature.verify with the stored oracle (line 399), which hashes the transfer fields with the Ethereum signed-message prefix, recovers the signer with ecrecover (line 284) and compares it with oracle (line 279). There is no ERC-1271 branch. On success it mints WZYX to the user and to feeTo (line 405), or transfers a supported token held in the bridge (line 409). setOracle (lines 471-472) is onlyOwner. At block 26,438,999: oracle 0x1205d5e3...7037 is a key with no code (nonce 9); owner 0xdd94c144...fd42 is a key with no code (nonce 19); pause is false; WZYX's minters(this proxy) is true; the proxy holds no WETH and no WZYX.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: Signature.verify has none (lines 265-285).
- Ruled out: a fixed gas amount for the recovery: it is Solidity's built-in ecrecover, which forwards the gas it needs.
- Ruled out: a dormant path: pause() is false at the block, and the oracle is set.
- Ruled out: a direct path: no function mints WZYX or releases a deposit without the oracle's signature; the owner's migrate and migrateETH (lines 498-506) only send the bridge's balance to the migrator, which is the owner at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
