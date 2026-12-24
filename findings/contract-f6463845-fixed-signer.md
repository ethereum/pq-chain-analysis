---
id: contract-f6463845-fixed-signer
format: 2
title: Red envelope grabs stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, grabbers lose their share of the envelope and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  code: bytecode
  code_url: https://etherscan.io/address/0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5defa9c83085c7f606ceb3b5f75fc107945ed7de'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: fixed-signer
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 7f0000000000000000000000008a4dc3aacabe67fc6d1231b884ccb283f54a112a1661089c33858585610d8c565b6001600160a01b031614
  says: the address recovered from the caller's signature is compared with the constant 0x8a4d...112a
  for:
  - evidence-1
  - justification
  - what
- id: eth-prefix
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the eth_sign prefix
  for:
  - what
- id: not-eligible
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 477261623a204e6f7420656c696769626c6520666f722067726162
  says: 'a mismatch reverts with ''Grab: Not eligible for grab'''
  for:
  - evidence-1
  - justification
  - what
- id: grab
  selector: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  fn: grab(uint256,uint256,bytes)
  says: the grab function is in the code
  for:
  - notes
- id: signer-no-code
  code: '0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a'
  is: empty
  says: the fixed signer has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a'
  is: 0
  says: the fixed signer has sent no transaction
  for:
  - evidence-2
- id: final-withdraw
  selector: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  fn: finalWithdraw(uint256,uint256)
  says: the creator's reclaim function is in the code
  for:
  - justification
  - what
  - whose
- id: creator
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 46696e616c57697468647261773a2043616c6c6572206973206e6f7420637265
  says: finalWithdraw pays only the envelope's creator
  for:
  - whose
- id: too-early
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 46696e616c57697468647261773a20576974686472617720746f6f206561726c
  says: finalWithdraw waits for the envelope's deadline
  for:
  - justification
  - what
- id: day
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: '4262015180'
  says: the deadline is set to the deposit time plus 86,400 seconds
  for:
  - what
- id: no-proxy
  storage: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-1271
  bytecode: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: owner
  call: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  fn: owner()(address)
  is: '0x5defa9c83085c7f606ceb3b5f75fc107945ed7de'
  says: the owner who can rescue funds
  for:
  - notes
- id: owner-nonce
  nonce: '0x5defa9c83085c7f606ceb3b5f75fc107945ed7de'
  min: 292
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: rescue
  selector: '0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133'
  fn: rescueETH(address)
  says: the owner can rescue ETH
  for:
  - notes
- id: "who-sends"
  call: "0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133"
  data: "0xa007964e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Grab: Not eligible for grab"
  says: "any account can send grab: a plain one is stopped by the signature check, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f6463845, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified red-envelope contract (judged from bytecode): grabs require a signature recovering
    to the constant 0x8a4d...112a, with no setter and no ERC-1271 path; recovery forwards all gas. Migration notice
    (PQ-17), re-rated from MEDIUM to INFORMATIONAL: creators can still reclaim after 24 hours and the owner can
    rescue funds. Action empty: who holds the key is not shown. Refuter agreed; no corrections. Candidate on bytecode
    evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-signer shows grab compares its ecrecover result with constant 0x8a4d\u2026112a and no-1271 rules out an ERC-1271 fallback: PQ-17's key fixed in code; all checks returned ok."
  claims: "4bcdf77c93c5d24a07fdcdcf1873578066d7012ce3df6d479aeeb1dc03da2364"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grabbers hold the key's signature and lose their share of the envelope; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "c8e6f7edcb6e7461ad39f585cc13bdeb25aa033f8976e565617c814a01c6100a"
related: []
---

## What happens

Anyone can deposit a red envelope here, and others grab shares of it with a signature from one address fixed in the code. If that signer's account takes real code, grabs fail. Grabbers cannot make it vouch; a 7702 delegation still works. Creators can still take back what is left a day after deposit.

## Evidence

- The [contract's code](https://etherscan.io/address/0xf6463845b0b9d9d33d8e2bcb6c628bc5cb1ad133#code) compares the recovered signer with a constant address and reverts "Grab: Not eligible for grab".
- The [signer account](https://etherscan.io/address/0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a) holds no code and has sent no transaction.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. grab (0xa007964e, id, amount, 65-byte signature) checks reentrancy and that the caller is an EOA and tx.origin, then builds keccak256(caller, id, amount, address(this)) under the eth_sign prefix, recovers it with ecrecover (STATICCALL forwarding all gas, at 0x0ecd), and requires the result to equal the constant 0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a (PUSH32 at 0x086f), else 'Grab: Not eligible for grab'. It then pays the caller from the envelope. The deposit function (0x7bb527ff) stores the creator and sets a deadline of block.timestamp + 86,400 (0x04a3). finalWithdraw (0x9f1b5248) lets the creator, after that deadline, take back the remaining amount in ETH or the deposited token. The owner (slot 1) can call rescueETH and rescueERC20. No storage slot or function replaces the signer; the address is not a proxy and has no upgrade function. Amended text: grabbers send the key's signature and lose their share of the envelope when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a proxy or upgrade: EIP-1967 implementation slot is empty and upgradeTo is absent, so only a new deployment can change the signer.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: funds locked: the address holds 0 ETH and no priced tokens at the block; creators reclaim through finalWithdraw and the owner (an EOA with nonce 292) can rescue ETH and tokens.
- Ruled out: the caller==tx.origin gate on grab, deposit and finalWithdraw is not filed on its own.

### Questions

- Who holds the signer key 0x8a4d...112a (the team's backend or another party)? The chain does not say, so the action is left empty.
- Is the contract still used? No transaction called it in the 90 days to the block per the row; the envelopes created and grabbed need event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
