---
id: contract-cf3dd769-rotate-signer-before-migrating
format: 2
title: Order opening stops if the API signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing changes unless the API signer's account takes real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf3dd769701f90cbea3e88bcbce2400e217e4772#code
  proxy_of: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf38b2019c94e45fde74f5e64867a9dba5231a887'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new API signer with setApiSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005ba63b122df1539020d1ab11b3bd25f12effc304'
  says: the proxy's EIP-1967 implementation slot holds the logic contract 0x5ba63b12...c304
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 82805260015afa
  says: the logic code calls the ecrecover precompile (address 1) with all remaining gas, no fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 5b6004546001600160a01b039081169116036138a757
  says: after the recovery the code loads storage slot 4 and jumps to a revert unless the recovered address equals
    it
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f52601c52603c5f20
  says: the order hash is wrapped as an Ethereum signed message before the recovery
  for:
  - notes
- id: domain
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 7133bab69d34b73a32b73a1d37b832b71d3b1b
  says: the signed hash starts with the 18-byte text gum:intent:open:v6, pushed shifted right by one bit
  for:
  - notes
- id: no1271
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is nowhere in the logic code
  for:
  - what
- id: no1271s
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 form 0x0b135d3f is nowhere in the logic code
  for:
  - what
- id: signer
  call: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  fn: apiSigner()(address)
  is: '0xe1b7c224226af41a1fd619ab91c3a8ce7a28e427'
  says: the API signer the proxy returns
  for:
  - evidence-2
  - what
- id: slot4
  storage: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  slot: 4
  is: '0x000000000000000000000000e1b7c224226af41a1fd619ab91c3a8ce7a28e427'
  says: storage slot 4, which the recovered address is compared with, holds that API signer
  for:
  - evidence-1
  - evidence-2
  - what
- id: signercode
  code: '0xe1b7c224226af41a1fd619ab91c3a8ce7a28e427'
  is: empty
  says: the API signer's account has no code and no delegation
  for:
  - what
- id: owner
  call: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  fn: owner()(address)
  is: '0xf38b2019c94e45fde74f5e64867a9dba5231a887'
  says: the owner that the setters and the upgrade function check the caller against
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf38b2019c94e45fde74f5e64867a9dba5231a887'
  is: empty
  says: the owner is an account without code, so it sends its calls itself
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 613d2561473f565b6001600160a01b03168015610544576020817f27fb9e19ffc5250bea78dd7606ee1a3e369f5aefd954c91648da9afa4892f917926001600160601b0360a01b6004541617600455
  says: setApiSigner runs the owner check, refuses the zero address and writes the new address into slot 4
  for:
  - action
  - evidence-2
  - what
- id: ownercheck
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 5b5f80516020615727833981519152546001600160a01b0316330361475f57565b60405163118cdaa760e01b8152336004820152602490fd
  says: the owner check reverts with OwnableUnauthorizedAccount unless the caller is the stored owner
  for:
  - notes
- id: rotate
  call: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  data: '0x0b984995000000000000000000000000f38b2019c94e45fde74f5e64867a9dba5231a887'
  from: '0xf38b2019c94e45fde74f5e64867a9dba5231a887'
  is: 0x
  says: simulated from the owner, setApiSigner(address) goes through the proxy without a revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  fn: openPaused()(bool)
  is: false
  says: guard, the pause flag of order opening is off
  for:
  - what
- id: pausegate
  bytecode: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  has: 5b60ff60055460a01c16613a1a57
  says: the open function reverts first when the pause flag in slot 5 is set
  for:
  - notes
- id: pauseset
  selector: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  fn: setOpenPaused(bool)()
  says: the logic code has setOpenPaused(bool), the owner call that sets or lifts the pause
  for:
  - notes
- id: route
  call: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  data: '0xd95b05d2000000000000000000000000000000000000000000000000000000000000038445367ae3578a2d77688ddad668b346fd9214f596b6864d469a288a81d53a27c5'
  is: '0x04736cc4e064abf535413d11005cc59fb04cddc55bfa5a4a959eb4b2083de4a04189ee5af50453dc3f7cc5dad0e15b851766b67e9fd62cdb462c11e5f03f856f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: guard, the route for chain id 900 and this key is set and both its flags are on, the open flag included
  for:
  - what
- id: opentx
  tx: '0xd52472c665209f44b986531a823b9367230aad07455e4324d44dbad9d83d6c50'
  to: '0xcf3dd769701f90cbea3e88bcbce2400e217e4772'
  ok: true
  says: a call with selector 0x376bce76 to this address succeeded at block 26,349,331; its order names the route
    read here
  for:
  - notes
