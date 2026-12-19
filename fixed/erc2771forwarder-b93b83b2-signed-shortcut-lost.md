---
id: erc2771forwarder-b93b83b2-signed-shortcut-lost
format: 2
title: Relayed staking calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses relaying; it can still call the staking contract
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  name: ERC2771Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that relayed requests stop once their account takes real code; a direct call to the staking contract
  still works.
evidence_level: source
checks:
- id: recover
  source: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  lines:
  - 219
  - 238
  has: ).tryRecover(request.signature);
  says: the forwarder recovers the request's signer with ECDSA over the EIP-712 hash that includes the signer's
    nonce
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile and returns an error when it gives the zero address
  for:
  - what
- id: match
  source: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  lines:
  - 200
  - 211
  has: isValid && recovered == request.from,
  says: a request is valid only when the target trusts the forwarder, the deadline holds and the recovered address
    equals from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  lines:
  - 272
  - 274
  has: revert ERC2771ForwarderInvalidSigner(signer, request.from);
  says: execute reverts when the signer does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  has: 1626ba7e
  absent: true
  says: the forwarder holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  has: 20c13b0b
  absent: true
  says: the forwarder holds no legacy isValidSignature selector
  for:
  - what
- id: trusted-13f2
  call: '0x13f207862f5ecc6d881f1e13b3930e8ea0b354c9'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  is: 'true'
  says: the Potentials staking proxy trusts this forwarder
  for:
  - what
- id: trusted-65ad
  call: '0x65ad768bc7014853a0abcf1f7f74cb8659b9712c'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  is: 'true'
  says: a second Potentials staking proxy trusts this forwarder
  for:
  - what
- id: nft-13f2
  call: '0x13f207862f5ecc6d881f1e13b3930e8ea0b354c9'
  fn: i_potentials()(address)
  is: '0xFA511D5c4CCe10321e6E86793cC083213c36278E'
  says: the staking proxy stakes the Potentials NFT
  for:
  - notes
- id: nft-65ad
  call: '0x65ad768bc7014853a0abcf1f7f74cb8659b9712c'
  fn: i_potentials()(address)
  is: '0xFA511D5c4CCe10321e6E86793cC083213c36278E'
  says: the second staking proxy stakes the same Potentials NFT
  for:
  - notes
