---
id: creature-d433a216-signed-shortcut-lost
format: 2
title: Villa de Vendome NFT holders whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for holders whose accounts take real code; they can still call the token
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd433a216266d998c557441ce722c13307be3597f'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xd433a216266d998c557441ce722c13307be3597f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xade6b7e7f094c20250422472b4d5086f0840c9f8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Call transfers and approvals directly from the account, not by signed relay, once the account takes real
  code.
evidence_level: source
checks:
- id: relay
  source: '0xd433a216266d998c557441ce722c13307be3597f'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 63
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to match userAddress, then calls the contract on that user's
    behalf
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd433a216266d998c557441ce722c13307be3597f'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: verify compares the user address with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xd433a216266d998c557441ce722c13307be3597f'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: outside a relayed self-call, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sender
  source: '0xd433a216266d998c557441ce722c13307be3597f'
  file: contracts/ERC721Tradable.sol
  line: 135
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is that sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-check
  source: '0xd433a216266d998c557441ce722c13307be3597f'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or approved caller move it, read from _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xd433a216266d998c557441ce722c13307be3597f'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xd433a216266d998c557441ce722c13307be3597f'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form of the ERC-1271 selector
  for:
  - justification
  - what
- id: supply
  call: '0xd433a216266d998c557441ce722c13307be3597f'
  fn: totalSupply()(uint256)
  is: '1640'
  says: 1,640 tokens exist, held by their owners
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd433a216266d998c557441ce722c13307be3597f'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d433a216, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Creature (Villa de vendome NFTs): executeMetaTransaction runs a relayed call for the holder only
    when ecrecover matches, with no ERC-1271 path; the relayed call acts for the signer (appended sender read back
    by msgSender). A holder whose account takes real code loses the relay but can still transfer and approve directly.
    PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.sol 46-104 checks userAddress against ecrecover; ContextMixin returns msg.sender for direct calls, which ERC721 transferFrom checks"
  claims: "c3163a615dd67ef881b0d9de2c0f20f7527e5570a21ef60a79d3c44bcc606aa5"
related: []
---

## What happens

This NFT collection lets a relayer act for a holder when the holder signs the call with ECDSA. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working. The same holder can still transfer and approve by calling the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd433a216266d998c557441ce722c13307be3597f#code) runs a call for userAddress only if ecrecover of the signed message returns that address.
- Called directly, the [contract](https://etherscan.io/address/0xd433a216266d998c557441ce722c13307be3597f#code) takes the caller as the sender, so transfers and approvals need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, address and calldata, requires verify() (lines 89-105: signer == ecrecover of the EIP-712 hash), bumps the nonce and calls address(this) with the user's address appended. ContextMixin.msgSender (lines 11-22) reads that appended address only when msg.sender is the contract itself; otherwise it returns msg.sender. ERC721Tradable overrides _msgSender with it (line 135), and ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll check _msgSender(). So every relayed act is also open to the holder's own direct call. The recovery is a plain ecrecover with all gas forwarded by the compiler; no constant gas. At block 26,438,999 the contract holds no ETH and totalSupply is 1,640.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 0b135d3f appears in the runtime code.
- Ruled out: a signature another party holds and later checks on chain: a meta-transaction is executed at once and the holder can do the same act directly, so nothing is rechecked later.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover, which forwards the available gas.
- Ruled out: an upgrade path or proxy: the tool reads the contract as not upgradeable and not a proxy; there is no other copy of the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
