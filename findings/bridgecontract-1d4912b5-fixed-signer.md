---
id: bridgecontract-1d4912b5-fixed-signer
format: 2
title: "Users' Blockparty NFTs lock if the bridge's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, users' NFTs held for this bridge lock; no function returns them or replaces the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code
  copies: 2
  family: '0xfec83de458aa1cd2f9da377b0266b55358e9c0970c580890e3a609bf47cc7a46'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Return users' NFTs, or approve a bridge with a replaceable signer, before the hot wallet's account takes real code."
evidence_level: source
checks:
- id: user-deposit
  tx: "0xab1613b5f00bfcb661755b993b6e20bbe0aad051862ce430dc73d651c6b0d2e6"
  to: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  ok: true
  says: "a user minted an NFT through the bridge, which passed it on to the hot wallet"
  for:
  - what
  - justification
  - notes
- id: const
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: address constant hotwallet = address(0xf3F78a32B36299364aCa311aDF3b9EB91FdDABE6);
  says: the hot wallet is a constant in the code
  line: 15
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: address constant contr = address(0x2Fb704d243cFA179fFaD4D87AcB1D36bcf243a44);
  says: the NFT collection is a constant in the code
  line: 16
  for:
  - what
- id: hash
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: msg.sender, _requestID, _tokenID));
  says: the signed message names the caller
  line: 42
  for:
  - what
- id: recover
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: the signer is recovered with ecrecover, which gets all remaining gas
  line: 43
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: require(signer != address(0), "signature-invalid");
  says: an empty recovery reverts
  line: 44
  for:
  - what
- id: match
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: return hotwallet == signer;
  says: the recovered address must equal the hot wallet
  line: 46
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: IERC721(contr).transferFrom(msg.sender, hotwallet, tokenID);
  says: a deposit moves the caller's NFT to the hot wallet
  line: 92
  for:
  - whose
- id: move
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: IERC721(contr).transferFrom(hotwallet, receiver, tokenID);
  says: a withdrawal moves an NFT from the hot wallet to the receiver
  line: 101
  for:
  - evidence-2
  - what
- id: wsig
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: require(checkSignature(timestamp, withdrawID, tokenID, _r, _s, _v), "bad-signature");
  says: withdraw has no caller check and needs the hot wallet's signature
  lines:
  - 106
  - 117
  for:
  - evidence-2
  - justification
  - what
- id: wpay
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: _withdrawFromHotwallet(msg.sender, tokenID, withdrawID);
  says: withdraw sends the NFT to its caller
  line: 116
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: lsig
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  has: require(checkSignature(timestamp, withdrawID, 0, _r, _s, _v), "bad-signature");
  says: lazyWithdraw has no caller check and needs the hot wallet's signature
  lines:
  - 119
  - 130
  for:
  - evidence-2
  - justification
  - what
- id: hwcode
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the hot wallet has no code
  for:
  - evidence-3
- id: hwnonce
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 1145
  says: the hot wallet has sent 1,145 transactions
  for:
  - notes
- id: name
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: name()(string)
  is: Blockparty
  says: the collection is named Blockparty
  for:
  - what
- id: held
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: '966'
  says: the hot wallet holds 966 NFTs of the collection
  for:
  - evidence-3
- id: approved
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  - '0x1d4912b52f7258c559a887228ab9f65004f09333'
  is: 'true'
  says: the hot wallet lets this bridge move its NFTs
  for:
  - action
  - evidence-3
- id: canmove
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  from: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  is: 0x
  says: the collection lets this bridge move NFT 2 out of the hot wallet
  data: '0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - evidence-3
- id: hwmove
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  from: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 0x
  says: the hot wallet can also send NFT 2 itself, without this bridge
  data: '0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - what
- id: lpay
  source: '0x1d4912b52f7258c559a887228ab9f65004f09333'
  file: BridgeContract.sol
  line: 129
  has: _withdrawFromHotwallet(msg.sender, IERC721(contr).mint(hotwallet, tokenURI), withdrawID);
  says: lazyWithdraw sends a newly minted NFT to its caller
  for:
  - evidence-2
  - what
- id: stranger
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  data: '0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000cafe'
  reverts: true
  says: the collection refuses the same transfer from an address the hot wallet did not approve
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-1d4912b5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a bridge for Blockparty NFTs: withdrawals need a signature of a constant hot-wallet key, and
    users submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The path is
    open at the block; no past withdrawal was found. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: a bridge for Blockparty NFTs: withdrawals need a signature of a constant hot-wallet key, and users submit it. PQ-17 INFORMATIONAL, liveness, unfi"
  claims: "f2610e181aa441693bd2d98e4fb282a6a753ca9c4cdcceead25fa28a32244273"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover signer compared to constant hotwallet; withdraw/lazyWithdraw need it, no owner/setter, hotwallet holds 966 and approved the bridge."
  claims: "5bfdf89814f262406c77d99ddc2400b5a58dc89fe27acd0d4928afd8664385b9"
---

## What happens

Users hand Blockparty NFTs to a hot wallet and get them back here only on that wallet's signature. The key is fixed in the code. If its account takes real code, withdrawals fail for good and users can't make it vouch. It holds 966. The holder may return them, but doesn't have to.

## Evidence

- [checkSignature](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) recovers the signer with ecrecover and compares it with the hot wallet address written in the code.
- [withdraw and lazyWithdraw](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) each require that signature and send the NFT to the caller.
- The [hot wallet](https://etherscan.io/address/0xf3f78a32b36299364aca311adf3b9eb91fddabe6) has no code, holds 966 of these NFTs and lets this bridge move them.

## Reviewer notes

### Mechanism

checkSignature (lines 33-47) hashes the version, expiry, msg.sender, request id and token id, calls ecrecover with all remaining gas, reverts on an empty answer and compares the result with the constant hotwallet (line 15). withdraw (lines 106-117) and lazyWithdraw (lines 119-130) require it, then move an NFT from the hot wallet to msg.sender (lines 96-104); lazyWithdraw first has the collection mint that NFT to the hot wallet. Neither function has a pause or an end date. The signed path is open at the block: the hot wallet has no code, holds 966 NFTs of the collection and has approved this bridge for all of them. The contract has no owner, setter or upgrade path, so the key cannot be replaced here. deposit and the mint functions check no signature and do not depend on the key's code. Amended text: the user sends the withdrawal and is the one who loses; only the hot wallet's own code could vouch. Impact is liveness: the NFTs sit in the hot wallet, not in this contract, and the hot wallet can send them itself or approve another bridge.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the NFTs users handed in come back only on the key's signature, nothing can be updated, and the wallet's holder sending them by hand is its own choice, no way out for users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for a signer with code: checkSignature has none (lines 33-47).
- Ruled out: a way to replace the key: hotwallet is a constant (line 15) and the contract has no owner function; the tool found no proxy.
- Ruled out: a user's direct path without a signature: both functions that move an NFT out of the hot wallet call checkSignature (lines 115 and 128).
- Ruled out: a closed path: the collection accepts a transfer of NFT 2 out of the hot wallet when this bridge calls it at the block.
- Ruled out: a signature another party relies on later: it is checked in the same call that uses it, and it expires (line 41).
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas, not a fixed amount.
- Ruled out: use: no past withdrawal through this address was read, so the card claims none; whether the hot wallet still signs withdrawals is not known.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
