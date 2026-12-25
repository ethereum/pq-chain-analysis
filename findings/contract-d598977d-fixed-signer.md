---
id: contract-d598977d-fixed-signer
format: 2
title: "Stakers' MUMUBIT tokens are locked if the signer takes real code"
status: confirmed
severity: CRITICAL
justification: "A staker leaves only with a signature from one fixed key, and even the team's withdrawal can't touch the stakes."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xd598977d477593f29531225dd16e132b90b04724"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd598977d477593f29531225dd16e132b90b04724#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Keep the signer's account free of code until every stake has been withdrawn: a withdrawal is checked when it runs."
evidence_level: bytecode
checks:
- id: "real"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  data: "0xadeccf3c000000000000000000000000000000000000000000000000000001a1549fb7d4306644030a7fbb38f8dd4249ec29597e6bd2f509215b83bee8fd7e11df60ed8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000098509e66fbf5a68d18ebb01dc4a52ce020fc8d1f00000000000000000000000000000000000000000000021e19e0c9bab2400000000000000000000000000000000000000000000000000000000000000000016d00000000000000000000000000000000000000000000000000000000000000412963c0659a12f2f06304f0e4854496b3cb37b2fde7a0620fab3a10ab7eba523055ce0eefef60cf2747cdfc46c48bc148f422e7169a1fb7c9d83ec9b70571e9d31c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa6c6fddab302635ad7f25a345bef6f46c62f6a4a"
  at: 26227303
  is: "0x"
  says: "a staker's withdrawal, with the signature it really used, passes just before its block"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "altered"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  data: "0xadeccf3c000000000000000000000000000000000000000000000000000001a1549fb7d4306644030a7fbb38f8dd4249ec29597e6bd2f509215b83bee8fd7e11df60ed8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000098509e66fbf5a68d18ebb01dc4a52ce020fc8d1f00000000000000000000000000000000000000000000021e19e0c9bab2400000000000000000000000000000000000000000000000000000000000000000016d00000000000000000000000000000000000000000000000000000000000000412963c0659a12f2f0630400e4854496b3cb37b2fde7a0620fab3a10ab7eba523055ce0eefef60cf2747cdfc46c48bc148f422e7169a1fb7c9d83ec9b70571e9d31c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa6c6fddab302635ad7f25a345bef6f46c62f6a4a"
  at: 26227303
  reverts: true
  says: "with one digit of the signature changed, the same withdrawal is refused"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "other-key"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  data: "0xadeccf3c000000000000000000000000000000000000000000000000000001a1549fb7d4306644030a7fbb38f8dd4249ec29597e6bd2f509215b83bee8fd7e11df60ed8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000098509e66fbf5a68d18ebb01dc4a52ce020fc8d1f00000000000000000000000000000000000000000000021e19e0c9bab2400000000000000000000000000000000000000000000000000000000000000000016d0000000000000000000000000000000000000000000000000000000000000041604bd79f93a16bb043b288f2b470ce3050804ffa97f9dbd8c2012df169e57f7d256e0f15e40812ee464d2ec3b37d0de00f7fb27a14c8fdef0a85ae9b5847a06d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa6c6fddab302635ad7f25a345bef6f46c62f6a4a"
  at: 26227303
  reverts_with: "Verify Error!"
  says: "the same withdrawal, signed by any other key, is refused"
  for:
  - what
  - justification
- id: "key-slot"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  data: "0xadeccf3c000000000000000000000000000000000000000000000000000001a1549fb7d4306644030a7fbb38f8dd4249ec29597e6bd2f509215b83bee8fd7e11df60ed8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000098509e66fbf5a68d18ebb01dc4a52ce020fc8d1f00000000000000000000000000000000000000000000021e19e0c9bab2400000000000000000000000000000000000000000000000000000000000000000016d0000000000000000000000000000000000000000000000000000000000000041604bd79f93a16bb043b288f2b470ce3050804ffa97f9dbd8c2012df169e57f7d256e0f15e40812ee464d2ec3b37d0de00f7fb27a14c8fdef0a85ae9b5847a06d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa6c6fddab302635ad7f25a345bef6f46c62f6a4a"
  at: 26227303
  override: {"0xd598977d477593f29531225dd16e132b90b04724": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000013": "0x00000000000000000000000017c5185167401ed00cf5f5b2fc97d9bbfdb7d025"}}}
  is: "0x"
  says: "with that other key written into the storage slot, its signature passes, so the slot decides who can sign"
  for:
  - evidence-2
  - notes
- id: "signer"
  storage: "0xd598977d477593f29531225dd16e132b90b04724"
  slot: "0x13"
  is: "0x00000000000000000000000057f2969f27438bc1241837405fea7822d7851e76"
  says: "the one signer sits in this storage slot, read by the signature check"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: "signer-code"
  code: "0x57f2969f27438bc1241837405fea7822d7851e76"
  is: "empty"
  says: "the signer's account has no code at the block"
  for:
  - notes
- id: "stakes"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  fn: "totalStakeAmount(address)(uint256)"
  args: ["0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f"]
  is: 40000000000000000000000
  says: "stakes of 40,000 MCTP are still in the contract"
  for:
  - what
  - evidence-3
  - whose
- id: "held"
  call: "0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd598977d477593f29531225dd16e132b90b04724"]
  is: 40000000000000000000000
  says: "the contract holds exactly the stakes"
  for:
  - evidence-3
  - whose
