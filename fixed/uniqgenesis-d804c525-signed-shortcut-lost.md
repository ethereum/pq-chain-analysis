---
id: uniqgenesis-d804c525-signed-shortcut-lost
format: 2
title: Uniqly Genesis relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost when a user's account takes real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  name: UniqGenesis
  code: verified
  code_url: https://etherscan.io/address/0xd804c52524f1cfad0fae54d2f2b15871337e96b3#code
  copies: 2
  family: 182bd51e188b76ba88d0cc2268a1a8ed
  upgradeable: 'no'
  admin: '0x5c852791fe774bb41757711b37268f713e1d6559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the token functions directly, not through executeMetaTransaction, once an account takes real code.
evidence_level: source
checks:
- id: meta
  source: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 95
  - 103
  has: "signer ==\n            ecrecover("
  says: verify requires that ecrecover returns the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-sender
  source: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call goes to the contract itself with the user's address appended
  for:
  - action
  - justification
  - what
- id: sender-override
  source: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: the sender is the appended user for a relayed call and the caller for a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists
  for:
  - what
- id: holder
  call: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: token 0 is held by this address
  for:
  - what
- id: owner
  call: '0xd804c52524f1cfad0fae54d2f2b15871337e96b3'
  fn: owner()(address)
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: the same address is the contract's owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d804c525-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) checks with verify (lines 88-104)
    that ecrecover over the EIP-712 MetaTransaction hash returns userAddress, then calls the contract itself with
    userAddress appended. ContextMixin.msgSender reads that appended address when msg.sender is the contract, and
    ERC721Claimable overrides _msgSender with it, so the relayed call acts as the user. A direct call has msg.sender
    as the user and does the same. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The ecrecover-only relayed path is backed by source checks, direct calls use msg.sender, supply, holder and owner re-read correctly, and PQ-19 with INFORMATIONAL follows the rules."
  claims: "89d45639f298a8a5539ffbe9c8d599588dd13d620802d77e0186e30680dad37f"
related: []
---

## What happens

This NFT contract runs a call for a user when a relayer brings the user's ECDSA signature. A user whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working, and the same calls stay open directly. One token exists, held by the contract's owner.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd804c52524f1cfad0fae54d2f2b15871337e96b3#code) requires that the user named in the call recovers from the signature with ecrecover.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) checks with verify (lines 88-104) that ecrecover over the EIP-712 MetaTransaction hash returns userAddress, then calls the contract itself with userAddress appended. ContextMixin.msgSender reads that appended address when msg.sender is the contract, and ERC721Claimable overrides _msgSender with it, so the relayed call acts as the user. A direct call has msg.sender as the user and does the same.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verify has none (lines 88-104).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called from Solidity with all gas.
- Ruled out: proxy or other code running here: runs.tsv shows no proxies or delegates; one copy runs the same code from the same deployer (0xecaab68e0d903067ebb89a0fefa6332ab93f7408), its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
