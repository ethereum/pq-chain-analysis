---
id: contract-0c36a451-fixed-signer
format: 2
title: This arbitrage router's signed orders stop for a key that takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, submitters lose the signed order and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0c36a4514d08913ac1fa31e4ea55c78586036c9a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before a signing key takes real code, sign with another listed key; the owner can transferOwnership, the four fixed keys need a new router.
evidence_level: bytecode
checks:
- id: getter
  call: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  fn: owner()(address)
  is: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
  says: owner is 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
  for:
  - what
  - evidence-1
- id: entry
  selector: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  fn: pancakeV3SwapCallback(int256,int256,bytes)
  says: pancakeV3SwapCallback(int256,int256,bytes) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: owner-eoa
  code: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
  is: empty
  says: the owner has no code
  for:
  - evidence-1
- id: no-pull
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "6323b872dd"
  absent: true
  says: the runtime has no transferFrom selector
  for:
  - evidence-3
  - what
- id: cmp-owner
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "5f546001600160a01b0391821691168114"
  says: a recovered address is compared (EQ) with storage slot 0, the owner slot owner() reads
  for:
  - evidence-2
  - what
- id: key-1
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "73991bd712c5838da58f57ee466a5d920e49c93e358114"
  says: the authorisation helper also accepts the fixed key 0x991bd712
  for:
  - what
  - evidence-1
  - justification
- id: key-2
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "735b76cced3af8639a7820e4cad86b9af858541d178114"
  says: the authorisation helper also accepts the fixed key 0x5b76cced
  for:
  - what
  - evidence-1
  - justification
- id: key-3
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "738c8f2db8fe257cfa67df048dddbe1631f2741f7a8114"
  says: the authorisation helper also accepts the fixed key 0x8c8f2db8
  for:
  - what
  - evidence-1
  - justification
- id: key-4
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "738a20b4f7436609393dc3d64a96e30ff89e5aba49915014"
  says: the authorisation helper also accepts the fixed key 0x8a20b4f7
  for:
  - what
  - evidence-1
  - justification
- id: twin
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "3361218956"
  says: 0x4d7d4373 passes CALLER to the same authorisation helper (pc 0x2189)
  for:
  - evidence-2
  - justification
  - notes
- id: eth-in
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "34608083013514"
  says: with ETH attached, the signed order's amount must equal msg.value
  for:
  - evidence-3
  - justification
  - notes
  - what
- id: owner-only
  bytecode: "0x0c36a4514d08913ac1fa31e4ea55c78586036c9a"
  has: "5f546001600160a01b0316330361"
  says: transferOwnership and the withdrawals require CALLER to be the owner in slot 0
  for:
  - action
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x37be1d1e accepts orders signed by owner or four fixed keys and spends msg.value or router tokens; the direct twin serves only key holders, so ETH submitters lose the path"
  claims: "e89297d91deff871ce0c1a9c8926c3c0718381ae91ac5d702deff2369e3260f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitters hold the key's signature and lose the signed order; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7e24b6683c0678dfbcd036af9b7e223129e506710587fc1dae606621dc46dcb2"
related: []
---

## What happens

This router runs any submitter's signed order if the signer is its owner or one of four keys fixed in its code; it spends the submitter's ETH or its own tokens. If the key that signed takes real code, the order fails and the submitter cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [0x37be1d1e](https://etherscan.io/address/0x0c36a4514d08913ac1fa31e4ea55c78586036c9a#code) passes the recovered signer to a helper that accepts the owner (slot 0) or one of four fixed keys; it does not check its caller.
- [0x4d7d4373](https://etherscan.io/address/0x0c36a4514d08913ac1fa31e4ea55c78586036c9a#code) passes CALLER to the same helper, so a key holder swaps directly without a signature.
- With ETH attached, [the signed order](https://etherscan.io/address/0x0c36a4514d08913ac1fa31e4ea55c78586036c9a#code)'s amount must equal msg.value; the runtime has no transferFrom, so it otherwise spends the router's own tokens.

## Reviewer notes

### Mechanism

0x37be1d1e checks the deadline and recipient, recovers the order through OpenZeppelin's tryRecover and calls the helper at pc 0x2189: true for the owner in slot 0, else for 0x991bd712, 0x5b76cced, 0x8c8f2db8 or 0x8a20b4f7 pushed from code. CALLER appears in it only as an event field, so anyone may submit. With msg.value it requires the order amount to equal it and wraps the ETH; without, it spends the router's balance (no transferFrom or Permit2 pull in the runtime). 0x4d7d4373 hands CALLER to the same helper and runs a swap. transferOwnership, renounceOwnership, withdrawToken, withdrawETH and upgradeToAndCall go through the owner-only check (CALLER == slot 0). Under EIP-8151 a key with real code recovers nothing: its signed orders revert, while it can still call the direct entry. Amended text: submitters send the key's signature and lose the signed order when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- eth_getCode at block 26,590,000: 17,262 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
- Sourcify/Blockscout for 0x0c36a4514d08913ac1fa31e4ea55c78586036c9a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the recovered address is compared with owner() (slot 0, pc 0x218a); owner() has no code.
- Not decided: the pattern. A signed swap that only the owner can authorise and a direct owner function for the same swap would make it PQ-19.
- Third reading, from the runtime at block 26,590,000 (sevm 0.7 and the disassembly): each pc above walked back to its dispatcher entry.
- Pattern kept PQ-17: the direct entry admits only the five keys, so a submitter paying its own ETH under a key's signature has no direct twin. For the key holders' own swaps the direct entry is the twin.
- Live: no pause in the runtime. Usage not read: the first three 1,000-block windows after creation (block 26,519,000) carry no signed-order event (topic 0x22ac883b).
- Not read: whether upgradeToAndCall can run at this address, so upgradeable stays empty.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the recovered address is owner(); pattern and twin still open.
- 2026-12-11: third reading (#1548): the order's funding, the five authorised keys and the direct twin read in bytecode; questions settled; awaits the node re-check.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
