---
id: qat-e9487b2a-rotate-signer-before-migrating
format: 2
title: Quil Qat signed mint stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can first hand ownership to a key that
  can sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  name: QAT
  code: verified
  code_url: https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code
  copies: 5
  family: 00fe5b8ec4f94e647320ccdd8438dcb0
  admin: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership with setOwner to an account without real code, or keep an EIP-7702 delegation, before moving
  the owner to real code.
evidence_level: source
checks:
- id: verify
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  lines:
  - 27
  - 28
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: verify recovers the request's signer and asks whether it may sign
  for:
  - evidence-1
  - what
- id: signer-owner
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  lines:
  - 75
  - 76
  has: return _signer == owner();
  says: a request's recovered signer must be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 62
  has: _collectPriceOnClaim(_req.primarySaleRecipient, _req.currency, _req.price);
  says: the signed mint collects the request's price in the same call
  for:
  - evidence-1
  - what
- id: pay-caller
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 98
  has: CurrencyTransferLib.transferCurrency(_currency, msg.sender, saleRecipient, _price);
  says: the price is paid by the caller to the sale recipient
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: sel-msig
  selector: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: mintWithSignature((address,address,uint256,uint256,address,uint128,uint128,bytes32),bytes)
  says: the signed mint is in the runtime code
  for:
  - what
- id: setowner
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  lines:
  - 41
  - 46
  has: _setupOwner(_newOwner);
  says: setOwner installs a new owner when the caller may set it
  for:
  - action
  - evidence-2
  - justification
- id: cansetowner
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 103
  - 104
  has: return msg.sender == owner();
  says: the owner as caller may set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: setowner-call
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  data: '0x13af40350000000000000000000000000000000000000000000000000000000000001234'
  from: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: 0x
  says: the owner can hand over ownership with setOwner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: owner()(address)
  is: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  says: the owner, who alone signs mint requests
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: empty
  says: the owner has no code, so it can sign today
  for:
  - justification
- id: owner-nonce
  nonce: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: 6
  says: 'the owner has sent transactions: a live key'
  for:
  - action
  - justification
- id: supply
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: totalSupply()(uint256)
  is: '99999999900000000'
  says: the supply is 999,999,999 QAT
  for:
  - what
- id: owner-bal
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: '99999999900000000'
  says: the owner holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9487b2a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quil Qat (QAT) deployment: mintWithSignature mints to a paying buyer only when ECDSA recovers owner(),
    no ERC-1271 path; mintTo is owner-only and takes no payment, so the signed request is the buyer''s only way.
    The owner (codeless, 6 transactions, holds the whole supply) can hand ownership to another key with setOwner
    first: PQ-17, INFORMATIONAL. Refuter agreed on every part. The token''s holder permit is a second issue, added
    as row signed-shortcut-lost of this address. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature requires the recovered signer to be owner (ERC20SignatureMint.sol:75), buyer pays in the call; owner is codeless, live, and can call setOwner; supply 999,999,999 QAT at 8 decimals"
  claims: "d5f287379eced15f15a7730c34ceb33c9544955442702eb06b29402b7859a08a"
related: [qat-e9487b2a-signed-shortcut-lost]
---

## What happens

QAT mints to a paying buyer only on a request signed by its owner, recovered by ECDSA, with no ERC-1271 path. If the owner's account takes real code, its requests stop counting; an EIP-7702 delegation keeps working. At this block the owner holds the whole supply.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code) takes the buyer's price and accepts a request only if ECDSA recovers the owner.
- [setOwner](https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code) lets the owner hand ownership, and with it the signing role, to another account.

## Reviewer notes

### Mechanism

mintWithSignature (ERC20SignatureMint lines 50-68) lets any caller submit a mint request. _processRequest calls verify (SignatureMintERC20 lines 27-28), which recovers the EIP-712 hash with OpenZeppelin ECDSA (ecrecover, ECDSA line 139) and accepts it only if the uid is unused and the signer equals owner() (ERC20SignatureMint lines 75-76). The call then collects the request's price from the caller to the sale recipient (lines 62, 85-99) and mints to req.to. mintTo (ERC20Base lines 49-50, 93-94) is the owner's own mint and takes no payment, so it does not replace a buyer's paid mint. setOwner (Ownable lines 41-46, allowed for the owner by ERC20Base lines 103-104) hands ownership, and the signing role, to another account. The owner 0x271f6440eb429f4675d7321a09fc1d0308b39c07 has no code, has sent 6 transactions, and holds all 999,999,999 QAT (99,999,999,900,000,000 base units at 8 decimals); an eth_call of setOwner and of mintTo from it succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: verify only recovers with ECDSA; the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a direct path for the same act: the owner's mintTo takes no payment, so it cannot stand in for a buyer's paid signed mint.
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount, and the dossier lists no replay.
- Ruled out: path closed for good: the owner is a live account with no code, so the signed mint stays open.
- Ruled out: the permit, checked against each holder rather than the owner, is a separate issue (signed-shortcut-lost) and not folded here.
- Ruled out: Quil Qat 0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3 is a separate deployment with its own card; nothing about it is claimed here.
- Ruled out: use of the signed mint was not scanned (it would need a wide log scan); the card claims nothing about it, and the first 2,000 blocks after creation at block 20,418,455 show only the owner set-up events.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
