---
id: solidmemes-6f35fbb5-signed-shortcut-lost
format: 2
title: SolidMemes holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path, and only after moving its own account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  name: SolidMemes
  code: verified
  code_url: https://etherscan.io/address/0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48a4019b67bc5416eeba3e93b98cf35ae72c24e1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve and transfer by direct call; their signed relayed
  requests stop working.
evidence_level: source
checks:
- id: metatx-recover
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify() requires the named user to be non-zero and equal to the address ecrecover returns, with no other
    way to accept a signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: metatx-call
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 64
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction runs the relayed call on the contract only after verify() passes, with the user's
    address appended
  for:
  - evidence-1
  - what
- id: metatx-sender
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: the acting user is the appended address on a relayed call and msg.sender on a direct call
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: sender-override
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: contracts/ERC721Tradable.sol
  lines:
  - 95
  - 102
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the ContextMixin sender, used by every token function
  for:
  - notes
- id: direct-approve
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve accepts the token owner as the caller, directly or relayed
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the owner or an approved caller, directly or relayed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve-all
  source: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller, directly or relayed
  for:
  - notes
- id: metatx-selector
  selector: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed entry point
  for:
  - notes
- id: no-1271
  selector: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-withdraw
  selector: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: withdraw()
  absent: true
  says: the code has no withdraw() function
  for:
  - notes
- id: has-code
  code: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  is: contract
  says: the address holds contract code at the block
  for:
  - notes
- id: owner
  call: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: owner()(address)
  is: '0x48a4019b67bc5416eeba3e93b98cf35ae72c24e1'
  says: who can mint at the block
  for:
  - notes
- id: supply
  call: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: totalSupply()(uint256)
  is: 9
  says: nine tokens are minted at the block, so holders exist
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  is: 0
  says: the ETH the contract holds at the block
  for:
  - notes
- id: self-nfts
  call: '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67'
  is: 0
  says: how many of its own tokens the contract holds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6f35fbb5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. SolidMemes (verified ERC-721): the relayed executeMetaTransaction is the signed path; approve and
    transfers stay direct; 9 tokens minted. Refuter agreed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() accepts only ecrecover == userAddress (NativeMetaTransaction.sol:96-104), no 1271; approve/transferFrom act for _msgSender, so direct calls stay (ERC721.sol:117,156)"
  claims: "632b31fdd11a65d5cd45803292153eb108c79ade9a545bff59aa399fac019d0a"
related: []
---

## What happens

SolidMemes is an NFT collection whose holders approve and transfer tokens by a direct call or by an ECDSA-signed request that anyone can relay. A holder whose account takes real code loses the relayed path and keeps the direct one; an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67#code) runs a call only if ecrecover returns the named user; it has no ERC-1271 path.
- [approve and transferFrom](https://etherscan.io/address/0x6f35fbb56f237e52ddfdb82e8d3a68e375caea67#code) also accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's stored nonce, the named userAddress and the call data, and requires verify(): userAddress must be non-zero and equal ecrecover of the EIP-712 hash (lines 89-105). It then bumps the nonce and calls the contract itself with userAddress appended (lines 61-63). msgSender() in ContextMixin (lines 11-23) reads that appended address when the caller is the contract itself, else msg.sender; ERC721Tradable overrides _msgSender with it (lines 95-102). approve (ERC721.sol 112-121), setApprovalForAll (136-138) and transferFrom (150-158) act for _msgSender(), so each relayed act is also open to the holder's direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify() fails for that holder and the relayed path is closed to it; a holder with an EIP-7702 delegation still recovers. Nothing is locked: the direct functions stay. The owner's mintTo (ERC721Tradable 54-58) is onlyOwner through the same _msgSender and is also callable directly. At the block nine tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify() compares only the ecrecover result (lines 96-104) and the code has no isValidSignature selector.
- Ruled out: a proxy: the verified source is a plain contract that sets its domain separator in its constructor (ERC721Tradable line 47).
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which the compiler sends all available gas; no constant gas is given to the precompile.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no other party relies on it later.
- Ruled out: ETH sent with the payable executeMetaTransaction would stay in the contract, which has no withdraw function; it holds no ETH and none of its own tokens at the block, and this is not an effect of EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
