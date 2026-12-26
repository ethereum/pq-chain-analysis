---
id: bridgecontract-87c2ac8f-fixed-signer
format: 2
title: Users' voucher withdrawals stop if the fixed hotwallet takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the fixed hotwallet takes real code; voucher holders cannot make it vouch and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the hotwallet's account free of real code while vouchers remain, or deploy a new bridge with a replaceable
  signer.
evidence_level: source
checks:
- id: hotwallet-const
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 15
  has: address constant hotwallet = address(0xf3F78a32B36299364aCa311aDF3b9EB91FdDABE6);
  says: the signer is the constant hotwallet fixed in the code
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ecrecover
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 43
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: checkSignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero-fails
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 44
  has: require(signer != address(0), "signature-invalid");
  says: an empty recovery reverts the check with signature-invalid
  for:
  - justification
  - what
- id: compare
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 46
  has: return hotwallet == signer;
  says: the recovered address must equal the constant hotwallet
  for:
  - evidence-1
  - what
- id: sender-bound
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 42
  has: bytes32 _hash = keccak256(abi.encodePacked(CONTRACT_VERSION, _timestamp, msg.sender, _requestID, _tokenID));
  says: the voucher names msg.sender, so the voucher holder sends the call
  for:
  - justification
  - what
- id: timestamp
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 41
  has: require(_timestamp >= block.timestamp, "signature-expired");
  says: a voucher needs a signed timestamp at or after the block's
  for:
  - notes
- id: withdraw-check
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 117
  has: require(checkSignature(timestamp, withdrawID, tokenID, _r, _s, _v), "bad-signature");
  says: withdraw requires the hotwallet's voucher
  for:
  - evidence-1
  - what
- id: withdraw-send
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 118
  has: _withdrawFromHotwallet(msg.sender, tokenID, withdrawID);
  says: withdraw transfers the token from the hotwallet to the caller
  for:
  - evidence-1
  - what
  - whose
- id: lazy-check
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 130
  has: require(checkSignature(timestamp, withdrawID, 0, _r, _s, _v), "bad-signature");
  says: lazyWithdraw requires the hotwallet's voucher
  for:
  - evidence-1
  - what
- id: lazy-send
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  lines:
  - 129
  - 131
  has: _withdrawFromHotwallet(msg.sender, IERC721(contr).mint(hotwallet, tokenURI), withdrawID);
  says: lazyWithdraw mints a token to the hotwallet and sends it to the caller
  for:
  - evidence-1
  - what
  - whose
- id: send-path
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  lines:
  - 98
  - 106
  has: IERC721(contr).transferFrom(hotwallet, receiver, tokenID);
  says: the payout calls the NFT contract only; the hotwallet's code never runs
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  file: contracts/Bridge.sol
  line: 94
  has: IERC721(contr).transferFrom(msg.sender, hotwallet, tokenID);
  says: deposit moves the caller's token into the hotwallet
  for:
  - what
  - whose
- id: hotwallet-code
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the hotwallet's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: hotwallet-nonce
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 1145
  says: the hotwallet has sent 1,145 transactions
  for:
  - evidence-2
- id: hotwallet-balance
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 966
  says: the hotwallet holds 966 Blockparty NFTs at the block
  for:
  - evidence-2
  - what
  - whose
- id: nft-name
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: name()(string)
  is: Blockparty
  says: the NFT collection is Blockparty
  for:
  - evidence-2
  - what
  - whose
- id: nft-owner
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the hotwallet also owns the Blockparty NFT contract
  for:
  - action
