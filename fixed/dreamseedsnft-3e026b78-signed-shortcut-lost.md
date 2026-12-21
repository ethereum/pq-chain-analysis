---
id: dreamseedsnft-3e026b78-signed-shortcut-lost
format: 2
title: DreamSeedsNFT meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  name: DreamSeedsNFT
  code: verified
  code_url: https://etherscan.io/address/0x3e026b789634fccc9aac596f2302e25d57f71280#code
  copies: 1
  admin: '0x6a58acf22dfcf85170e8004fb67b48d71bfaf99c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell users to call the contract directly instead of through the relay before moving the signing account
  to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  is: contract
  bytes: 14899
  says: the address runs its own code, not a proxy and not a delegation
  for:
  - notes
- id: relay-fn
  selector: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: in-use
  call: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  fn: totalSupply()(uint256)
  args: []
  is: 1300
  says: 1,300 tokens have been minted here, so holders exist who can use the relay
  for:
  - what
- id: max-supply
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: contracts/DreamSeedsNFT.sol
  line: 25
  has: uint256 public constant MAX_SUPPLY = 1300;
  says: the collection is capped at 1,300 tokens
  for:
  - what
- id: supply-counts
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: contracts/ERC721TradableBurnable.sol
  line: 63
  has: return _nextTokenId.current() - 1;
  says: totalSupply counts every token minted so far
  for:
  - what
- id: relay-verify
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0x3e026b789634fccc9aac596f2302e25d57f71280'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 112
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is open to the account itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e026b78, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DreamSeedsNFT: relayed meta-transactions need the user''s ECDSA signature; direct calls act for
    the caller; all 1,300 tokens minted. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed after one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay requires ecrecover to equal the user (relay-verify, relay-recover); approve and transfers stay direct (direct); 1,300 minted (in-use, max-supply)"
  claims: "13ac5ba44db72635d5b773399db012ac69ec339ca2c10fa40bb34d9227bd500a"
related: []
---

## What happens

DreamSeedsNFT, whose 1,300 tokens are all minted, runs a call a user signs; the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0x3e026b789634fccc9aac596f2302e25d57f71280#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0x3e026b789634fccc9aac596f2302e25d57f71280#code) is open to the account itself, so the same act needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/common/meta-transactions/NativeMetaTransaction.sol, line 33) builds the EIP-712 meta-transaction from the user's nonce and the call data, requires verify(userAddress, ...) (line 47), which recovers the signer with ecrecover (line 99) and requires it to equal the user, then runs the call on this contract with the user appended (line 61). ContextMixin.msgSender reads that appended user when the caller is the contract itself, and ERC721TradableBurnable overrides _msgSender with it, so approve, setApprovalForAll and the transfers act for the signer. approve (ERC721.sol line 112) and the other token functions act for the direct caller with no signature. The mint functions of DreamSeedsNFT read msg.sender, not _msgSender, so they are not reachable for a user through the relay; they stay direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: an ERC-1271 path: verify compares the recovered address with the user argument and never asks the account (lines 89-105).
- Ruled out: a signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call and advances the user's nonce (lines 46-52).
- Ruled out: a key holder locked out: the owner's functions also accept the relay, since onlyOwner reads _msgSender (Ownable.sol line 43), but the owner can call them directly too.
- Ruled out: a proxy or a copy elsewhere: the dossier lists no proxy, no copies and no dependents for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
