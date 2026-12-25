---
id: pandorummainperiphery-f823cafa-signer-key
format: 2
title: "Bridge mints WZYX on one oracle key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints WZYX without limit; the proxy admin's owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf823cafaf38593f7ba23cd1503d9203603fe1247"
  name: "PandorumMainPeriphery"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf823cafaf38593f7ba23cd1503d9203603fe1247#code
  proxy_of: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x002df1763a83da4837dc1bb9a9c64203526316d4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum oracle signature."
evidence_level: source
checks:
- id: "redeem"
  source: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  file: "PandorumMainPeriphery.sol"
  line: 399
  has: "require(Signature.verify(_token, _user, _amount, _fee, _chainId, _hash, _deadline, oracle, _signature), \"PandorumMainPeriphery: Bad signature\");"
  says: "redeemToken requires a signature from the stored oracle"
  for: [evidence-1, what, notes]
- id: "verify"
  source: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  file: "PandorumMainPeriphery.sol"
  line: 279
  has: "return recoverSigner(ethSignedMessageHash, _signature) == _signer;"
  says: "the recovered address must equal the oracle"
  for: [evidence-1, what, justification, action, notes]
- id: "ecrecover"
  source: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  file: "PandorumMainPeriphery.sol"
  line: 284
  has: "return ecrecover(_ethSignedMessageHash, v, r, s);"
  says: "the signer is recovered with ecrecover only"
  for: [evidence-1, what, notes]
- id: "mint"
  source: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  file: "PandorumMainPeriphery.sol"
  line: 405
  has: "IERC20(_token).mint(_user, _amount);"
  says: "a redemption of WZYX mints it to the user"
  for: [what, notes]
- id: "minter"
  call: "0xdc540d5d2b6ca8fe0cfe8e975c944e0b4a9dab87"
  fn: "minters(address)(bool)"
  args: ["0xf823cafaf38593f7ba23cd1503d9203603fe1247"]
  is: true
  says: "the WZYX token lets this bridge mint"
  for: [what, notes]
- id: "setoracle"
  source: "0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  file: "PandorumMainPeriphery.sol"
  lines: [471, 472]
  has: "function setOracle(address _oracle) public onlyOwner {"
  says: "the owner can replace the oracle"
  for: [evidence-2, what, notes]
- id: "oracle"
  call: "0xf823cafaf38593f7ba23cd1503d9203603fe1247"
  fn: "oracle()(address)"
  is: "0x1205d5e353a80831b5e97e54f8c1c0d4afb27037"
  says: "the oracle key set at the block"
  for: [what, notes]
- id: "owner"
  call: "0xf823cafaf38593f7ba23cd1503d9203603fe1247"
  fn: "owner()(address)"
  is: "0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42"
  says: "the owner that can call setOracle"
  for: [evidence-2, notes]
- id: "owner-eoa"
  nonce: "0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42"
  min: 19
  says: "the owner is a key that has sent transactions"
  for: [evidence-2, notes]
- id: "paused"
  call: "0xf823cafaf38593f7ba23cd1503d9203603fe1247"
  fn: "pause()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xf823cafaf38593f7ba23cd1503d9203603fe1247"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000002df1763a83da4837dc1bb9a9c64203526316d4"
  says: "the proxy's admin contract is 0x002d…16d4"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x002df1763a83da4837dc1bb9a9c64203526316d4"
  fn: "owner()(address)"
  is: "0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42"
  says: "the admin contract's owner is 0xdd94…fd42"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x002df1763a83da4837dc1bb9a9c64203526316d4"
  data: "0x99a88ec4000000000000000000000000f823cafaf38593f7ba23cd1503d9203603fe12470000000000000000000000001bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  from: "0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xdd94…fd42 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x002df1763a83da4837dc1bb9a9c64203526316d4"
  data: "0x99a88ec4000000000000000000000000f823cafaf38593f7ba23cd1503d9203603fe12470000000000000000000000001bb3ba4eb8a0293e21b81fb426ef3eaac94e8770"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge mints WZYX on one oracle key's forgeable ECDSA signature."
  claims: "8d0c876b70e87bdf14c551a156a47eded70d05e0d18ac67344dc9fba14c1181d"
related:
- pandorummainperiphery-f823cafa-rotate-signer-before-migrating
---

## What happens

This bridge mints WZYX, or pays out a token it holds, when one stored oracle key signs the redemption with ECDSA. A quantum attacker who derives that key can mint any amount of WZYX to itself and dilute every holder.

## Evidence

- [redeemToken](https://etherscan.io/address/0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770#code) requires an ECDSA signature that recovers to the stored oracle address.
- The [owner](https://etherscan.io/address/0xdd94c144ba7ce74c7f0a6b52805ab0bb459efd42), a key with no code, can replace the oracle with [setOracle](https://etherscan.io/address/0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770#code).

## Reviewer notes

### Mechanism

redeemToken (388-426 of the implementation) calls Signature.verify with the stored oracle: ecrecover over the eth-signed hash of the transfer must return it. Then it mints WZYX to the user and a fee to feeTo, or transfers a supported token. setOracle is the owner's. The last redemption was in block 20,937,525. The signed path is live: the bridge is not paused and the oracle is set; redeemToken is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 3,608 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770
- EIP-1967 admin slot at block 26,700,000: 0x002df1763a83da4837dc1bb9a9c64203526316d4
- Sourcify for 0xf823cafaf38593f7ba23cd1503d9203603fe1247: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1bb3ba4eb8a0293e21b81fb426ef3eaac94e8770: verified, name PandorumMainPeriphery
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a sender check: redeemToken is open to any account.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
