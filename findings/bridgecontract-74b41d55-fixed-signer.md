---
id: bridgecontract-74b41d55-fixed-signer
format: 2
title: "ONFT holders' NFTs lock if this bridge's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, NFTs users deposit here lock; no function returns them or replaces the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Keep the signer's account free of real code, or tell users to use a new bridge with another signer before it moves."
evidence_level: source
checks:
- id: deposit-open
  source: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  file: "contracts/bridge.sol"
  line: 92
  has: "IERC721(contr).transferFrom(msg.sender, hotwallet, tokenID);"
  says: "deposit sends the caller's NFT to the hot wallet"
  for:
  - what
  - justification
  - notes
- id: hotwallet-const
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 15
  has: address constant hotwallet = address(0xF2054f0361EFB713047ab7bB748FCF049AbE3A55);
  says: the signer the bridge trusts is a constant address in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 43
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: each withdrawal signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: empty-rejected
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 44
  has: require(signer != address(0), "signature-invalid");
  says: an empty recovery is rejected, so a signer with real code makes the check revert
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: compare
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 46
  has: return hotwallet == signer;
  says: the recovered address must equal the fixed hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: sender-bound
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 42
  has: bytes32 _hash = keccak256(abi.encodePacked(CONTRACT_VERSION, _timestamp, msg.sender, _requestID, _tokenID));
  says: the signed hash names msg.sender, so the withdrawing user sends the call
  for:
  - justification
  - what
- id: withdraw
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  lines:
  - 114
  - 116
  has: require(checkSignature(timestamp, withdrawID, tokenID, _r, _s, _v), "bad-signature");
  says: withdraw needs the signature check before it moves the token to the caller
  for:
  - justification
  - what
- id: lazy
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 128
  has: require(checkSignature(timestamp, withdrawID, 0, _r, _s, _v), "bad-signature");
  says: lazyWithdraw uses the same signature check
  for:
  - what
- id: from-hotwallet
  source: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  file: contracts/bridge.sol
  line: 101
  has: IERC721(contr).transferFrom(hotwallet, receiver, tokenID);
  says: the withdrawal transfers the token from the hotwallet to the caller
  for:
  - justification
  - what
- id: delegation
  code: '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  is: delegation
  target: '0x00a109589193f935ed65c882619d18af6dbe3bbe'
  says: at the block the signer account holds an EIP-7702 delegation to 0x00a1…3bbe
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  is: 20
  says: the signer account has sent 20 transactions, so its key is live
  for:
  - notes
- id: no-set-hotwallet
  selector: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: setHotwallet(address)
  absent: true
  says: no function sets the hotwallet
  for:
  - action
  - justification
  - what
- id: no-set-signer
  selector: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: setSigner(address)
  absent: true
  says: no function sets a signer
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-proxy
  storage: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: rejects-empty
  call: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: withdraw(uint256,uint256,uint256,bytes32,bytes32,uint8)
  args:
  - 999999
  - 2000000000
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: signature-invalid
  says: a withdrawal with an empty recovery (v = 0) reverts with signature-invalid
  for:
  - evidence-3
  - what
- id: approved
  call: '0xa6829bb72b66df93d5a1059123b10ff35a7bcbb4'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  - '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  is: true
  says: the hotwallet has approved the bridge to move its ONFT tokens
  for:
  - what
- id: signer-onft
  call: '0xa6829bb72b66df93d5a1059123b10ff35a7bcbb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  is: 0
  says: the hotwallet holds no ONFT at the block
  for:
  - evidence-2
- id: bridge-onft
  call: '0xa6829bb72b66df93d5a1059123b10ff35a7bcbb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  is: 0
  says: the bridge holds no ONFT at the block
  for:
  - notes
- id: bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended change returns nothing for an account with real code unless its own code vouches; a 7702 delegation
    still recovers
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) function
  for:
  - notes
