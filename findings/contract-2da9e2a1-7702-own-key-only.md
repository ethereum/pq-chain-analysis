---
id: contract-2da9e2a1-7702-own-key-only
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
  address: "0x2da9e2a1a2657939370039691940027b15f98ae9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f#code
  proxy_of:
  copies: 5
  family: '0x62904597ba1ef6f847b00bd2f4c876adfcbbe04612770162e5ecfcdac7a55221'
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
  code: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  is: 'delegation'
  target: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  says: 'the account''s code is an EIP-7702 delegation to 0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  is: 2
  says: 'the account''s nonce is 2'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x2da9e2a1a2657939370039691940027b15f98ae9']
  is: '77752860871555'
  says: 'the account holds 0.0001 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0xe25fb92d21a890efc63b5c5d9e646018835636517be272c61e91661af158e491'
  to: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  ok: true
  says: 'the account''s call of 0xd651c384 succeeded, funding the named session and running its signed 0x22882665'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  has: 'd651c384'
  says: 'the delegate dispatches the relay path 0xd651c384'
  for:
  - evidence-2
- id: 'sel2'
  bytecode: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  has: '22882665'
  says: 'the delegate dispatches the signed execute 0x22882665'
  for:
  - what
  - evidence-1
  - notes
- id: 'no1271'
  selector: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cited tx's replay and the runtime disassembly both show the own-key check: ecrecover must return the address the code runs at; a real tx ran the path, so it is live."
  claims: "d2e60afc6ca63481b72d6b155993399e27d0edb7fcfef7fecbaa4b61dfda20f3"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its own-key paths are a self-called relay and a signed execute that accepts only the account's key. As real code its own key recovers nothing and it cannot send transactions.

## Evidence

- The [account's call](https://etherscan.io/tx/0xe25fb92d21a890efc63b5c5d9e646018835636517be272c61e91661af158e491) funded the session it named and relayed to it; the session's 0x22882665 requires ecrecover to return the address the code runs at.
- The [delegate](https://etherscan.io/address/0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x2da9e2a1a2657939370039691940027b15f98ae9) has nonce 2 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x2b33f53b. 0x22882665 takes a payload, a deadline and a 65-byte EIP-712 signature over a digest bound to ADDRESS, the caller, the chain and a per-execution counter; ecrecover (STATICCALL to 0x1) must return ADDRESS and not the zero address, and the counter is spent after use. 0xd651c384 requires msg.sender to equal ADDRESS, funds the session account it names, and relays the payload to that session's 0x22882665. There is no ERC-1271 selector and no stored signer. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending, so both paths die.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0.0001 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 5 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0xe25fb92d21a890efc63b5c5d9e646018835636517be272c61e91661af158e491 with cast run -t --quick: 0xd651c384 funded session 0x8fbd419411d2cd704fed45e8ff614b4767c9e096 and relayed to its 0x22882665, where the one ecrecover returned 0x8fbd419411d2cd704fed45e8ff614b4767c9e096 (the address the code ran at) and the payment executed
- Disassembled the delegate's runtime at block 26,590,000: 0x22882665 compares the masked ecrecover result with ADDRESS and rejects zero, spends a per-execution counter (one namespaced slot), and rejects an authorization past its block-timestamp deadline; 0xd651c384's only guard is msg.sender == ADDRESS. No other SLOAD, no ERC-1271 selector
- State of the signed path at block 26,590,000: live. A real transaction ran both paths; the guards (the own-key check, the per-signature deadline and counter) can reject a signature but none closes the path, and no flag, cap or setter in the code can open or close it (the only stored value is the counter)
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch (the only SLOAD feeds the counter)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): the two selectors' roles were swapped (0x22882665 is the signed execute, 0xd651c384 the self-called relay); corrected from the replay trace and the runtime disassembly, and the path's state added.
- 2026-12-24: copies stay 5, every account on the delegate at block 26,590,000 (#3670).