- id: team
  source: '0xeef4c28ab545f8c8947eec4bcf7dc62f054c58c3'
  file: src/PotentialsStaking.sol
  lines:
  - 11
  - 25
  has: contract PotentialsStaking is Initializable, Ownable2StepUpgradeable, ERC2771ContextUpgradeable, ReentrancyGuard
    {
  says: the staking implementation is PotentialsStaking, by DeGenerous DAO, built on the ERC-2771 context
  for:
  - what
- id: impl-13f2
  storage: '0x13f207862f5ecc6d881f1e13b3930e8ea0b354c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000eef4c28ab545f8c8947eec4bcf7dc62f054c58c3'
  says: the staking proxy runs the verified PotentialsStaking implementation
  for:
  - evidence-3
- id: direct
  source: '0xeef4c28ab545f8c8947eec4bcf7dc62f054c58c3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/metatx/ERC2771ContextUpgradeable.sol
  lines:
  - 56
  - 66
  has: return super._msgSender();
  says: the staking contract takes the direct caller as the sender unless the caller is the trusted forwarder
  for:
  - action
  - evidence-3
  - justification
- id: stake-sender
  source: '0xeef4c28ab545f8c8947eec4bcf7dc62f054c58c3'
  file: src/PotentialsStaking.sol
  lines:
  - 146
  - 153
  has: address sender = _msgSender();
  says: unstake (as stake at line 110) acts for _msgSender, so the user's own direct call does the same act
  for:
  - action
  - evidence-3
  - justification
- id: held-13f2
  call: '0xfa511d5c4cce10321e6e86793cc083213c36278e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13f207862f5ecc6d881f1e13b3930e8ea0b354c9'
  is: '0'
  says: the staking proxy holds no Potentials at the block
  for:
  - what
- id: held-65ad
  call: '0xfa511d5c4cce10321e6e86793cc083213c36278e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65ad768bc7014853a0abcf1f7f74cb8659b9712c'
  is: '0'
  says: the second staking proxy holds no Potentials at the block
  for:
  - what
- id: v2-held
  call: '0xfa511d5c4cce10321e6e86793cc083213c36278e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3fa554b7dab0b2c919f6f6ae8d07b9655aa30a6'
  is: '566'
  says: the team's newer staking proxy holds 566 Potentials
  for:
  - what
- id: v2-untrusted
  call: '0xc3fa554b7dab0b2c919f6f6ae8d07b9655aa30a6'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  reverts: true
  says: the newer staking proxy has no isTrustedForwarder, so it does not take relayed calls
  for:
  - what
- id: v2-nft
  call: '0xc3fa554b7dab0b2c919f6f6ae8d07b9655aa30a6'
  fn: i_potentials()(address)
  is: '0xFA511D5c4CCe10321e6E86793cC083213c36278E'
  says: the newer staking proxy stakes the same Potentials NFT
  for:
  - notes
- id: paused-13f2
  call: '0x13f207862f5ecc6d881f1e13b3930e8ea0b354c9'
  fn: isStakingPaused()(bool)
  is: 'false'
  says: staking is not paused on the proxy that trusts the forwarder
  for:
  - notes
- id: paused-65ad
  call: '0x65ad768bc7014853a0abcf1f7f74cb8659b9712c'
  fn: isStakingPaused()(bool)
  is: 'false'
  says: staking is not paused on the second proxy
  for:
  - notes
- id: relayed-tx
  tx: '0x29b9bcee3fe8ee773ade793f1046010820b4030cfe384a6b888b7f51d54f2091'
  to: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  ok: true
  says: a call to this forwarder succeeded at block 24,600,775
  for:
  - evidence-2
- id: relayed-log
  logs: '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  topic: '0x842fb24a83793558587a3dab2be7674da4a51d09c5542d6dd354e5d0ea70813c'
  from: 24600775
  to: 24600775
  count: 1
  says: that transaction emitted ExecutedForwardRequest, a relayed request
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40'
  is: '0'
  says: the forwarder holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b93b83b2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OZ ERC2771Forwarder, ECDSA-only; trusted by two DeGenerous DAO staking proxies that keep a direct
    msg.sender path; dormant, not retired: INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: execute reverts unless ecrecover returns from (ERC2771Forwarder.sol:208,272); no ERC-1271; proxy 0x13f2 trusts it, is unpaused, and stake/unstake use _msgSender, so a direct call remains."
  claims: "1f3714ff2e81c6312fcb974489148988338448ab6cc7dafe9edfe7fb8c468a1a"
related: []
---

## What happens

This forwarder relays a user's ECDSA-signed request to Potentials NFT staking contracts that trust it. They hold no Potentials at the block; the team's newer staking does not trust it. A user whose account takes real code can no longer be relayed; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xb93b83b2081ff839c482ff49fcfdb44c5bab1b40#code) reverts unless the ECDSA signature recovers the request's from address.
- [A relayed stake](https://etherscan.io/tx/0x29b9bcee3fe8ee773ade793f1046010820b4030cfe384a6b888b7f51d54f2091) went through this forwarder to the Potentials staking contract in March 2026.
- [The staking contract](https://etherscan.io/address/0xeef4c28ab545f8c8947eec4bcf7dc62f054c58c3#code) takes the direct caller as the sender when anyone but the forwarder calls it.

## Reviewer notes

### Mechanism

execute (ERC2771Forwarder.sol lines 127-138) calls _execute (255-298), which calls _validate (200-211): _recoverForwardRequestSigner hashes the EIP-712 ForwardRequest with the signer's nonce and recovers it with ECDSA.tryRecover (line 235), which calls the ecrecover precompile (ECDSA.sol line 190) and returns an error on the zero address. signerMatch needs recovered == request.from (line 208); execute reverts with ERC2771ForwarderInvalidSigner otherwise (272-274), executeBatch skips the request. Under EIP-8151 a from account with real code recovers nothing. Neither ERC-1271 selector is in the runtime code. The forwarder has no owner, pause or upgrade path; its guards are per request: the target's isTrustedForwarder, the deadline, the nonce, the value. Targets: the Potentials staking proxies 0x13f20786 (implementation 0xeef4c28a, verified PotentialsStaking 'By DeGenerous DAO') and 0x65ad768b (implementation 0xfb8169ff, unverified) answer isTrustedForwarder true; both are unpaused and hold no Potentials at the block. stake and unstake take the sender from _msgSender (PotentialsStaking lines 110, 153), which falls back to msg.sender when the caller is not the forwarder (ERC2771ContextUpgradeable lines 56-66), so a user stakes and unstakes directly. The team's current staking proxy 0xc3fa554b holds 566 Potentials and has no isTrustedForwarder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a from account with code: neither 1626ba7e nor 20c13b0b is in the forwarder's runtime code, and _validate has no such branch (lines 200-211).
- Ruled out: a fixed gas amount for the recovery: tryRecover uses Solidity's ecrecover with all remaining gas; request.gas goes only to the target call (line 290).
- Ruled out: a closed path: the forwarder has no pause or owner, and both staking proxies that trust it answer isStakingPaused false at the block, so a relayed stake would still go through.
- Ruled out: a retired forwarder with no live target: the staking proxies still trust it and accept requests; they hold no Potentials at the block, and the team's newer staking 0xc3fa554b (566 Potentials) does not trust it.
- Ruled out: other targets: a third proxy 0x13db2b35, owned by the forwarder's deployer, trusts it and stakes a 'Mock Potentials' NFT (5 held); it runs the same verified PotentialsStaking code and is a test deployment.
- Ruled out: the unverified implementation 0xfb8169ff behind 0x65ad768b: its code holds the stake, unstake and isTrustedForwarder selectors, but its direct-call fallback cannot be read from source; it holds no Potentials at the block.
- Ruled out: holdings: the forwarder holds no ETH at the block; execute requires msg.value to equal the request's value and passes it to the target.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
