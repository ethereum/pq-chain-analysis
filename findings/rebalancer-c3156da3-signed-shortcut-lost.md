---
id: rebalancer-c3156da3-signed-shortcut-lost
format: 2
title: tUSDC vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  name: Rebalancer
  project: thesauros
  code: verified
  code_url: https://etherscan.io/address/0x048c31d6ed2e4f04adadb4f61116ae3971ec7547#code
  proxy_of: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc7a782f99b55b41afce64b562691e49c4a3c9e37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: recover
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: if (block.timestamp > deadline) {
  says: the signer's deadline is permit's guard before the signature check
  for:
  - what
- id: pause-dep
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: contracts/Rebalancer.sol
  line: 467
  has: whenNotPaused(Actions.Deposit)
  says: the deposit pause guards deposit validation
  for:
  - what
- id: pause-wd
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: contracts/Rebalancer.sol
  line: 494
  has: whenNotPaused(Actions.Withdraw)
  says: the withdraw pause guards withdraw validation
  for:
  - what
- id: approve-src
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
- id: init-dep
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: contracts/Rebalancer.sol
  line: 126
  has: _deposit(_msgSender(), address(this), minAssets_, minAssets_);
  says: initialize mints the first shares to the vault itself
  for:
  - evidence-3
- id: no1271
  bytecode: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  has: 1626ba7e
  absent: true
  says: the implementation never asks an account by ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  fn: symbol()(string)
  is: tUSDC
  says: the share's symbol is tUSDC
  for:
  - what
- id: name
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  fn: name()(string)
  is: Thesauros USDC Vault
  says: the vault names itself Thesauros USDC Vault on chain
  for:
  - project
- id: team
  source: '0x048c31d6ed2e4f04adadb4f61116ae3971ec7547'
  file: contracts/Rebalancer.sol
  line: 32
  has: thesauros.storage.Rebalancer
  says: the verified source names its storage after Thesauros
  for:
  - project
- id: supply
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the share supply is 1,000,000 base units
  for:
  - evidence-3
- id: self-bal
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  is: 1000000
  says: the vault itself holds the whole share supply
  for:
  - evidence-3
- id: permit-ok
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bba41d689b87bec330e8540f6a9a63a96b11d4545829561c69d6293b79f3c1f734ef96fac1bc4eae2226f7928067f85c6e432b44a56ea8f94550e01d0f232e1b7'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a permit signed with test key 1 for its own address succeeds at the block
  for:
  - evidence-2
  - what
- id: permit-foreign
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bba41d689b87bec330e8540f6a9a63a96b11d4545829561c69d6293b79f3c1f734ef96fac1bc4eae2226f7928067f85c6e432b44a56ea8f94550e01d0f232e1b7'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x4b800e46000000000000000000000000031c9546f8d40377c0db871186df4324390fa402000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit whose signature does not recover the named holder is refused
  for:
  - evidence-2
- id: approve
  call: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: approve from any address returns true without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: admin-slot
  storage: '0xc3156da39eeea9de80f1d74b497c0e4a7030aae3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000c7a782f99b55b41afce64b562691e49c4a3c9e37'
  says: the proxy's admin is the ProxyAdmin 0xc7a782f9
  for:
  - notes
- id: admin-owner
  call: '0xc7a782f99b55b41afce64b562691e49c4a3c9e37'
  fn: owner()(address)
  is: '0xafa9ed53c33bbd8de300481ce150db3d35738f9d'
  says: the ProxyAdmin's owner
  for:
  - notes
- id: admin-owner-eoa
  code: '0xafa9ed53c33bbd8de300481ce150db3d35738f9d'
  is: empty
  says: the ProxyAdmin's owner has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c3156da3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Thesauros USDC Vault (tUSDC) proxy: permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live. The vault holds its own whole share
    supply from its initial deposit. Refuter agreed; after verification checks of the ProxyAdmin and its owner were
    added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:64-65); test permit succeeds at the block, pauses cover only deposit/withdraw, approve stays open"
  claims: "c74521eb59be56d7c47db2a29cf48b1e6a09b8574860953e599c07aa6999b88d"
related: []
---

## What happens

The tUSDC vault share lets a holder approve a spender by ECDSA-signed permit or by direct approve; no pause covers permit and a valid one succeeds at the block, so the path is live. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x048c31d6ed2e4f04adadb4f61116ae3971ec7547#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [The vault](https://etherscan.io/address/0xc3156da39eeea9de80f1d74b497c0e4a7030aae3#code) at the block: a valid test permit succeeds, a foreign one reverts, and approve returns true.
- [At the block](https://etherscan.io/token/0xc3156da39eeea9de80f1d74b497c0e4a7030aae3#balances) the vault itself holds all 1,000,000 base units of its shares, from its initial deposit; no other holder has any.

## Reviewer notes

### Mechanism

The address is a transparent proxy of Rebalancer, an ERC-4626 USDC vault whose share is an OpenZeppelin ERC20Permit. permit (ERC20PermitUpgradeable.sol lines 47-70) checks the signer's deadline, recovers the EIP-712 digest with ECDSA.recover (line 64), requires the result to equal the holder (line 65) and sets the allowance. Rebalancer's pauses apply to deposit and withdraw only (lines 467, 494); permit has no other guard. A permit signed with test key 1 succeeds in a call at the block; one naming another holder reverts with ERC2612InvalidSigner. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance without a signature. Under EIP-8151 the recovery returns no address for an account with real code, so only its permits stop. initialize deposits the minimum assets for address(this) (line 126); at the block totalSupply and the vault's own balance are both 1,000,000, so no outside holder relies on permit yet. The ProxyAdmin's owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's runtime code holds neither 1626ba7e nor 20c13b0b, and permit has no code-size branch.
- Ruled out: a closed path: the only guard is the signer's deadline; the pause flags cover deposit and withdraw, not permit, and a valid permit succeeds at the block.
- Ruled out: an unused implementation filed instead of the proxy: this row is the proxy users call; its supply and domain are its own.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery; no other function here recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