- id: no-1271-legacy
  selector: '0x74b41d551aa205ad02eaeb9ebfeab81242409989'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes,bytes) function
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-74b41d55, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeContract releases ONFT tokens from a hotwallet fixed in the code, on a signature that must
    recover to it; the signer account holds an EIP-7702 delegation at the block (still recovers) and the contract
    holds no ETH or ONFT. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: users send the voucher and cannot
    make the signer vouch; the signer loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: checkSignature recovers with ecrecover, rejects a zero answer and requires the constant hotwallet, which holds an EIP-7702 delegation that still recovers; withdrawals are bound to msg.sender; the bridge and hotwallet hold no ETH or ONFT; users send and cannot make the hotwallet vouch; unfixed third-party."
  claims: "3d2052a293c83aa237abaca2f76056fe8ab299d190cc9e7644b5cecf13a656d6"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover signer compared to constant hotwallet; withdraw/lazyWithdraw need it, no setter or upgrade, hotwallet holds no ONFT and approved the bridge."
  claims: "222f5af2e346c0b3780bc503726719016680b337832ddbdf78068d5eb3d3d83b"
---

## What happens

Users deposit ONFT tokens with a hot wallet and get them back through this bridge only on that wallet's signature. The key is fixed in the code. If its account takes real code, withdrawals fail for good and users can't make it vouch. It holds none now; deposits are open.

## Evidence

- [BridgeContract source](https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989#code) recovers each withdrawal signature with ecrecover, rejects an empty answer, and requires the constant hotwallet.
- [The signer account](https://etherscan.io/address/0xf2054f0361efb713047ab7bb748fcf049abe3a55) holds an EIP-7702 delegation to 0x00a1…3bbe at the block, which still recovers, and holds no ONFT.
- [A withdrawal with an empty recovery](https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989#code) reverts with signature-invalid, the answer a signer with real code produces.

## Reviewer notes

### Mechanism

checkSignature (contracts/bridge.sol 33-47) requires the timestamp to be at or after the current block time, hashes CONTRACT_VERSION 3, the timestamp, msg.sender, the request ID and the token ID, recovers the signer with ecrecover (line 43), rejects a zero answer (line 44), and returns true only when the signer equals the constant hotwallet 0xF2054f0361EFB713047ab7bB748FCF049AbE3A55 (line 15). withdraw (106-117) and lazyWithdraw (119-130) require checkSignature and move the token from the hotwallet to the caller through the ONFT contract 0xa6829Bb72b66df93D5a1059123b10ff35A7bcbb4 (lines 101, 129). The hotwallet is a constant; the address is not a proxy and no function sets it or upgrades the code. At block 26,438,999 the hotwallet account holds an EIP-7702 delegation to 0x00a109589193f935ed65c882619d18af6dbe3bbe, which EIP-8151 still accepts, has sent 20 transactions, is approved on ONFT, and holds no ONFT; the bridge holds no ETH. If the hotwallet takes real code, ecrecover returns nothing, line 44 reverts with signature-invalid, and both withdrawal functions stop. The voucher names msg.sender, so the user sends the transaction and the hotwallet's code does not run there to vouch: third-party. The census records 1 caller and 2 recoveries, the last at block 13,831,362 (2022); nothing pauses or closes the bridge.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): deposit is open to anyone and sends the NFT to the hot wallet; only a signed withdrawal brings it back, and nothing can be updated. What it holds today does not change the rating.

### Checks

- Ruled out: A way to replace the key: no setHotwallet or setSigner selector, no upgradeTo, and the EIP-1967 implementation slot is empty.
- Ruled out: A path closed for good: neither withdrawal function has a pause, cap or caller check, and the hotwallet is approved on ONFT.
- Ruled out: An empty recovery taken as a match: line 44 rejects a zero signer, and a v=0 withdrawal reverts with signature-invalid.
- Ruled out: A signer account with real code at the block: it holds an EIP-7702 delegation, which keeps recovering; only real code stops it.
- Ruled out: Other addresses running this code: none; the address is the only copy and is not a proxy.
- Ruled out: Funds at the block: the bridge holds no ETH or ONFT, the signer holds no ONFT, and the value header reads 0; nothing pauses or closes the bridge.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
