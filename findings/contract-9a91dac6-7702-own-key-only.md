---
id: contract-9a91dac6-7702-own-key-only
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
  address: "0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba9b1819d3b834aa468edb3796b56176fb13f34f#code
  proxy_of:
  copies: 1
  family: '0x171d9ab4d0a2a97e53f1c0d0f937532987c2b76e73ee191345c86cf4e5f4eb5d'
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
  code: '0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0'
  is: 'delegation'
  target: '0xba9b1819d3b834aa468edb3796b56176fb13f34f'
  says: 'the account''s code is an EIP-7702 delegation to 0xba9b1819d3b834aa468edb3796b56176fb13f34f'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0'
  is: 4
  says: 'the account''s nonce is 4'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x6254ec76de09f917d4cf14e1c41f07a2ec7f6ccf54cc869837f481c08c2d49ae'
  to: '0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0'
  ok: true
  says: 'a relayer''s call of the signed path 0x71148122 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0xba9b1819d3b834aa468edb3796b56176fb13f34f'
  has: '71148122'
  says: 'the delegate dispatches the signed path 0x71148122'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0xba9b1819d3b834aa468edb3796b56176fb13f34f'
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
  note: "tools/verify_card.py, another model, from --prepare: Disassembly confirms the execute path: deadline against the block timestamp, 65-byte signature whose masked recover must equal ADDRESS, slot-0 nonce spent; the other 14 entries are getters (hooks claim corrected) and the replayed tx ran the path."
  claims: "af44f134ee70a22e0f154731a5df95e335f876bebf93874b1fad170f2c005285"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed path only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x6254ec76de09f917d4cf14e1c41f07a2ec7f6ccf54cc869837f481c08c2d49ae) of the signed path succeeded; its 0x71148122 requires ecrecover to return the address the code runs at.
- The [delegate](https://etherscan.io/address/0xba9b1819d3b834aa468edb3796b56176fb13f34f#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0) delegates to this code, has nonce 4 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xba9b1819. 0x71148122 takes an intent with a 65-byte signature; the intent carries a deadline checked against the block timestamp; the signature must recover to the account (else revert) — the replayed call's ecrecover returned 0x9a91dac6 and the intent executed — then the nonce (slot 0) is spent and the intent's calls and outputs run. The remaining entries are getters (the intent hash and digest, the nonce, the domain separator, typehash constants, MAX_CALLS and MAX_OUTPUTS, the allowlist read, IMPLEMENTATION); plain ETH transfers revert unless the code is mid-execute. No ERC-1271 selector, no stored signer and no fixed caller were found. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xba9b1819d3b834aa468edb3796b56176fb13f34f)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x6254ec76de09f917d4cf14e1c41f07a2ec7f6ccf54cc869837f481c08c2d49ae with cast run -t --quick: its ecrecover returned 0x9a91dac6e3a36feb80c50cdb2a560ba4ad59a3e0, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: 0x71148122 requires the block timestamp to be within the intent's deadline, parses a 65-byte signature (bound-checked) and requires the masked recover to equal ADDRESS (revert otherwise), then increments slot 0 — the nonce the 0xc38c65a7 getter returns — and runs the intent; the other 14 entries are getters; plain ETH reverts with a 4-byte error unless the code is mid-execute; the storage writes are the nonce and a one-time self-registration marker
- State of the signed path at block 26,590,000: live. The replayed transaction ran it; its guards (the own-key signature, the intent's deadline and the nonce, spent after use) block replay but not new intents, and nothing in the code can close the path (no flag or setter beside the nonce and the one-time marker)
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): disassembled the runtime (0x71148122 checks the intent deadline against the block timestamp, requires the masked recover to equal ADDRESS, spends the slot-0 nonce; the other 14 entries are getters, plain ETH reverts; the only writes are the nonce and a one-time marker). Corrected "ERC-1155-like hooks" — the remaining entries are getters.
