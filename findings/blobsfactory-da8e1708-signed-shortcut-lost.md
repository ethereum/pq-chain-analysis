---
id: blobsfactory-da8e1708-signed-shortcut-lost
format: 2
title: Blob keys whose accounts take real code lose the signed way to bar themselves
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the key can still bar itself by calling barSelf from its own account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  name: BlobsFactory
  code: verified
  code_url: https://etherscan.io/address/0xda8e170898b27fb32473a03c9d88c8b3433a6251#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2056241d9ea5e83428d6f48ff809a9b8246637f1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Have each Blob key sign its barWithSig consent before its account takes real code, or call barSelf from
  it afterwards.
evidence_level: executed
checks:
- id: name
  source: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  file: src/BlobsFactory.sol
  line: 80
  has: contract BlobsFactory is Ownable2Step
  says: the verified contract is named BlobsFactory
  for:
  - name
- id: barwithsig
  source: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  file: src/BlobsFactory.sol
  lines:
  - 497
  - 501
  has: if (ECDSA.recover(h, sig) != who) revert BadArgs();
  says: barWithSig bars who only when ECDSA recovers who from the signature, with no other guard
  for:
  - action
  - evidence-1
  - justification
  - what
- id: barself
  source: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  file: src/BlobsFactory.sol
  lines:
  - 491
  - 493
  has: function barSelf() external {
  says: barSelf bars the caller with no signature
  for:
  - action
  - justification
  - what
- id: agent-key
  source: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  file: src/BlobsFactory.sol
  line: 146
  has: the Blob's key (held by the platform's signer)
  says: the Blob keys that bar themselves are held by the platform's signer
  for:
  - action
  - whose
- id: tx
  tx: '0x55eb76b279e03317badd5ff73e609e952502c627b64a3b5dcb6864859f123174'
  to: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  ok: true
  says: a relayer called barWithSig directly on this factory and it succeeded
  for:
  - evidence-2
  - what
- id: barred
  call: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  fn: barred(address)(bool)
  args:
  - '0x5068019f307902b5e683cf914327a936807fad89'
  is: true
  says: the signer of that transaction is barred at the block
  for:
  - evidence-2
- id: replay-today
  replay: '0x55eb76b279e03317badd5ff73e609e952502c627b64a3b5dcb6864859f123174'
  run: today
  ok: true
  says: the replay reproduces the real transaction
  for:
  - evidence-2
- id: replay-code
  replay: '0x55eb76b279e03317badd5ff73e609e952502c627b64a3b5dcb6864859f123174'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer the call reverts
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x55eb76b279e03317badd5ff73e609e952502c627b64a3b5dcb6864859f123174'
  run: eip8151_signer_delegated
  ok: true
  says: under EIP-8151 with an EIP-7702 delegation at the signer the call succeeds
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  is: 0
  says: the factory holds no ETH
  for:
  - whose
- id: platform
  call: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  fn: platformCoin()(address)
  is: '0x81de408e8e875a6c3e7956de2ebbcdcce5906cfc'
  says: the platform coin is already launched, so launchPlatform cannot run again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da8e1708, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BlobsFactory: barWithSig is ECDSA-only and live, but barSelf does the same by direct call, so signed-shortcut-lost
    PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BlobsFactory: barWithSig is ECDSA-only and live; barSelf does the same by direct call. Checks and replay back each part. PQ-19 INFORMATIONAL."
  claims: "4edef02fe3ce43d549ea8d5bee0230e51a5bc8e5666b822a81a76f6c71defa04"
related: []
---

## What happens

The factory bars an address from module payouts if it calls barSelf, or if anyone relays its ECDSA signature to barWithSig; the signed path is live and has no gate. A key whose account takes real code loses the signed path and must call barSelf itself; an EIP-7702 delegation keeps working.

## Evidence

- [barWithSig](https://etherscan.io/address/0xda8e170898b27fb32473a03c9d88c8b3433a6251#code) bars `who` only if ECDSA recovers `who` from the signature; it asks no ERC-1271.
- [A relayed barWithSig](https://etherscan.io/tx/0x55eb76b279e03317badd5ff73e609e952502c627b64a3b5dcb6864859f123174) succeeds today and reverts when replayed with real code at the signer.

## Reviewer notes

### Mechanism

barWithSig(who, sig) (lines 497-501) hashes keccak256(abi.encode("blob.bar", this, chainid, who)) as an EIP-191 message, requires OpenZeppelin ECDSA.recover to return who, and calls _bar(who), which sets forbidden[who]. Anyone can relay it; it has no pause, owner or phase guard. barSelf (lines 491-493) does the same for msg.sender with no signature. The launch comment names a Blob's agent key as held by the platform's signer (line 146), and line 311 says the platform relays barWithSig for it after launch. Under EIP-8151 ECDSA.recover returns nothing for an account with real code, so barWithSig reverts for it; barSelf stays open to that account. The factory is not a proxy and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: barWithSig uses OpenZeppelin ECDSA.recover only (line 499), no code check.
- Ruled out: a rated issue: the replay of tx 0x55eb76b2 under EIP-8151 alone succeeds (and with an EIP-7702 delegation at the signer); only real code at the signer reverts it.
- Ruled out: launchPlatform's team buys: owner-only and run once; the platform coin is already launched (platformCoin() is set at the block), and Permit2 checks the wallet, not this contract.
- Ruled out: an owner route: no owner function bars another address; acceptOwnership bars only the new owner itself, so the key's own account is the only one that can bar it without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
