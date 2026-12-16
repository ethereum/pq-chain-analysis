---
id: troopcardsnftv2-c28675bc-signed-shortcut-lost
format: 2
title: Troop Cards NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  name: TroopCardsNFTv2
  code: verified
  code_url: https://etherscan.io/address/0xc28675bc5e8925b3590843fb5437cb6414f043c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d82a8688659d0dbffef34e1484340ea81571946'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct approve and transfer calls
  keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - evidence-1
  - what
- id: relay-reverts
  call: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: Signer and signature do not match
  says: a relayed call whose signature does not match reverts at the signature check, so the relay is live and requires
    the user's signature
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - action
  - evidence-1
  - what
- id: exec-relay
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function signature and the user's address appended
  for:
  - what
- id: ecrecover
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: signer == ecrecover(
  says: verify compares the recovered ECDSA signer with the user address
  for:
  - evidence-1
  - justification
  - what
- id: domain
  call: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: getDomainSeperator()(bytes32)
  is: '0xa36d63f9640ef91ca0df079197ba83d5cdebf72e67f92f72a7e6b7f9f9eb6ee0'
  says: the EIP-712 domain separator is set for this contract
  for:
  - what
- id: msgsender
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 6
  - 25
  has: sender = payable(msg.sender);
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tradable-msgsender
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: contracts/ERC721Tradable.sol
  lines:
  - 95
  - 102
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
- id: approve-fn
  selector: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 112
  - 122
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the caller act as owner or approved operator without a signature
  for:
  - action
  - evidence-2
  - justification
- id: transfer-body
  source: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 159
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves the token for the owner or an approved caller without a signature
  for:
  - action
  - evidence-2
- id: supply
  call: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: totalSupply()(uint256)
  is: 1221
  says: 'totalSupply() is 1,221: the collection is in use at this address'
  for:
  - what
- id: name
  call: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: name()(string)
  is: Troop Cards NFT
  says: the contract's name is Troop Cards NFT
  for:
  - what
- id: symbol
  call: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  fn: symbol()(string)
  is: TCNFT
  says: the token symbol is TCNFT
  for:
  - what
- id: no-1271
  bytecode: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc28675bc5e8925b3590843fb5437cb6414f043c3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c28675bc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TroopCardsNFTv2 (1,221 minted, /bin/bash held): holders act through a NativeMetaTransaction relay
    submitted by any relayer; verify compares ecrecover of the EIP-712 hash with the user named in the call, and
    the token reads the appended user address only on the contract''s self-call, so direct approve and transferFrom
    authorize the caller without a signature. Kept as a PQ-19 migration notice, INFORMATIONAL: a holder whose account
    takes real code loses only the relayed path, direct calls keep working and an EIP-7702 delegation still recovers;
    the address holds nothing and nothing reverts for others under the change. Fix: tell holders relayed calls stop
    once their account takes real code; direct calls stay. No corrections: author and refuter agreed; the refuter
    re-ran the checks and confirmed the live relay (mismatched signature reverts at the signature check), both ERC-1271
    selectors absent, no other signed function.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 16 checks re-ran ok: ecrecover compared with the user named in the relay, direct approve/transferFrom gate on msg.sender, no ERC-1271 selector, relay live at the block"
  claims: "b35403e30e6150931ec6919110e1f0d91d4d96c0d30e344a9da590f66549da9f"
related: []
---

## What happens

Troop Cards NFT (TCNFT) is an NFT collection with 1,221 tokens minted. A holder can act through a signed meta-transaction that a relayer submits, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc28675bc5e8925b3590843fb5437cb6414f043c3#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve](https://etherscan.io/address/0xc28675bc5e8925b3590843fb5437cb6414f043c3#code) and [transferFrom](https://etherscan.io/address/0xc28675bc5e8925b3590843fb5437cb6414f043c3#code) authorize the direct caller without a signature; the contract reads an appended user address only on its self-call.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature, and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 46-49). verify (lines 89-105) requires userAddress != address(0) and compares it with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 60-64). ContextMixin.msgSender (contracts/ContentMixin.sol, lines 6-25), reached through ERC721Tradable._msgSender (lines 95-102), returns msg.sender for any caller other than the contract itself and reads the appended address only on that self-call, so direct calls to approve, transferFrom and the other token functions act for the caller. The contract never calls the signer's account and has no ERC-1271 path; under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with "Signer and signature do not match", while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: the only signature check is verify (lines 89-105), which compares the ecrecover result with the user named in the call; neither isValidSignature selector is in the deployed bytecode.
- Ruled out: another signed function: the verified source holds ecrecover only in NativeMetaTransaction.sol (line 99); there is no permit or delegateBySig, and the stake, unstake, reward-distributor and claimAllRewards functions take no signature.
- Ruled out: a fixed 3,000-gas recovery: verify calls ecrecover as a Solidity opcode (line 99), which passes all its remaining gas; no gas amount is fixed in the code.
- Ruled out: an unused implementation or retired copy: the address is not a proxy, the dossier lists no copies, and 1,221 tokens are minted at this address.
- Ruled out: a closed signed path: executeMetaTransaction has no pause or owner gate and the EIP-712 domain separator is set for this contract, so the relay is open today; a call with a mismatched signature reverts at the signature check, not before it.
- Ruled out: a signature checked after the fact: the relay verifies the signature in the same call that runs it, so no other party relies on a signature this contract checks later; this stays a notice, not a rated finding.
- Ruled out: a replay or a real transaction: the dossier lists none (this row has no scan, use or copy leads), so the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
