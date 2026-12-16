---
id: cryptoartvault-69927b03-rotate-signer-before-migrating
format: 2
title: NFT vault fast unlocks need an authority signer that must stay key-only
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can set another and the slow unlock stays open."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  name: "CryptoartVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69927b032b0502f6edba5320b80bd6b50a81e654#code
  proxy_of: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xebcc9c9d51f1dde629973d41038ee0b0a705dd55"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh authority signer with updateAuthoritySigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000014b12dec45b3f13a9f256f089557f76b36f787b4"
  says: "the proxy runs the vault code 0x14b12dec"
  for: [what]
- id: recover
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 662
  has: "return signer == authoritySigner;"
  says: "an unlock signature must recover to the authority signer"
  for: [what, evidence-1]
- id: unlock-fn
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 278
  has: "function unlock("
  says: "the fast unlock takes that signature and pays the NFT to the caller"
  for: [what, evidence-1]
- id: signer
  call: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  fn: "authoritySigner()(address)"
  is: "0xece3a6bd62c82324e0221165dd8c0c1e4133fed1"
  says: "the authority signer at the block is 0xECe3...FeD1"
  for: [what, evidence-2]
- id: signer-code
  code: "0xece3a6bd62c82324e0221165dd8c0c1e4133fed1"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the signer is an account delegated by EIP-7702, which EIP-8151 still lets recover"
  for: [what, evidence-2]
- id: setter
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  lines: [516, 521]
  has: "function updateAuthoritySigner(address newSigner) external onlyOwner {"
  says: "the owner replaces the authority signer"
  for: [justification, action, evidence-3]
- id: owner
  call: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  fn: "owner()(address)"
  is: "0x9e216302cba270b58b03cc5ceab1e9ddd6e64d3a"
  says: "the proxy has an owner at the block"
  for: [justification, action, evidence-3]
- id: slow-commit
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 331
  has: "function commitUnlock("
  says: "a collector can start the slow unlock without any signature, for a fee"
  for: [what, justification]
- id: slow-reveal
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 382
  has: "function revealUnlock("
  says: "and finish it by revealing the secret after a delay"
  for: [what, justification]
- id: not-paused
  call: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused at the block"
  for: [what, notes]
- id: guards
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  lines: [285, 288]
  has: "onlyAfterLockupPeriod(tokenId)"
  says: "unlock also needs the vault unpaused, the NFT locked and its lockup period over"
  for: [notes]
- id: deadline
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 627
  has: "if (block.timestamp > deadline) {"
  says: "the unlock signature carries a deadline"
  for: [notes]
- id: pause-owner
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 576
  has: "function pause() external onlyOwner {"
  says: "only the owner pauses, which stops the slow unlock too"
  for: [notes]
- id: nft
  call: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  fn: "cryptoartNFT()(address)"
  is: "0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0"
  says: "the vault keeps Cryptoart NFTs"
  for: [what]
- id: nfts-held
  call: "0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x69927b032b0502f6edba5320b80bd6b50a81e654"]
  is: 28
  says: "the vault holds 28 Cryptoart NFTs at the block"
  for: [what]
- id: owner-live
  nonce: "0x9e216302cba270b58b03cc5ceab1e9ddd6e64d3a"
  min: 35
  says: "the owner key has sent 35 transactions"
  for: [justification, action]
- id: owner-key
  code: "0x9e216302cba270b58b03cc5ceab1e9ddd6e64d3a"
  is: empty
  says: "the owner is an account without code"
  for: [justification, action]
- id: deployed
  logs: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  from: 25140495
  to: 25140495
  count: 1
  says: "the proxy was deployed at block 25,140,495 on earlier code"
  for: [notes]
- id: upgraded
  logs: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  topics: ["0x00000000000000000000000014b12dec45b3f13a9f256f089557f76b36f787b4"]
  from: 26546289
  to: 26546289
  count: 1
  says: "it was upgraded to this code at block 26,546,289"
  for: [notes]
- id: fast-used
  logs: "0x69927b032b0502f6edba5320b80bd6b50a81e654"
  topic: "0x82991468520b1fdab37898e2969b0f0af3b7e0356a92d5b6a6c359d989dc0d67"
  from: 25362400
  to: 25364399
  count: 5
  says: "fast unlocks ran under the earlier code (five in these 2,000 blocks)"
  for: [notes]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a262b4-169e-739f-81c9-c03ec0bafde9 (DeepSeek)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs CryptoartVault 0x14b12dec. unlock pays the NFT only when ECDSA.recover returns the stored authoritySigner, an EIP-7702-delegated account that still recovers. Its other guards (pause, lock, lockup, secret, deadline, nonce) do not stand in for the signature. The signature-free commit/reveal unlock stays open. The owner, a live key, replaces the signer with updateAuthoritySigner. The vault holds 28 NFTs. PQ-17 INFORMATIONAL fits a migration notice."
  claims: "9ac78b12b614f4d2d7ddf30769c2af1646548eecdb9b6d060e98e9481a332f2c"
related: []
---

## What happens

This vault releases a locked NFT in one transaction on its authority signer's ECDSA signature. The signer is an EIP-7702 account, which still recovers; if it takes real code, the fast unlock stops until the owner sets another signer. The slow unlock needs no signature. It holds 28 locked NFTs.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x14b12dec45b3f13a9f256f089557f76b36f787b4#code) requires the unlock signature to recover to the authority signer.
- The [proxy](https://etherscan.io/address/0x69927b032b0502f6edba5320b80bd6b50a81e654#readProxyContract) names `0xECe3...FeD1`, an account delegated by EIP-7702, as its authority signer.
- [updateAuthoritySigner](https://etherscan.io/address/0x14b12dec45b3f13a9f256f089557f76b36f787b4#code) is the owner's.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, admin 0xebcc9c9d) runs the verified CryptoartVault 0x14b12dec. unlock (278) requires a valid unlock signature (_validateUnlockSignature 620-646, _isValidSignature 654-663: ECDSA.recover compared with authoritySigner, line 662) and then pays the NFT to msg.sender. The slow path commitUnlock (331) and revealUnlock (382) needs the secret, a fee and a delay but no signature. setLock, cancelLock and resetLockTimestamp are `onlyAuthoritySigner`, which tests msg.sender (172-175), so a signer with real code still calls them. updateAuthoritySigner (516-523) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered; a delegated account still is.

### Checks

- Header facts at block 26,590,000.
- Moved here from the implementation's entry (14b12dec, removed in the same pull request): the implementation is a bare copy with its initializer disabled and no owner. This proxy was deployed at block 25,140,495 on earlier code and upgraded to 14b12dec at block 26,546,289; the fast unlock was used under the earlier code in 2025.
- Guards on the fast unlock: the vault unpaused (only the owner pauses, which stops the slow path too), the NFT locked, its lockup period over, the secret, the signature's deadline and the recipient's nonce. None stands in for the signature.
- The vault holds no ETH or priced token; it holds 28 Cryptoart NFTs, which are not priced.
- No other proxy of this code was searched here; skylenet's reader found none from 26,478,000 to 26,590,000 in the trace and storage-diff tables.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry (#1542, #1565).
- 2026-12-15: checked and confirmed by parithosh:01a257b2-46d3 (#2898), with the corrections below. The proxy was described as set up at block 26,546,289; that block is its upgrade, and a logs check over 43,711 blocks that the node cannot answer was replaced by narrow ones.
