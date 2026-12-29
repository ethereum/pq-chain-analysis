---
id: contract-738014d1-fixed-signer
format: 2
title: "Depositors' money locks if this contract's fixed signer takes real code"
status: candidate
severity: CRITICAL
justification: "If the key takes real code, depositors can't withdraw; no function replaces the key or returns deposits without it."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x738014d1320c063b3c0ee041b5655a03b0897562#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Return every deposit before the signer's account takes real code, and move users to a contract with a replaceable signer."
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: withdraw(uint256,uint256,uint256,bytes)
  says: the runtime code has the withdraw selector
  for:
  - what
- id: signer-read
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905090565b
  says: an internal function returns the address in slot 5, the stored signer
  for:
  - evidence-1
  - notes
- id: signer
  call: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: signerAccount()(address)
  is: "0x02125EE0E3b6D3515Eb54b54E772a15e6298F669"
  says: the signer key at the block
  for:
  - what
  - evidence-2
- id: signer-slot
  storage: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  slot: "0x5"
  is: "0x00000000000000000000000002125ee0e3b6d3515eb54b54e772a15e6298f669"
  says: slot 5 holds the signer
  for:
  - evidence-1
  - notes
- id: signer-code
  code: "0x02125ee0e3b6d3515eb54b54e772a15e6298f669"
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x02125ee0e3b6d3515eb54b54e772a15e6298f669"
  is: 0
  says: the signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: no-setter
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: setSignerAccount(address)
  absent: true
  says: no setSignerAccount selector in the runtime code
  for:
  - justification
  - notes
- id: no1271
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: withdrawal
  tx: "0xea13d21bb806c9c3df542813df8d790ceb5c59876d9e703424e31044365d0812"
  to: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  ok: true
  says: a user, not the signer, sent a signed withdrawal
  for:
  - evidence-3
  - what
- id: real-call
  call: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  data: '0xfe55892d000000000000000000000000000000000000000000000000000000000000020a000000000000000000000000000000000000000000000000010346ec5fb54000000000000000000000000000000000000000000000000000000000006ae70924000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000414fe24d927c80e7f124082c198309b0c363315ed76618258117e0d2d5f46bd7776f0e9b4fdcedb9b951f5eeb187564ef076c40373f1d3ba18c0a15d25f7a770961c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x14eccebd344acbf7bba6742ef6a68ab5b5a578a1'
  at: 26319084
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
  - notes
- id: other-signer
  call: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  data: '0xfe55892d000000000000000000000000000000000000000000000000000000000000020a000000000000000000000000000000000000000000000000010346ec5fb54000000000000000000000000000000000000000000000000000000000006ae70924000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000414fe24d927c80e7f124082c198309b0c363315ed76618258117e0d2d5f46bd7776f0e9b4fdcedb9b951f5eeb187564ef076c40373f1d3ba18c0a15d25f7a770961c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x14eccebd344acbf7bba6742ef6a68ab5b5a578a1'
  at: 26319084
  override:
    '0x738014d1320c063b3c0ee041b5655a03b0897562':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: 'Invalid User'
  says: the same call is refused once the stored signer is another address, so it must recover to that key
  for:
  - what
  - justification
  - evidence-1
- id: owner-exit
  call: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  data: '0x1ad09cba00000000000000000000000000000000000000000000000000000000000f4241'
  from: '0x1915ef9060fdf093451a10686b396ff9ca55596d'
  is: '0x'
  says: the owner can take the whole USDC balance by a direct call
  for:
  - notes
- id: deposit
  tx: "0xb3617e73a35a38d7af7b81e8bf0ae386e38a7437330bf4600886afc7e06f7444"
  to: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  ok: true
  says: a user deposited the USDC held here
  for:
  - whose
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x738014d1320c063b3c0ee041b5655a03b0897562"]
  is: 1000001
  says: "the contract holds 1.000001 USDC"
  for: [notes]
- id: not-a-proxy
  storage: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: no-slot-5-write
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: "600555"
  absent: true
  says: "no instruction pair in the code writes to slot 5, where the signer stands"
  for: [what, justification, evidence-1, notes]
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

Users deposit ETH and USDC here and withdraw only with a message signed by one key stored at deployment. No function writes it again. If that key's account takes real code, every withdrawal fails for good and depositors can't make it vouch. The owner can take the balance, but only for itself.

## Evidence

- [withdraw](https://etherscan.io/address/0x738014d1320c063b3c0ee041b5655a03b0897562#code) recovers the signer of a message and compares it with the stored signer; no setter writes that slot.
- The [signer](https://etherscan.io/address/0x02125EE0E3b6D3515Eb54b54E772a15e6298F669) has no code and has never sent a transaction.
- A [withdrawal](https://etherscan.io/tx/0xea13d21bb806c9c3df542813df8d790ceb5c59876d9e703424e31044365d0812) was sent by a user, not by the signer.

## Reviewer notes

### Mechanism

withdraw (0xfe55892d) builds a message hash from the caller and its arguments, applies the Ethereum signed-message prefix, recovers the signer and requires it to equal signerAccount, kept in slot 5. The code reads slot 5 in two places, the getter and an internal function, and its SSTORE sites write other slots only, so only the constructor set it. There is no DELEGATECALL and no proxy slot. Users send withdraw; they lose the signed exit when the key does not vouch, and cannot make it vouch: third-party.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): a depositor has no exit of its own, and the owner's sweep is its own choice. Nothing can be updated.

### Checks

- eth_getCode at block 26,680,000: 12,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x738014d1320c063b3c0ee041b5655a03b0897562: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $1

- The signer is read from slot 5 (the bytecode check, and the slot itself), and signerAccount() returns it.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (no write to slot 5 in the code).
- Run on the real withdrawal, one block earlier: it passes and pays 0.07298 ETH to its sender; it is refused with another address in slot 5.
- withdraw pays ETH, 0x6808c6cc pays USDC the same way. Both need the caller to have deposited before.
- The balance is 1.000001 USDC that one user deposited (two transfers, blocks 20,159,547 and 20,159,683).
- The owner alone can take the contract's ETH, USDT and USDC (0xc969518d, 0x28ea1885, 0x1ad09cba): run from the owner the USDC call passes, from a stranger it is refused. A depositor has no exit of its own: impact funds-locked.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real withdrawal run again with another stored signer. Whose money is held (users) and what withdraw pays (ETH) are now established.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the USDC held is now read (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
