---
id: paradise-4ca4d3b5-signed-shortcut-lost
format: 2
title: Paradise Trippies holders lose relayed calls once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  name: Paradise
  code: verified
  code_url: https://etherscan.io/address/0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; calling approve or transferFrom
  directly keeps working.
evidence_level: source
checks:
- id: exec-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires verify over the user, the user's nonce and the signed call
  for:
  - action
  - what
- id: verify-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS )
  says: verify compares the named user with the ecrecover of the EIP-712 digest of that nonce and call
  for:
  - evidence-1
  - justification
  - what
- id: relay-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: the checked call is then run by the contract on itself, with the user's address appended
  for:
  - what
- id: ctx-self
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: when the caller is the contract itself, the sender is the 20 bytes appended to the call data
  for:
  - what
- id: ctx-direct
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: for any other caller the sender is the direct caller
  for:
  - evidence-2
  - justification
  - what
- id: override
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: contracts/ERC721Tradable.sol
  lines:
  - 93
  - 100
  has: return ContextMixin.msgSender();
  says: the ERC-721 functions take their sender from that value
  for:
  - what
- id: approve-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 111
  - 118
  has: require(_msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve acts for the sender, so a holder's own direct call approves its token
  for:
  - action
  - evidence-2
  - what
  - whose
- id: transfer-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 154
  has: require(_isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom checks the sender as owner or approved, with no signature
  for:
  - what
- id: setapproval-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 134
  - 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll writes the sender's own operator approval
  for:
  - evidence-2
- id: onlyowner-src
  source: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  lines:
  - 42
  - 45
  has: require(owner() == _msgSender(),
  says: the owner's own functions read the same sender, so the owner can relay them or call directly
  for:
  - notes
- id: meta-ok
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xfe900c5d345d15c04c61491c220dcc3a86815cf59d047b83dea14e8972ff809e'
  - '0x3d8c9805e0a6589c56fc77505994ba2bb8ee32e2507a448c4aa0b5599a47c903'
  - 28
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a relayed setApprovalForAll carrying the user's signature runs at the block, so the contract's call of itself
    succeeds
  for:
  - evidence-3
  - what
- id: meta-bad
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc78b47a4e71282cbc821f56e1ae4d0f03cd3f6a1aa780cb863fc24b9b2a51811'
  - '0x0deeea6f7bbe83f605e5e58bc52bbda79b60f73b08095148b86b4befd93f745f'
  - 27
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: Signer and signature do not match
  says: the same relayed call with a signature by another key is refused, so the recovered address must be the named
    user
  for:
  - evidence-1
  - what
- id: direct-ok
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: ''
  says: a user's direct setApprovalForAll call at the block does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-holder
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x35CDEfED29905eEc3BA7205592025492E4DE89c1'
  is: ''
  says: the holder of token 1 approves a spender by a direct call at the block, with no signature
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: recover-gas
  bytecode: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  has: 6020604051602081039080840390855afa
  says: the one recovery call is given all remaining gas, not a fixed amount
  for:
  - notes
- id: supply
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: totalSupply()(uint256)
  is: 10000
  says: all 10,000 tokens are minted at the block
  for:
  - what
- id: sale
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: saleIsActive()(bool)
  is: false
  says: the sale is closed at the block
  for:
  - what
- id: maxsupply
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: maxSupply()(uint256)
  is: 10000
  says: the collection's cap is 10,000 tokens, so the minted supply fills it
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: owner()(address)
  is: '0xE17f1EC3916df923be2882f22fa4e6e85265D4f9'
  says: the owner is the address the tool read, and only it can call the owner-only functions
  for:
  - notes
- id: owner-code
  code: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
  is: empty
  says: the owner is an account with no code, so it can call the contract directly
  for:
  - notes
- id: owner-nonce
  nonce: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
  is: 352
  says: the owner account is live, with 352 transactions sent
  for:
  - notes
- id: relay-log
  logs: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26437000
  to: 26438999
  count: 0
  says: no MetaTransactionExecuted event in the 2,000 blocks before the block
  for:
  - notes
- id: no-permit
  selector: '0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code holds no EIP-2612 permit entry, so the relay is the only signed path
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ca4d3b5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paradise Trippies (verified, 14,447 bytes): a Biconomy-style executeMetaTransaction that recovers
    with ECDSA and compares the recovered address with the user named in the call, then calls itself with the user
    appended, which _msgSender reads; every act the relay can do (approve, setApprovalForAll, transferFrom, safeTransferFrom)
    is also open to the user''s direct call, and neither ERC-1271 selector nor permit is in the code. Kept PQ-19,
    INFORMATIONAL, whose users: a holder whose account takes real code loses only the relayed way. Fix: tell holders
    to call directly once their account has code. Open question: whether the relay was ever used, which the contract''s
    event answers but the node''s 2,000-block log window cannot settle from here; the card stays a candidate. No
    corrections were needed; the refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-runs: the source lines for executeMetaTransaction, verify and _msgSender, a relayed call accepted for its user and refused with another key's signature, direct approve and setApprovalForAll from the same holders, both ERC-1271 selectors and permit absent, the all-gas recovery, the domain separator, the owner, the supply, the empty EIP-1967 slots and the zero balances. PQ-19 INFORMATIONAL follows: the relayed way is lost by the holder's own migration and the direct call stays open."
  claims: "00cfe68898c5746990a8f8287d518462926523818cc975fbdff04764acde8f57"
related: []
---

## What happens

Paradise Trippies, a sold-out 10,000-token collection, runs a user's call when a relayer submits it with the user's ECDSA signature. A user whose account takes real code loses that relayed way; an EIP-7702 delegation keeps working. The same acts stay open by a direct call from the user's address.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3#code) requires the recovered address to equal the named user; another key is refused.
- [The sender](https://etherscan.io/address/0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3#code) is the direct caller unless the contract calls itself, so approve and setApprovalForAll work directly.
- [A relayed call](https://etherscan.io/address/0x4ca4d3b5b01207ffce9bea2db9857d4804aa89f3#code) signed by a user runs at the block; the code has no ERC-1271 entry for a user with real code.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's current nonce, the user and the signed call, and requires verify (lines 89-105): the named signer must be non-zero and equal ecrecover of the EIP-712 digest over this contract's domain (EIP712Base, name 'Paradise Trippies', version 1, chain 1). It then bumps the nonce and calls the contract itself with abi.encodePacked(functionSignature, userAddress) (lines 60-63). ContextMixin.msgSender (lines 5-25) reads that appended address only when msg.sender is the contract, else returns msg.sender; ERC721Tradable._msgSender (lines 93-100) uses it, and ERC-721 approve, setApprovalForAll, transferFrom and safeTransferFrom check _msgSender, as does Ownable's onlyOwner. Every relayed act is therefore also a direct call of the user. At the block the collection is sold out (10,000 of 10,000 minted, sale inactive), the contract holds no ETH, and the owner 0xe17f1ec3916df923be2882f22fa4e6e85265d4f9 is an account with no code that has sent 352 transactions. mint reads msg.sender, so a relayed mint would mint to the contract itself; the sale is closed anyway.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with real code: verify compares only the ECDSA recovery (lines 89-105), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a gas amount fixed in code on the recovery: the one ecrecover call is given all remaining gas (GAS before STATICCALL), so the higher recovery price cannot make it fail, and this is not a gas finding.
- Ruled out: a signature another party holds and acts on later: the relayed call runs in the same transaction that checks the signature, so nothing is re-checked later.
- Ruled out: the path closed for good: executeMetaTransaction has no pause or switch, its EIP-712 domain is set for this address (a signature over it verifies at the block), and the contract is not a proxy, so no upgrade can replace it.
- Ruled out: another signed entry: the source has one ecrecover call, inside verify, and the ERC-721 code has no permit.
- Ruled out: a sender's gas limit: the study's record holds no replay of a transaction of this contract.
- Ruled out: funds at stake: the contract holds no ETH at the block, and the relayed act is always also a direct call, so nothing is locked.
- Ruled out: whether the relay is in use: no MetaTransactionExecuted event in the 2,000 blocks before the block, the widest range the node allows; earlier history is open and asked under Questions.

### Questions

- Was executeMetaTransaction ever used, and by which accounts? Only the contract's MetaTransactionExecuted logs answer, and the node refuses log ranges wider than 2,000 blocks, so this review saw only the blocks just before the pinned one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
