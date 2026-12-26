---
id: contract-dac8b199-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this unverified logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdac8b199084afae98e975f405ca501b3e201a5a0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba823e2a017e3eb7cd18042c737784a0bf767b16#code
  proxy_of:
  copies: 3
  family: '0x04d3a8ce5c1e6ee4406833b08f58aac1f6d2c6ee88733217e5604bb6b1b78a6b'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  is: 'delegation'
  target: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  says: 'the account''s code is an EIP-7702 delegation to 0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  is: 6
  says: 'the account''s nonce is 6'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0xdac8b199084afae98e975f405ca501b3e201a5a0']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3'
  to: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  ok: true
  says: 'a relayer''s call of the signed path 0xaea6ced2 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  has: 'aea6ced2'
  says: 'the delegate dispatches the signed path 0xaea6ced2'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly confirms the signed order: the recover helper's masked result is compared only to ADDRESS, the nonce slot is written, and the dispatch is hooks, getters and two unknown views (the ERC-1155 hook wording corrected to ERC-777); the replayed tx ran the path."
  claims: "beaa165cece670f3e54179a2918c188d56ae3253b4684c5fde781759b72f18a4"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed path only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3) of the signed path succeeded; its 0xaea6ced2 requires ecrecover to return the address the code runs at.
- The [delegate](https://etherscan.io/address/0xba823e2a017e3eb7cd18042c737784a0bf767b16#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0xdac8b199084afae98e975f405ca501b3e201a5a0) delegates to this code, has nonce 6 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xba823e2a. 0xaea6ced2 takes an order with a 65-byte signature; the masked recover must equal the account (the replayed call's ecrecover returned 0xdac8b199 and the order then executed) and the nonce (slot 0) is written. 0x0023de29 is the ERC-777 tokensReceived hook, one of five token receive hooks in the dispatch (with onTransferReceived, onERC721Received, onERC1155Received and onERC1155BatchReceived); the remaining entries are getters (supportsInterface, recipient, the nonce) and two calldata-checking views whose 4-byte names are unknown. No ERC-1271 selector and no fixed caller were found; the only signature comparison is against the account itself. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xba823e2a017e3eb7cd18042c737784a0bf767b16)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 3 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3 with cast run -t --quick: its ecrecover returned 0xdac8b199084afae98e975f405ca501b3e201a5a0, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: the dispatch is 0xaea6ced2 (signed order), five token receive hooks (0x0023de29 tokensReceived, 0x88a7ca5c onTransferReceived, 0xf23a6e61, 0xbc197c81, 0x150b7a02), supportsInterface, recipient(), the 0xaffed0e0 nonce getter and two unknown-4byte views; the recover helper masks its result and compares it only to ADDRESS, then the order path writes the nonce slot (0) and runs the order; the runtime's four SSTOREs all target the nonce slot
- State of the signed path at block 26,590,000: live. The replayed transaction ran it; its only guard is the own-key signature, the nonce write does not block new orders, and nothing in the code can close the path (no flag or setter beside the nonce-slot writes)
- Ruled out: an ERC-1271 function (selector absent) and a stored signer beside the own-key check (the recover result is compared only to ADDRESS)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): disassembled the runtime (the recover helper compares only to ADDRESS; the order path writes the nonce slot and runs the order; the dispatch carries five token receive hooks — 0x0023de29 is the ERC-777 one, not ERC-1155 — plus getters and two unknown-4byte views), replay already on the card.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,590,000 (#3670).