- id: "token"
  call: "0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f"
  fn: "name()(string)"
  is: "MUMUBIT TOKEN"
  says: "the staked token's name"
  for:
  - what
  - project
  - notes
- id: "symbol"
  call: "0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f"
  fn: "symbol()(string)"
  is: "MCTP"
  says: "the staked token's symbol"
  for:
  - what
  - evidence-3
- id: "withdrawer"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  fn: "withdrawAddress()(address)"
  is: "0x206757c324981386ae2933dea64103c67a27f1fb"
  says: "the team's withdrawal account at the block"
  for:
  - notes
- id: "no-rescue"
  call: "0xd598977d477593f29531225dd16e132b90b04724"
  data: "0xc107532900000000000000000000000098509e66fbf5a68d18ebb01dc4a52ce020fc8d1f00000000000000000000000000000000000000000000021e19e0c9bab2400000"
  from: "0x206757c324981386ae2933dea64103c67a27f1fb"
  reverts_with: "Token Balance should Euqal or More than totalStakeAmount!"
  says: "the team's own withdrawal cannot touch the stakes"
  for:
  - what
  - evidence-3
  - justification
- id: "no-upgrade"
  selector: "0xd598977d477593f29531225dd16e132b90b04724"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgrade function"
  for:
  - upgradeable
  - what
- id: "no-1271"
  selector: "0xd598977d477593f29531225dd16e132b90b04724"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the contract never asks the signer through ERC-1271"
  for:
  - what
  - notes
- id: "real-tx"
  tx: "0x5f8f1c5650b577ae3e36c452726a41a64d39955679761de4a4ec7f605a455f3b"
  to: "0xd598977d477593f29531225dd16e132b90b04724"
  ok: true
  says: "the withdrawal transaction succeeded"
  for:
  - evidence-1
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a6f0-05e7-71fa-81ca-a0f92f2499c8, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 0x13 decides the signer (key-slot) and is only loaded in the code; withdrawFunds refuses the stakes (no-rescue); the replayed withdrawal fails with one digit changed."
  claims: "90c8f10adb8a1950c81bececbed4e5d093478578724c456dc67cde1bd813216a"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "5ce68807d6532ba42742d9f4bafeeff19b2b7ca90b5c5519fc020a0a18a05893"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and header facts re-ran ok, no other card covers this issue; the owners' flag does not help and withdrawFunds refuses the stakes: CRITICAL by R3/R4."
  claims: "5ce68807d6532ba42742d9f4bafeeff19b2b7ca90b5c5519fc020a0a18a05893"
related: []
---

## What happens

Holders stake MUMUBIT (MCTP) tokens here. To leave, a staker sends a withdrawal that one fixed account has signed. No function changes that account. If it takes real code, no withdrawal passes, and the remaining stakes are locked: the team's own withdrawal cannot reach them.

## Evidence

- [A staker's withdrawal](https://etherscan.io/tx/0x5f8f1c5650b577ae3e36c452726a41a64d39955679761de4a4ec7f605a455f3b) runs again just before its block; with one digit of the signature changed, it is refused.
- [The contract](https://etherscan.io/address/0xd598977d477593f29531225dd16e132b90b04724) keeps the signer in one storage slot that its code reads and never writes.
- [The contract](https://etherscan.io/address/0xd598977d477593f29531225dd16e132b90b04724) held 40,000 MCTP at the block, all of it stakes, and refuses the team's withdrawal of any of it.

## Reviewer notes

### Mechanism

adeccf3c(uint256,uint256,bytes,address,uint256,uint256), sent by the staker, recovers the signature with ecrecover, compares the answer with the address in slot 0x13 (0x57f2969f27438bc1241837405fea7822d7851e76, no code at the block), checks the stake's age and pays the stake back. Slot 0x13 is written only at deployment: the runtime code loads it in two places and stores to it in none, and it holds no DELEGATECALL. 2ad57a10, the signed deposit, checks the same key. withdrawFunds(address,uint256), for the withdrawal account 0x206757c324981386ae2933dea64103c67a27f1fb alone, pays out only what the contract holds above totalStakeAmount. c26520d7(address,uint256) takes tokens in; reStake extends a stake.

### Checks

- eth_getCode at block 26,690,000: 18,400 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0xd598977d477593f29531225dd16e132b90b04724: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another way out for the staker: the stake totals are lowered only by adeccf3c, the signed withdrawal; the other functions that change state set owners, fee account, flags and the pause, propose or run owner changes, or take tokens in.
- Ruled out: an owner's switch: the flag in slot 6, which the owners can vote to change, was tried at every value; a signature by another key still fails, and withdrawFunds still refuses the stakes.
- Ruled out: a rescue: withdrawFunds reverts for one stake at the block, because the balance equals the stakes.
- Ruled out: an idle contract: seven stakes of 10,000 MCTP came in, three left in blocks 26,227,276 to 26,227,304, and four remain.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed (#5054); the stake period dropped from What happens (no check reads it); the token's symbol checked. The signer's slot 0x13 is only loaded in the runtime code (two SLOADs), never stored.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
