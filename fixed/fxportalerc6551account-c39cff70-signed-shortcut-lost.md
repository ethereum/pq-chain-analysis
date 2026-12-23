---
id: fxportalerc6551account-c39cff70-signed-shortcut-lost
format: 2
title: Lil Noun 3942 holder taking real code without ERC-1271 loses its signatures
status: confirmed
severity: INFORMATIONAL
justification: Only signatures stop, only if the holder takes real code without ERC-1271; its direct execute still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  name: FxPortalERC6551Account
  code: verified
  code_url: https://etherscan.io/address/0xc39cff7013eedd7ddeaf3101398fa28fa4c67498#code
  copies: 2
  family: 2eea782a252f91fe16c42fb393bc0b43
  admin: '0xa75b7833c78eba62f1c5389f811ef3a7364d44de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell the Lil Noun 3942 holder to give new account code ERC-1271, or to act through execute, before the account
  takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  has: 363d3d373d3d3d363d73c5e9da6ce5b5a93aa3f76a2487410c4f0bd91c185af43d82803e903d91602b57fd5bf3
  says: the address is a fixed minimal proxy that delegates every call to 0xc5e9da6c
  for:
  - notes
- id: ctx
  bytecode: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  has: 00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b10701bfd7bfedc47d50562b76b436fbb5bdb3b0000000000000000000000000000000000000000000000000000000000000f66
  says: the data appended to the proxy names chain 1, collection 0x4b10701b and token 3942
  for:
  - what
- id: size
  code: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  is: contract
  bytes: 173
  says: 'the runtime is 173 bytes: the 45-byte proxy, a 32-byte salt and 96 bytes of context'
  for:
  - notes
- id: impl-1271
  selector: '0xc5e9da6ce5b5a93aa3f76a2487410c4f0bd91c18'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has isValidSignature
  for:
  - notes
- id: impl-exec
  selector: '0xc5e9da6ce5b5a93aa3f76a2487410c4f0bd91c18'
  fn: execute(address,uint256,bytes,uint256)
  says: the implementation has execute
  for:
  - notes
- id: impl-fx
  selector: '0xc5e9da6ce5b5a93aa3f76a2487410c4f0bd91c18'
  fn: processMessageFromRoot(uint256,address,bytes)
  says: the implementation has the FxPortal account's processMessageFromRoot
  for:
  - notes
- id: ivs
  source: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  file: src/examples/simple/SimpleERC6551Account.sol
  lines:
  - 45
  - 57
  has: SignatureChecker.isValidSignatureNow(owner(), hash, signature)
  says: isValidSignature returns the magic value when the account's owner signed
  for:
  - evidence-1
  - what
- id: owner-src
  source: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  file: src/examples/simple/SimpleERC6551Account.sol
  lines:
  - 77
  - 82
  has: return IERC721(tokenContract).ownerOf(tokenId);
  says: the account's owner is whoever holds the token named in the proxy's context, on chain 1
  for:
  - evidence-1
  - what
- id: sc
  source: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 30
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: OpenZeppelin 4.8 SignatureChecker tries ECDSA first and asks the signer through ERC-1271 with the full signature
    when that fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature; ecrecover is called with all gas
  for:
  - justification
  - what
- id: exec-src
  source: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  file: src/examples/simple/SimpleERC6551Account.sol
  lines:
  - 17
  - 35
  has: require(_isValidSigner(msg.sender), "Invalid signer");
  says: execute lets the owner make any call from the account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  fn: owner()(address)
  is: '0xa75b7833c78EBA62F1C5389f811ef3A7364D44DE'
  says: the account's owner is 0xa75b7833
  for:
  - what
- id: token
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  fn: token()(uint256,address,uint256)
  is:
  - '1'
  - '0x4b10701Bfd7BFEdc47d50562b76b436fbB5BdB3B'
  - '3942'
  says: the account belongs to token 3942 of collection 0x4b10701b on chain 1
  for:
  - what
- id: nft-name
  call: '0x4b10701bfd7bfedc47d50562b76b436fbb5bdb3b'
  fn: name()(string)
  is: LilNoun
  says: the collection is LilNoun
  for:
  - what
- id: holder
  call: '0x4b10701bfd7bfedc47d50562b76b436fbb5bdb3b'
  fn: ownerOf(uint256)(address)
  args:
  - '3942'
  is: '0xa75b7833c78EBA62F1C5389f811ef3A7364D44DE'
  says: Lil Noun 3942 is held by 0xa75b7833
  for:
  - what
- id: holder-eoa
  code: '0xa75b7833c78eba62f1c5389f811ef3a7364d44de'
  is: empty
  says: 'the holder''s account has no code: a plain key'
  for:
  - what
- id: holder-nonce
  nonce: '0xa75b7833c78eba62f1c5389f811ef3a7364d44de'
  is: 425
  says: the holder's account has sent 425 transactions
  for:
  - notes
- id: state
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  fn: state()(uint256)
  is: '2'
  says: the account's state counter, raised by each execute, is 2
  for:
  - notes
- id: fxchild
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  fn: fxChild()(address)
  is: '0x8397259c983751DAf40400790063935a11afa28a'
  says: processMessageFromRoot accepts calls only from 0x8397259c
  for:
  - notes