- id: contract-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: contract-nft
  call: '0x2fb704d243cfa179ffad4d87acb1d36bcf243a44'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  is: 0
  says: the contract holds no BNFT at the block
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: no-proxy
  storage: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: all-gas
  bytecode: '0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2'
  has: 5afa
  says: the recovery call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87c2ac8f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeContract is a PQ-17 migration notice (INFORMATIONAL, funds-locked, whose users): withdraw and
    lazyWithdraw check an ECDSA voucher against the constant hotwallet 0xf3f7...abe6; the hotwallet holds 966 Blockparty
    NFTs at the block, no setter and no ERC-1271. Users send and cannot make the hotwallet vouch, so unfixed third-party.
    Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and lazyWithdraw check an ECDSA voucher against the fixed hotwallet, which holds 966 Blockparty NFTs; users cannot make it vouch, so unfixed third-party; all checks pass."
  claims: "cf2324a79795b4684749572ada12cec8dc73fdbc5f8df233bf4fce4c6ba8a4a1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "737956440e0415f929b82695e236360c0197782d7ad6911fff201625c4594152"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and header facts re-ran ok, no other card covers this issue; the hotwallet sending the NFTs itself is the signer acting, not a fix: CRITICAL by R3/R4."
  claims: "737956440e0415f929b82695e236360c0197782d7ad6911fff201625c4594152"
related: []
---

## What happens

Users withdraw NFTs from a fixed hotwallet with its ECDSA voucher in withdraw or lazyWithdraw; deposit sends tokens there. It holds 966 Blockparty NFTs at the block. If its account takes real code, ecrecover returns nothing, vouchers revert, and users cannot make it vouch. EIP-7702 delegations work.

## Evidence

- [checkSignature](https://etherscan.io/address/0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2#code) recovers the voucher with ecrecover and accepts it only when it equals the constant hotwallet; withdraw and lazyWithdraw require it before releasing a token to the caller.
- The [hotwallet](https://etherscan.io/address/0xf3F78a32B36299364aCa311aDF3b9EB91FdDABE6) has no code, has sent 1,145 transactions, and holds 966 Blockparty NFTs at the block; this contract holds no ETH or BNFT.
- The [contract](https://etherscan.io/address/0x87c2ac8f8d903d0092175ae889bc4c7231a25cf2#code) has no ERC-1271 selector, no upgrade function and an empty implementation slot; its source declares the hotwallet as a constant.

## Reviewer notes

### Mechanism

checkSignature (Bridge.sol lines 33-47) requires the signed timestamp to be at or after the block's, hashes CONTRACT_VERSION, the timestamp, msg.sender, the request id and the token id, calls ecrecover with all remaining gas, requires the result not to be address(0) and returns hotwallet == signer. hotwallet is the constant at line 15, 0xf3f78a32b36299364aca311adf3b9eb91fddabe6. withdraw (108-119) and lazyWithdraw (121-132) require checkSignature and call _withdrawFromHotwallet (98-106), which transfers the token from the hotwallet to msg.sender; lazyWithdraw mints a token to the hotwallet first. No function writes hotwallet; the contract is not a proxy and has no upgrade function. Because the hash names msg.sender, the voucher holder sends the call. Under EIP-8151, once the hotwallet's account has real code, ecrecover returns nothing, require(signer != address(0)) reverts with signature-invalid, and every voucher fails, so the 966 NFTs it holds cannot be claimed through this contract. The voucher holder loses, not the signer, and the holder cannot make the hotwallet's code run to vouch in that transaction, so the amended text does not cover it (third-party). At the block the hotwallet has no code, has sent 1,145 transactions and holds 966 Blockparty NFTs; this contract holds no ETH or BNFT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkSignature calls ecrecover directly (line 43) and the runtime code has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a setter or upgrade for the hotwallet: it is a constant (line 15), the EIP-1967 implementation slot is empty, and upgradeTo(address) is absent.
- Ruled out: a gas amount fixed in the code: the single STATICCALL is preceded by GAS (5afa), so the recovery forwards all remaining gas.
- Ruled out: a closed or dormant path: withdraw and lazyWithdraw have no pause, cap or window; their only guards are an unused withdraw id, a timestamp at or after the block's and the voucher.
- Ruled out: a signature another party already acted on (a rated finding): the voucher is checked in the same call that transfers the token; nothing is re-checked later.
- Ruled out: a direct path without the voucher: _withdrawFromHotwallet is internal and is called only by withdraw and lazyWithdraw.
- Ruled out: a key that is another address: the constant compared at line 46 is the address of the hotwallet checked above, and it has no code at the block.
- Ruled out: copies or another address in use: the dossier lists no copy of this code, and the address is not a proxy.
- Ruled out: funds in this contract: it holds no ETH and no BNFT at the block; the 966 NFTs are in the hotwallet.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