- id: upgrade
  selector: '0x5ba63b122df1539020d1ab11b3bd25f12effc304'
  fn: upgradeToAndCall(address,bytes)()
  says: the logic code has the UUPS upgrade function upgradeToAndCall
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf3dd769, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UUPS proxy with unverified logic 0x5ba63b12, read from bytecode: its order-opening function recovers
    the order signature with ecrecover, all gas forwarded, and reverts unless the result is the stored API signer
    (no ERC-1271 path); the owner, an account without code, replaces it with setApiSigner. Live at the block: opening
    unpaused, a route enabled, the signer set and without code. PQ-17 INFORMATIONAL, a candidate on bytecode evidence,
    with open questions: an upgrade the explorer lists after the block, the team, and whose funds pass through.
    Fix: set a new API signer before the key''s account takes real code. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: the open function's one ecrecover result must equal the stored API signer; the owner's setApiSigner writes that slot; no ERC-1271; stated live: unpaused, route enabled; candidate"
  claims: "44326b4f2bf6db8927c15057b0caba101745ccbe976ea7424e14e02e35b29c88"
related: []
---

## What happens

Its order-opening function requires an ECDSA signature from the stored API signer. If that account takes real code, new orders are refused until the owner sets a new signer; an EIP-7702 delegation keeps working. The path is live: opening is unpaused, a route is enabled and the signer has no code.

## Evidence

- The [logic code](https://etherscan.io/address/0x5ba63b122df1539020d1ab11b3bd25f12effc304#code) recovers the order signature with ecrecover and reverts unless the result equals the stored API signer.
- [This proxy](https://etherscan.io/address/0xcf3dd769701f90cbea3e88bcbce2400e217e4772) stores API signer 0xe1b7c224226af41a1fd619ab91c3a8ce7a28e427; its owner, an account without code, can replace it with setApiSigner.

## Reviewer notes

### Mechanism

The proxy runs logic 0x5ba63b12...c304 (unverified; read from its bytecode, offsets in brackets). Function 0x376bce76(user, order, signature) takes the reentrancy lock, reverts with OpenPaused() when the flag in slot 5 is set [0x2c73], checks the order's deadline and that the route mapping (slot 2, keyed by the order's chain id and a 32-byte key) has an entry with its open flag set [0x2cbd-0x2cf8]. It hashes the text gum:intent:open:v6, the chain id, this address, the user, the user's counter and the order [0x430f], wraps the hash as an Ethereum signed message [0x2eb7], recovers the 65-byte signature with ecrecover, all gas forwarded [0x54fa, 0x56a4-0x56f4], and reverts with 0x88b40947 unless the result equals slot 4 [0x2ef8]. Only then does it take the caller's deposit and store the order. The recovery has this one call site. setApiSigner [0x3d04] runs the owner check [0x473f], refuses zero and writes slot 4. setOpenPaused(bool) [0x2357], the route setter 0x8e3d0e77 and upgradeToAndCall run the same owner check, so the owner can pause, close a route, reopen either, or change the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size test for a signer with code: neither selector form is in the logic code, and the open function reads no code size of the signer.
- Ruled out: a second way to open an order without the signature: the order's fields are written only inside 0x376bce76 [0x32a8-0x3690]; elsewhere an order is only deleted [0x426f]. Read from bytecode; no check re-runs it.
- Ruled out: a fixed gas amount at the recovery: GAS precedes the STATICCALL to address 1 [0x56f3].
- Ruled out: a signature another party already acted on: the quote is checked before any deposit is taken and carries a deadline, so a refused open costs only gas.
- Ruled out: a sender's gas limit failing under the change alone: the dossier lists no replay for this address; not judged.
- Ruled out: the route key is from the calldata of 0xd52472c6...6c50 (block 26,349,331), which ran on earlier logic (the explorer lists an upgrade at block 26,391,175); cited for the key only.

### Questions

- Blockscout lists an upgradeToAndCall from the owner at block 26,477,057, after this card's block. Does today's logic still compare the recovered address with a stored API signer that setApiSigner replaces? It needs the EIP-1967 slot and that code read after the block, which this lane's gateway does not give.
- Which team runs this contract? The code is unverified; the only lead is the text gum:intent:open:v6 in the signed hash. Name and project are left empty.
- Whose funds pass through (left empty)? The open function takes the caller's deposit, read from bytecode only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
