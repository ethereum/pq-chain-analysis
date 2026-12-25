---
id: cctokendeswap-77917c3e-entry-by-own-signature-only
format: 2
title: Depositors whose accounts take real code cannot wrap their BTC here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves its own account to real code; the owner sends the call, so the depositor
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  name: ccTokenDeSwap
  code: verified
  code_url: https://etherscan.io/address/0x46959d0668fa17613604247978b03eb685d4d694#code
  proxy_of: '0x46959d0668fa17613604247978b03eb685d4d694'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd78d042a7e46d5f31b73cfd27d4f8570bd1d8013'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Change the token repository to a funded account and tell depositors to wrap before moving to real code;
  the proxy admin can upgrade.
evidence_level: source
checks:
- id: owner
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: owner()(address)
  is: '0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866'
  says: the owner at the block is 0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x34c31a8eb47bb08508ed594ce281cc6e03ec9866'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: onlyowner-mod
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 49
  - 50
  has: require(msg.sender == _owner(), "not owner......");
  says: onlyOwner requires the caller to be the owner
  for:
  - what
- id: wrap-onlyowner
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  line: 549
  has: ) public onlyOwner returns (bool) {
  says: wrap carries the onlyOwner modifier
  for:
  - evidence-1
  - justification
  - what
- id: wrap-compare
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 563
  - 565
  has: require(addr == ethAccount, "invalid signature");
  says: the recovered signer must equal the depositing account named in the call
  for:
  - evidence-1
  - justification
  - what
- id: wrap-zero
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  line: 564
  has: require(addr != address(0), "0 address");
  says: an empty recovery is rejected with 0 address
  for:
  - what
- id: ecrecover
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 527
  - 535
  has: return ecrecover(h, v, r, s);
  says: recoverPersonalSignature hashes the text and calls ecrecover directly
  for:
  - evidence-1
  - evidence-2
  - what
- id: personal
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 514
  - 525
  has: '"\x19Ethereum Signed Message:\n",'
  says: personalMessage prefixes the text with the Ethereum signed message header
  for:
  - what
- id: encode
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 493
  - 511
  has: '"wrap ", nativeCoinType, "\nto:", toHexString(receiveCCTokenAddress), "\namt:", uintToString(amt), "\nfee:",
    uintToString(fee), "\nrate:", uintToString(rate), "\ndeadline:", uintToString(deadline), "\naddr:", nativeCoinAddress,
    "\nchainid:", uintToString(id)'
  says: the signed text encodes the recipient, amount, fee, rate, deadline, coin address and chain id
  for:
  - what
- id: no-1271
  selector: '0x46959d0668fa17613604247978b03eb685d4d694'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
- id: no-1271-legacy
  selector: '0x46959d0668fa17613604247978b03eb685d4d694'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-2
- id: wrap-nonowner
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: wrap(address,address,string,string,uint256,uint256,uint256,uint64,bytes32,bytes32,uint8)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - test
  - test
  - 0
  - 0
  - 0
  - 0
  - '0xc0c2c6dae80ebd28c26d306048e328017043f3ac981629e8029aa2b69bfdef7e'
  - '0x4b0526692cc562197b8381d05d4f47a99dcfbe2ede7c83b1aeb7c884a13ab425'
  - 28
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: not owner......
  says: 'a wrap sent by the signing account reverts: it is not the owner'
  for:
  - evidence-3
  - justification
  - what
- id: wrap-owner
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: wrap(address,address,string,string,uint256,uint256,uint256,uint64,bytes32,bytes32,uint8)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - test
  - test
  - 0
  - 0
  - 0
  - 0
  - '0xc0c2c6dae80ebd28c26d306048e328017043f3ac981629e8029aa2b69bfdef7e'
  - '0x4b0526692cc562197b8381d05d4f47a99dcfbe2ede7c83b1aeb7c884a13ab425'
  - 28
  from: '0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866'
  is: true
  says: the owner's wrap with another account's valid signature succeeds
  for:
  - evidence-3
  - what
- id: wrap-wrong-account
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: wrap(address,address,string,string,uint256,uint256,uint256,uint64,bytes32,bytes32,uint8)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - test
  - test
  - 0
  - 0
  - 0
  - 0
  - '0xc0c2c6dae80ebd28c26d306048e328017043f3ac981629e8029aa2b69bfdef7e'
  - '0x4b0526692cc562197b8381d05d4f47a99dcfbe2ede7c83b1aeb7c884a13ab425'
  - 28
  from: '0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866'
  reverts_with: invalid signature
  says: the same signature fails when the named depositing account is another address
  for:
  - evidence-1
- id: wrap-empty
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: wrap(address,address,string,string,uint256,uint256,uint256,uint64,bytes32,bytes32,uint8)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - test
  - test
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866'
  reverts_with: 0 address
  says: a zero signature recovers nothing and reverts with 0 address
  for:
  - notes
- id: wrapseq
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: wrapSeq()(uint256)
  is: 2
  says: wrapSeq is 2 at the block, so one wrap has been processed
  for:
  - notes
- id: orders
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: getUnWrapOrderNum()(uint256)
  is: 3
  says: three unwrap orders exist at the block
  for:
  - notes
- id: paused
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: setup
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: setup(address,string,address,address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - x
  - '0x2222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333'
  is: false
  says: setup returns false because wrapSeq is already set; it cannot re-initialize
  for:
  - notes
- id: repo
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: cctokenRepository()(address)
  is: '0x4308A539B5204516C4ee6D133B5F74A442F48B4C'
  says: the token repository at the block is 0x4308A539B5204516C4ee6D133B5F74A442F48B4C
  for:
  - what
- id: repo-balance
  call: '0xef206fefe1c7506a8aa2cb39597ae3263204416d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4308A539B5204516C4ee6D133B5F74A442F48B4C'
  is: 0
  says: the token repository holds no ccBTC at the block
  for:
  - action
  - what
- id: cctoken
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: cctoken()(address)
  is: '0xef206FEfE1c7506A8Aa2CB39597AE3263204416D'
  says: the wrapped token at the block is 0xef206FEfE1c7506A8Aa2CB39597AE3263204416D
  for:
  - what
- id: symbol
  call: '0xef206fefe1c7506a8aa2cb39597ae3263204416d'
  fn: symbol()(string)
  is: ccBTC
  says: the wrapped token's symbol is ccBTC
  for:
  - what
- id: mint
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 574
  - 581
  has: cctoken.transferFrom(
  says: wrap transfers the token from the repository to the recipient
  for:
  - what
- id: setter
  source: '0x46959d0668fa17613604247978b03eb685d4d694'
  file: ccTokenDeSwap.sol
  lines:
  - 387
  - 393
  has: function _cctokenRepositorySet(address newRepository)
  says: the owner can change the token repository
  for:
  - action
  - what
- id: admin
  call: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: admin()(address)
  from: '0xd78d042a7e46d5f31b73cfd27d4f8570bd1d8013'
  is: '0xd78d042a7e46d5f31b73cfd27d4f8570bd1d8013'
  says: the proxy admin at the block is 0xd78d042a7e46d5f31b73cfd27d4f8570bd1d8013
  for:
  - action
- id: upgrade
  selector: '0x77917c3e73dda3a3a9db686c94f5a176a0e60c31'
  fn: upgradeTo(address)
  says: the proxy runtime code holds the upgradeTo selector
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets the signer's own account vouch; warming only changes the recovery price
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77917c3e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ccTokenDeSwap proxy (implementation 0x46959d06): wrap is onlyOwner (the owner is a code-less account)
    and recovers the depositor''s ECDSA signature with recoverPersonalSignature (ecrecover), requiring it to equal
    the depositing account; the owner sends, so a depositor whose account takes real code cannot vouch; no ERC-1271
    selector; the repository 0x4308a539 holds 0 ccBTC, so a positive wrap reverts until funded or changed; the proxy
    admin can upgrade. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s
    ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (the owner) sends the checking call,
    which the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter agreed with
    no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ccTokenDeSwap proxy (impl 0x46959d06): wrap (537-590) is onlyOwner (owner 0x34c31a8e is a code-less EOA), recoverPersonalSignature (527-535) calls ecrecover and requires it to equal the depositing account; no ERC-1271 selector; repository 0x4308a539 holds 0 ccBTC so wrap reverts until funded or changed; admin 0xd78d042a can upgrade; holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (owner sends, depositor cannot vouch)."
  claims: "ad763c9ead655d2141fdec64448317150dc19e6fb0103a2a10b225754ca22406"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and is paid nothing on chain, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "56f3391f9cd02c678f7f81ff52b6ac477bddccd6abe7d96fe65e12597e6f20ad"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wrap-onlyowner shows only the owner sends wrap and nothing on chain pays it, so the depositor cannot vouch: no-vouch holds"
  claims: "56f3391f9cd02c678f7f81ff52b6ac477bddccd6abe7d96fe65e12597e6f20ad"
related: []
---

## What happens

This contract pays ccBTC from a repository on an owner-sent, depositor-signed wrap. The owner alone sends it: an account with real code cannot have its wrap processed, warming does not help, and it cannot send the call to vouch. The repository holds no ccBTC, so wrap fails until funded or changed.

## Evidence

- [wrap](https://etherscan.io/address/0x46959d0668fa17613604247978b03eb685d4d694#code) is owner-only, recovers the signer with ECDSA, and requires it to equal the depositing account.
- [recoverPersonalSignature](https://etherscan.io/address/0x46959d0668fa17613604247978b03eb685d4d694#code) calls ecrecover directly; the runtime code has no ERC-1271 check.
- The [owner](https://etherscan.io/address/0x77917c3e73dda3a3a9db686c94f5a176a0e60c31) is the only caller of wrap: a call sent by the signer reverts, and the same call from the owner succeeds.

## Reviewer notes

### Mechanism

wrap (ccTokenDeSwap.sol lines 537-590) is onlyOwner (line 549; modifier lines 49-52). It hashes personalMessage(text) (514-525) and calls ecrecover directly in recoverPersonalSignature (527-535). It requires the recovered address to be nonzero (564) and equal to ethAccount (565), then increments wrapSeq and pulls cctokens from cctokenRepository to receiveCCTokenAddress (567-581). At block 26,438,999 the proxy's owner is 0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866 (no code), wrapSeq is 2, and cctokenRepository 0x4308A539B5204516C4ee6D133B5F74A442F48B4C holds no ccBTC, so a positive wrap reverts on transferFrom until it is funded or the owner calls _cctokenRepositorySet (387-393). Under EIP-8151 ecrecover returns empty for an account with real code (an EIP-7702 delegation still recovers), so addr is address(0) and line 564 reverts. Only the owner can send wrap, which pays ccBTC to the depositor and nothing to the owner; the fee it deducts was taken on the other chain, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act: wrap alone sends cctokens from the repository to a recipient (574-581); unWrap moves the caller's cctokens in (705-736), cancelUnWrapOrder only refunds a request (774-792).
- Ruled out: a closed path: wrapSeq is 2, getUnWrapOrderNum is 3, paused is false, wrap has no pause modifier, and the owner is a code-less account that passes the gate (wrapseq, orders, paused).
- Ruled out: re-initialization: setup returns false because wrapSeq is set (setup); transferOwnership is onlyOwner and pendingOwner is zero.
- Ruled out: a signature rechecked later: it is checked in the same call that transfers the cctokens (563-581); nothing is stored.
- Ruled out: a signer who can send the call: wrap is onlyOwner and the owner 0x34c31A8EB47BB08508ed594cE281Cc6e03ec9866 has no code; a wrap sent by the signing account 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 reverts 'not owner......' (wrap-nonowner), the owner's succeeds (wrap-owner).
- Ruled out: an empty repository: it holds no ccBTC at the block (repo-balance), so a positive wrap reverts 'insufficient balance', but the owner can change it (_cctokenRepositorySet, 387-393) and it is an account without code.
- Ruled out: a wrong comparison: a valid signature for ethAccount 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 succeeds from the owner (wrap-owner) but reverts 'invalid signature' for another ethAccount (wrap-wrong-account).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: the owner sends the call and is paid nothing on chain, so it stays no-vouch.
