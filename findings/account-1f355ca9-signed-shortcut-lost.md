---
id: account-1f355ca9-signed-shortcut-lost
format: 2
title: Holder taking real code without ERC-1271 loses this account's signatures
status: confirmed
severity: INFORMATIONAL
justification: Only signatures stop, only if the holder takes real code without ERC-1271; its direct executeCall
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  name: Account
  code: verified
  code_url: https://etherscan.io/address/0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12#code
  copies: 3
  family: f8ef9f8842bb12d5daa28ec1b7a9861d
  admin: '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell pass holders to give new account code ERC-1271, or to act through executeCall, before their accounts
  take real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  has: 363d3d373d3d3d363d73b1c9c767dbd0ad091abc727aab5c2fd79f1016925af43d82803e903d91602b57fd5bf3
  says: the address is a fixed minimal proxy that delegates every call to 0xb1c9c767
  for:
  - notes
- id: ctx
  bytecode: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  has: 000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020934529e0ef0343101868f5aadbf03ce1789b3e00000000000000000000000000000000000000000000000000000000000000b8
  says: the data appended to the proxy names chain 1, collection 0x20934529 and token 184
  for:
  - what
- id: size
  code: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  is: contract
  bytes: 142
  says: 'the runtime is 142 bytes: the 45-byte proxy, a stop byte and 96 bytes of context'
  for:
  - notes
- id: impl-1271
  selector: '0xb1c9c767dbd0ad091abc727aab5c2fd79f101692'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has isValidSignature
  for:
  - notes
- id: impl-exec
  selector: '0xb1c9c767dbd0ad091abc727aab5c2fd79f101692'
  fn: executeCall(address,uint256,bytes)
  says: the implementation has executeCall
  for:
  - notes
- id: impl-stake
  selector: '0xb1c9c767dbd0ad091abc727aab5c2fd79f101692'
  fn: postUnstakeForCycle(uint256)
  says: the implementation has this Account's own staking functions
  for:
  - notes
- id: ivs
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/Account.sol
  lines:
  - 460
  - 484
  has: SignatureChecker.isValidSignatureNow(_owner, hash, signature)
  says: isValidSignature returns the magic value when the executor or the account's owner signed, and nothing while
    locked
  for:
  - evidence-1
  - what
- id: owner-src
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/Account.sol
  lines:
  - 525
  - 533
  has: return IERC721(tokenCollection).ownerOf(tokenId);
  says: the account's owner is whoever holds the token named in the proxy's context
  for:
  - evidence-1
  - what
- id: sc
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 24
  - 29
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: OpenZeppelin 4.9 SignatureChecker tries ECDSA first and asks the signer through ERC-1271 only when that
    fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature; ecrecover is called with all gas
  for:
  - justification
  - what
- id: exec-src
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/Account.sol
  lines:
  - 260
  - 269
  has: if (msg.sender != _owner) revert NotAuthorized();
  says: executeCall lets the owner make any call from the account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setexec
  source: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  file: erc6551-token-bound-account/contracts/Account.sol
  lines:
  - 393
  - 400
  has: executor[_owner] = _executionModule;
  says: setExecutor is a direct call by the owner
  for:
  - notes
- id: owner
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: owner()(address)
  is: '0x1A897fE190E81F46f113596688CE31FD6A81cd6e'
  says: the account's owner is 0x1a897fe1
  for:
  - what
- id: token
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: token()(address,uint256)
  is:
  - '0x20934529e0ef0343101868F5aadbf03ce1789b3E'
  - '184'
  says: the account belongs to token 184 of collection 0x20934529
  for:
  - what
- id: nft-name
  call: '0x20934529e0ef0343101868f5aadbf03ce1789b3e'
  fn: name()(string)
  is: Genesis Gold EcoSphere Pass
  says: the collection is Genesis Gold EcoSphere Pass
  for:
  - what
- id: holder
  call: '0x20934529e0ef0343101868f5aadbf03ce1789b3e'
  fn: ownerOf(uint256)(address)
  args:
  - '184'
  is: '0x1A897fE190E81F46f113596688CE31FD6A81cd6e'
  says: pass 184 is held by 0x1a897fe1
  for:
  - what
- id: holder-eoa
  code: '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
  is: empty
  says: 'the holder''s account has no code: a plain key'
  for:
  - notes
- id: holder-nonce
  nonce: '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
  is: 4
  says: the holder's account has sent 4 transactions
  for:
  - notes
- id: executor
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: executor(address)(address)
  args:
  - '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
  is: '0x0000000000000000000000000000000000000000'
  says: no executor is set for the holder
  for:
  - what
- id: unlocked
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: unlockTimestamp()(uint256)
  is: '0'
  says: the account is not locked
  for:
  - what
- id: not-destroyed
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: isDestroyed()(bool)
  is: false
  says: the account has not been destroyed
  for:
  - what
- id: vault-name
  call: '0x6092b5ee92042d218cad9223346684a1fbc078aa'
  fn: name()(string)
  is: VAULT GOLD
  says: 0x6092b5ee is the VAULT GOLD token
  for:
  - what
- id: vault-listed
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  fn: userDepositedTokenAddresses(uint256)(address)
  args:
  - '0'
  is: '0x6092b5Ee92042d218cAd9223346684A1FBC078aA'
  says: VAULT GOLD is the first token deposited into the account
  for:
  - notes
