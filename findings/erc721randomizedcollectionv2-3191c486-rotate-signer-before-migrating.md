---
id: erc721randomizedcollectionv2-3191c486-rotate-signer-before-migrating
format: 2
title: Mint orders fail once the collection's owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner account takes real code, and the owner can install another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  name: ERC721RandomizedCollectionV2
  code: verified
  code_url: https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code
  copies: 3
  family: c10ad9139d2b7eb60c6d4998451253d4
  upgradeable: 'no'
  admin: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set an alternate signer with setAltSigner, or transfer ownership, to a key that stays an EOA before moving
  the owner account to real code.
evidence_level: source
checks:
- id: code
  code: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  is: contract
  bytes: 19615
  says: the collection code is deployed at this address
  for:
  - what
- id: name
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: name()(string)
  is: Easely
  says: the name at this address is the platform's default, written at deployment
  for:
  - notes
- id: cap
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: maxSupply()(uint256)
  is: 100
  says: the supply cap here is 100
  for:
  - evidence-3
  - what
- id: minted
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has been minted here
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  is: 0
  says: this address holds no ETH
  for:
  - what
- id: owner
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: owner()(address)
  is: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
  says: the owner, one of the two addresses the signer check accepts
  for:
  - evidence-3
- id: owner-eoa
  code: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
  is: empty
  says: the owner account holds no code, so its key can sign today
  for:
  - action
  - evidence-3
  - justification
- id: alt
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: alternateSignerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no alternate signer is set, so the owner key is the only accepted signer
  for:
  - justification
  - what
- id: version
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: getActiveVersion(address)(uint256)
  args:
  - '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
  is: 0
  says: the owner's active signature version is 0, which mint accepts
  for:
  - notes
- id: init-spent
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: init(bool[2],address[3],uint256[6],string[3])()
  args:
  - - false
    - false
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 100
    - 1
    - 1
  - - a
    - b
    - c
  reverts_with: Already has be initiated
  says: the initializer is spent, so this address was set up at its deployment
  for:
  - what
- id: mint-open
  call: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: mint(uint256,uint256,uint256,uint256[4],bytes)()
  args:
  - 0
  - 1
  - 1
  - - 0
    - 0
    - 1
    - 2
  - '0x95d298d659f06cbc9928a08c656a471969e52cf84f6ddbb8576e28584ea673982290c6f2268f8d8e2863a5c1b33b5bcbde7675998881d0f0977ffb508c6957f01c'
  reverts_with: Not valid signer.
  says: a mint passes the supply, amount, version and price gates and stops at the signer comparison
  for:
  - evidence-1
  - justification
- id: mint-recover
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 2376
  - 2377
  has: address signer = hash.recover(signature); _checkValidSigner(signer);
  says: mint recovers the signer from the order and passes it to the signer check
  for:
  - evidence-1
  - what
- id: signer-check
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1974
  - 1979
  has: signer == owner() || signer == alternateSignerAddress,
  says: the recovered address must be the stored owner or the stored alternate signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1747
  - 1750
  has: function setAltSigner(address alt) external onlyOwner
  says: the owner can replace the alternate signer at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 358
  - 364
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand the owner role, and with it the signer slot, to another account
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a signer that holds code
  for:
  - notes
- id: gas-free
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 1528
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call, which forwards all gas
  for:
  - notes
- id: p1-impl
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: implementation()(address)
  is: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  says: the first collection proxy names this address its implementation
  for:
  - notes
- id: p1-owner
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: owner()(address)
  is: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  says: that proxy keeps its own owner, not this address's
  for:
  - notes
- id: p2-impl
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: implementation()(address)
  is: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  says: the second collection proxy names this address its implementation
  for:
  - notes
- id: p2-owner
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: owner()(address)
  is: '0x1445050598d6aeb9737787459daa704e78a8869e'
  says: that proxy keeps its own owner, not this address's
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3191c486-b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is an initialized, live Easely collection: its constructor wrote the name, cap 100, per-wallet
    and per-transaction limits and the owner, and the spent initializer only freezes them. Mint orders are accepted
    only when the signature recovers the owner key 0x364360e8... or the stored alternate signer, which is zero,
    so the owner key is the only accepted signer; setAltSigner and transferOwnership are owner-only and the owner
    is a live EOA. INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and the owner can set
    an alternate signer first. The two proxies that run this code keep their own owners and their own rows. Refuter
    agreed, re-running the mint with a state override.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The address is an initialized collection: cap 100, nothing minted, and mint orders are accepted only when the signature recovers the owner key or the stored alternate signer, which is zero; setAltSigner and transferOwnership are owner-only and the owner is a live EOA. PQ-17 and INFORMATIONAL fit. The two proxies that run the code keep their own owners and their own rows."
  claims: "5880dca706303e2afef0b436fbfabec8f20bbadd489ade6d22953ed848c7892f"
related: []
---

## What happens

An initialized ERC-721 collection: mint accepts a buyer's mint order signed by the owner key or an alternate signer. Nothing is minted here (cap 100) and it holds no ETH. Once the owner account has real code, its signatures stop counting and its mint orders are refused until another signer is set.

## Evidence

- The [verified source](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) recovers the signer from a mint order and accepts only the stored owner or alternate signer.
- The same [code](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) lets the owner replace that signer with setAltSigner, or hand the role on with transferOwnership.
- At this address the [owner account](https://etherscan.io/address/0x364360e81ff5568e8ff6cef8426bd2f4056d71d2) holds no code, the cap is 100 and nothing is minted.

## Reviewer notes

### Mechanism

mint (ERC721RandomizedCollectionV2.sol, lines 2348-2382) checks the supply, the amount, the per-transaction limit, the owner's active version and the price, builds the order hash, recovers the signer from the signature (line 2376) and passes it to _checkValidSigner, which requires signer == owner() or signer == alternateSignerAddress (lines 1974-1979). mintAllow checks the same way (line 2302). The owner is written by _init (line 2136) and replaced by transferOwnership (line 358); setAltSigner replaces the alternate signer (lines 1747-1750). The constructor runs _init (line 2112), so hasInit is set and the external init reverts (line 2130); the settings at this address are fixed. At the block: name Easely, cap 100, transactionMax 1, maxMint 1, totalMinted 0, alternate signer unset, owner 0x364360e8... with no code, no ETH. A mint call carrying an unrelated key's signature passes every gate and reverts only at the signer comparison, so only the owner's signature stands between a mint order and a mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the two collections that run this code (0x8d18efd4f816ec82a649ceef2ada94d5f45114a9 and 0xa8e7092e48de253077f4b0adcff102523551ad3a): each names this address its implementation and keeps its own owner, so the header facts are this address's own and each of them is a row of its own.
- Ruled out: an ERC-1271 path for a signer that holds code: the code has none, and the recovered address is compared directly with the stored owner or alternate signer.
- Ruled out: a fixed gas amount on the recovery: line 1528 calls ecrecover directly, so it forwards all gas; this is not a gas-limit row.
- Ruled out: the signer already rotated: the alternate signer is zero at the block, so the owner key is the only accepted signer here.
- Ruled out: the mint path closed: with the owner's version 0, cap 100 and nothing minted, a call with an unrelated key's signature passes every gate and stops at the signer comparison.
- Ruled out: the owner key being a contract that cannot sign: it holds no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
