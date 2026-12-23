---
id: bridgecontract-1d4912b5-fixed-signer
format: 2
title: NFT bridge withdrawals stop if its fixed hot wallet takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users send the hot wallet's signature and cannot make it vouch; the key is fixed in the code.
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
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a bridge with a replaceable signer and approve it from the hot wallet before that account takes real
  code.
evidence_level: source
checks:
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
related: []
---

## What happens

Users withdraw Blockparty NFTs from a hot wallet by sending its ECDSA signature to this bridge. The key is fixed in the code. If its account takes real code, withdrawals revert: a warm signer does not help, and users cannot make it vouch. The hot wallet can still send NFTs itself.

## Evidence

- [checkSignature](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) recovers the signer with ecrecover and compares it with the hot wallet address written in the code.
- [withdraw and lazyWithdraw](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) each require that signature and send the NFT to the caller.
- The [hot wallet](https://etherscan.io/address/0xf3f78a32b36299364aca311adf3b9eb91fddabe6) has no code, holds 966 of these NFTs and lets this bridge move them.

## Reviewer notes

### Mechanism

checkSignature (lines 33-47) hashes the version, expiry, msg.sender, request id and token id, calls ecrecover with all remaining gas, reverts on an empty answer and compares the result with the constant hotwallet (line 15). withdraw (lines 106-117) and lazyWithdraw (lines 119-130) require it, then move an NFT from the hot wallet to msg.sender (lines 96-104); lazyWithdraw first has the collection mint that NFT to the hot wallet. Neither function has a pause or an end date. The signed path is open at the block: the hot wallet has no code, holds 966 NFTs of the collection and has approved this bridge for all of them. The contract has no owner, setter or upgrade path, so the key cannot be replaced here. deposit and the mint functions check no signature and do not depend on the key's code. Amended text: the user sends the withdrawal and is the one who loses; only the hot wallet's own code could vouch. Impact is liveness: the NFTs sit in the hot wallet, not in this contract, and the hot wallet can send them itself or approve another bridge.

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