- id: vault-bal
  call: '0x6092b5ee92042d218cad9223346684a1fbc078aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  is: '15000000000000000000'
  says: the account holds 15 VAULT (18 decimals)
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: sim-garbage
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature that does not recover the holder is refused at the block
  for:
  - notes
- id: sim-1271
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1a897fe190e81f46f113596688ce31fd6a81cd6e':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'with code at the holder that answers ERC-1271, the same signature is accepted: the account asks the holder''s
    code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sim-no1271
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1a897fe190e81f46f113596688ce31fd6a81cd6e':
      code: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with code at the holder that does not answer ERC-1271, it is refused
  for:
  - evidence-1
  - justification
  - what
- id: sim-exec
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x9e5d4c490000000000000000000000006092b5ee92042d218cad9223346684a1fbc078aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000001a897fe190e81f46f113596688ce31fd6a81cd6e0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: the holder moves 1 VAULT out of the account by direct executeCall at the block
  for:
  - action
  - evidence-2
  - what
- id: sim-exec-code
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x9e5d4c490000000000000000000000006092b5ee92042d218cad9223346684a1fbc078aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000001a897fe190e81f46f113596688ce31fd6a81cd6e0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a897fe190e81f46f113596688ce31fd6a81cd6e'
  override:
    '0x1a897fe190e81f46f113596688ce31fd6a81cd6e':
      code: '0x00'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: the same direct executeCall succeeds with code at the holder
  for:
  - action
  - justification
  - what
- id: sim-exec-other
  call: '0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12'
  data: '0x9e5d4c490000000000000000000000006092b5ee92042d218cad9223346684a1fbc078aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000001a897fe190e81f46f113596688ce31fd6a81cd6e0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xea8e4eb5'
  says: executeCall from another account reverts with NotAuthorized()
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1f355ca9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Account 0x1f355ca9 is a 142-byte minimal proxy to 0xb1c9c767 (ERC-6551-style token-bound account).
    Its appended context names chain 1, Genesis Gold EcoSphere Pass collection 0x20934529, token 184. isValidSignature
    checks the signature of the pass holder (plain key 0x1a897fe1; no executor is set) using OpenZeppelin 4.9 SignatureChecker.
    That tries ECDSA first and falls back to ERC-1271. Nobody can rotate this key: it moves only when the pass changes
    hands. The account is live at block 26438999: not locked, not destroyed. It holds 15 VAULT and no ETH. The holder''s
    direct executeCall does the same act without a signature (simulated, including with code at the holder). Rated
    INFORMATIONAL as a signed shortcut lost without ERC-1271 (PQ-19), moved from the stored-key issue (PQ-17). The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish the live holder-signature path, ERC-1271 fallback and surviving direct executeCall; no duplicate is filed."
  claims: "58c28b5c66c08bb761698923fbc764c5cb74651f90d381bb96d17a857111e5b1"
related: []
---

## What happens

This account belongs to whoever holds Genesis Gold EcoSphere Pass 184; it holds 15 VAULT and no ETH. It signs for the holder by ECDSA first, then asks the holder through ERC-1271. A holder whose account takes real code without ERC-1271 loses that; direct executeCall still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12#code) checks the pass holder's signature by ECDSA first, then asks the holder's ERC-1271 (OpenZeppelin 4.9).
- [executeCall](https://etherscan.io/address/0x1f355ca922a345f4b2f64a0af1a4b0f77ae3ae12#code) lets the pass holder make any call from the account directly, with no signature.

## Reviewer notes

### Mechanism

The address is a 142-byte minimal proxy to 0xb1c9c767 with appended context: chain 1, collection 0x20934529 (Genesis Gold EcoSphere Pass), token 184. owner() (Account.sol lines 525-533) returns ownerOf(184), today the plain key 0x1a897fe1. isValidSignature (lines 460-484) returns nothing while locked (unlockTimestamp is 0), then checks the executor's signature if one is set (none is), then the owner's, both through OpenZeppelin 4.9 SignatureChecker.isValidSignatureNow (lines 24-29). That tries ECDSA.tryRecover first; under EIP-8151 a holder with real code recovers zero, tryRecover reports InvalidSignature (ECDSA lines 139-141), and the library then calls the holder's isValidSignature with the full signature. Simulated at the block: code at the holder that answers ERC-1271 is accepted, code that does not is refused. An EIP-7702 delegation still recovers. executeCall (lines 260-269) needs no signature: the owner calls it and the account makes any call; simulated with code at the holder, it still moves VAULT out. So a holder that takes real code without ERC-1271 loses only signatures made in the account's name and keeps direct control.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a stored signer to rotate: the key is whoever holds pass 184 (owner(), lines 525-533); the executor that setExecutor stores is unset, and setExecutor is the holder's own direct call.
- Ruled out: an ERC-1271-first check: this is SignatureChecker 4.9, which tries ECDSA first (lines 24-29); it falls back to ERC-1271, so the notice is limited to code without ERC-1271.
- Ruled out: a closed path: the account is not locked, not destroyed, and its holder is a plain key.
- Ruled out: the cross-chain path: the context names chain 1, so executeCrossChainCall reverts and no cross-chain executor is asked.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas (ECDSA line 139).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