- id: fxchild-code
  code: '0x8397259c983751daf40400790063935a11afa28a'
  is: empty
  says: 0x8397259c has no code on this chain
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: sim-garbage
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature that does not recover the holder is refused at the block
  for:
  - what
- id: sim-1271
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa75b7833c78eba62f1c5389f811ef3a7364d44de':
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
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa75b7833c78eba62f1c5389f811ef3a7364d44de':
      code: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with code at the holder that does not answer ERC-1271, it is refused
  for:
  - evidence-1
  - justification
  - what
- id: sim-exec
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x74420f4c000000000000000000000000a75b7833c78eba62f1c5389f811ef3a7364d44de0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa75b7833c78eba62f1c5389f811ef3a7364d44de'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the holder makes a call from the account by direct execute at the block
  for:
  - action
  - evidence-2
  - what
- id: sim-exec-code
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x74420f4c000000000000000000000000a75b7833c78eba62f1c5389f811ef3a7364d44de0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa75b7833c78eba62f1c5389f811ef3a7364d44de'
  override:
    '0xa75b7833c78eba62f1c5389f811ef3a7364d44de':
      code: '0x00'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the same direct execute succeeds with code at the holder
  for:
  - action
  - justification
  - what
- id: sim-exec-other
  call: '0xc39cff7013eedd7ddeaf3101398fa28fa4c67498'
  data: '0x74420f4c000000000000000000000000a75b7833c78eba62f1c5389f811ef3a7364d44de0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Invalid signer
  says: execute from another account reverts with Invalid signer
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
- who: r-c39cff70, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FxPortalERC6551Account 0xc39cff70 is a 173-byte ERC-6551 account proxy to 0xc5e9da6c, bound to LilNoun
    0x4b10701b token 3942 on chain 1. Its owner() is the token''s holder, at block 26438999 the plain key 0xa75b7833
    (nonce 425). isValidSignature passes owner() to OpenZeppelin 4.8 SignatureChecker, which tries ECDSA first and
    then asks the holder through ERC-1271 with the full signature. Simulations: a holder whose code answers ERC-1271
    is accepted, and one whose code does not is refused. execute is a direct call by the holder with no signature.
    It works with code at the holder and reverts for anyone else. state() is 2. The account holds no ETH. Nothing
    stores a signer, so nobody rotates one: whoever holds the NFT controls the account. The account is live. Re-filed
    as PQ-19 signed-shortcut-lost, INFORMATIONAL, confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish live holder signatures, their loss after migration without ERC-1271, and surviving direct execute; no duplicate is filed."
  claims: "ec11bf919b30ba4853d3dcd4954b2e315e6ad1acf192e3925916672965d6f90d"
related: []
---

## What happens

This account belongs to whoever holds Lil Noun 3942, today a plain key; it holds no ETH. It signs for the holder by ECDSA first, then asks the holder through ERC-1271. A holder whose account takes real code without ERC-1271 loses that; direct execute still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc39cff7013eedd7ddeaf3101398fa28fa4c67498#code) checks the Lil Noun holder's signature by ECDSA first, then asks the holder's ERC-1271 (OpenZeppelin 4.8).
- [execute](https://etherscan.io/address/0xc39cff7013eedd7ddeaf3101398fa28fa4c67498#code) lets the holder make any call from the account directly, with no signature.

## Reviewer notes

### Mechanism

The address is a 173-byte ERC-6551 account proxy: a 45-byte minimal proxy to 0xc5e9da6c, a zero salt, and context naming chain 1, LilNoun 0x4b10701b and token 3942. token() reads that context; owner() (SimpleERC6551Account.sol lines 77-82) returns ownerOf(3942), today the plain key 0xa75b7833. isValidSignature (lines 45-57) passes owner() to OpenZeppelin 4.8 SignatureChecker.isValidSignatureNow (lines 30-40), which tries ECDSA.tryRecover first and, if that does not return the owner, calls the owner's isValidSignature with the full signature. Under EIP-8151 a holder with real code recovers zero, which tryRecover reports as an invalid signature (ECDSA lines 152-154), so the library asks the holder's code. Simulated at the block: with code at the holder that answers ERC-1271 the account returns the magic value; with code that does not, it returns zero. execute (lines 17-35) requires msg.sender to be the owner and makes any call; simulated from the holder, with and without code there, it succeeds, and from another account it reverts with Invalid signer. state() is 2. processMessageFromRoot accepts only calls from fxChild 0x8397259c, which has no code on this chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored signer to rotate: the key is whoever holds Lil Noun 3942 (owner(), lines 77-82); nothing stores a signer.
- Ruled out: an ERC-1271-first check: this is SignatureChecker 4.8, which tries ECDSA first (lines 30-40); it falls back to ERC-1271 with the full signature, so the notice is limited to code without ERC-1271.
- Ruled out: a closed path: the context names chain 1, so owner() returns the token's holder, a plain key.
- Ruled out: the cross-chain path: processMessageFromRoot checks no signature and requires the caller to be fxChild 0x8397259c, which has no code here.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas (ECDSA line 152).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
