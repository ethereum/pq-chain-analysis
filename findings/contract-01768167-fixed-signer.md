---
id: contract-01768167-fixed-signer
format: 2
title: Coin holders cannot sell here once the fixed sequencer key has real code
status: confirmed
severity: CRITICAL
justification: Each sale needs a ticket by one fixed key; with real code there, holders cannot sell, vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/71766c2df2cd6c5fc1ad5a6e3af1cb55d96cfde4bee1314361d2a181069622ec.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the sequencer a key account; if it takes real code, make sure that code can still call graduate.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The ticket recovers to the fixed sequencer and names the caller; only the sequencer graduates, so holders have no exit once its key has code."
  claims: "2b345adc1bc46339540296b5d54290164317aa116f67e074f501983bbf43926e"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "621cdab00cafdc00d681cf47b2f8bdea3aeac468464af76523b9442987277bfe"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and header facts re-ran ok, no other card covers this issue; only the sequencer's graduate call moves the ETH and it names its own recipient, so holders have no exit: CRITICAL by R3/R4."
  claims: "621cdab00cafdc00d681cf47b2f8bdea3aeac468464af76523b9442987277bfe"
related: []
unfixed: third-party
checks:
- id: sequencer
  bytecode: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  has: 9b37c0af2f923b963a018911e821cc8b2ca5d361
  says: the contract names its sequencer, a constant
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: sold
  tx: '0x1bdc6d0bea11de899b75fbd7d5ffeda3c94e8ee61cf2dcc75e55f32d271b4723'
  to: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  ok: true
  says: a holder sold with a ticket
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: bought
  tx: '0x5b4e20a953409fca5708801fe856d63b5686b49ca25cc16643841c7c0784b15d'
  to: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  ok: true
  says: a buyer paid ETH in with a ticket
  for:
  - what
  - whose
  - notes
- id: sell-ok
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  data: '0xa90fbfb40000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000003fff87e39afab5c8000000000000000000000000000000000000000000000000000000014b2869bdc38a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ade704f00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418ba138a9abc36716fe29a6f4d3e90b0ba79d2d98053165774db9631ed158e9a17404f18750d1f7768c50e8ae181df812a68affdfa720f2e4afd620d34d6a15fe1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26272245
  is: 0x
  from: '0x6d98c4d75d696a5f1ae33152f0aef5139a387b69'
  says: the real sale passes one block before it was mined
  for:
  - notes
- id: sell-altered
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  data: '0xa90fbfb40000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000003fff87e39afab5c8000000000000000000000000000000000000000000000000000000014b2869bdc38a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ade704f00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418ba13819abc36716fe29a6f4d3e90b0ba79d2d98053165774db9631ed158e9a17404f18750d1f7768c50e8ae181df812a68affdfa720f2e4afd620d34d6a15fe1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26272245
  reverts_with: signer
  from: '0x6d98c4d75d696a5f1ae33152f0aef5139a387b69'
  says: the same sale with one digit of the signature changed is refused for its signer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sell-stranger
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  data: '0xa90fbfb40000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000003fff87e39afab5c8000000000000000000000000000000000000000000000000000000014b2869bdc38a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ade704f00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418ba138a9abc36716fe29a6f4d3e90b0ba79d2d98053165774db9631ed158e9a17404f18750d1f7768c50e8ae181df812a68affdfa720f2e4afd620d34d6a15fe1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26272245
  reverts_with: signer
  from: '0x1111111111111111111111111111111111111122'
  says: a stranger cannot use the holder's ticket, because it names its caller
  for:
  - what
  - notes
- id: not-graduated
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  fn: graduated()(bool)
  is: 'false'
  says: the coin has not graduated at the block
  for:
  - what
  - notes
- id: graduate
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  data: '0x515d198f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111122'
  is: 0x
  from: '0x9b37c0af2f923b963a018911e821cc8b2ca5d361'
  says: the sequencer can graduate the coin by a direct call
  for:
  - what
  - evidence-3
  - action
  - notes
- id: graduate-other
  call: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  data: '0x515d198f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111122'
  reverts_with: auth
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - justification
  - notes
  - evidence-3
- id: no-setter
  selector: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  fn: setSequencer(address)
  absent: true
  says: the code has no function that replaces the sequencer
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: nonce
  nonce: '0x9b37c0af2f923b963a018911e821cc8b2ca5d361'
  is: 0
  says: the sequencer has never sent a transaction
  for:
  - notes
- id: no-1271
  bytecode: '0x0176816786f55a17e49e29c52a16138fb6d10a23'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This curve holds the ETH that buyers of a coin paid in. A holder sells by sending a ticket signed by one key fixed in the code. If that key's account takes real code, the sale is refused and the holder cannot make it vouch. The ETH stays until the key itself graduates the coin.

## Evidence

- [A holder](https://etherscan.io/tx/0x1bdc6d0bea11de899b75fbd7d5ffeda3c94e8ee61cf2dcc75e55f32d271b4723) sold with such a ticket; with one digit of its signature changed the call fails with "signer".
- The [decompiled code](code/71766c2df2cd6c5fc1ad5a6e3af1cb55d96cfde4bee1314361d2a181069622ec.sol) names one sequencer, a constant, and has no function that replaces it.
- The [curve](https://etherscan.io/address/0x0176816786f55a17e49e29c52a16138fb6d10a23) lets only the sequencer graduate the coin, by a direct call without a signature.

## Reviewer notes

### Mechanism

Buy (0xaf06f6eb, payable) and sell (0xa90fbfb4) each take a ticket with an EIP-712 signature (TICKET_TYPEHASH, at most 600 seconds) that names the caller. It must recover to the constant sequencer 0x9b37c0af2f923b963a018911e821cc8b2ca5d361. Graduation (0x515d198f) is a caller check on the same address: it ends the curve and sends the ETH to an address the sequencer names. So with real code at the key a holder has no exit of its own, and what happens to the ETH is up to the sequencer. claimCreator and claimPlatform pay only the fees set aside for those two.

### Checks

- eth_getCode at block 26,660,000: 4,744 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x0176816786f55a17e49e29c52a16138fb6d10a23: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: an ERC-1271 path, a setter for the sequencer, an upgrade.

### History

- 2026-12-23: second reader: read the disassembly and every guard; added the sequencer nonce, no-setter and ticket-caller checks, and reworded the action.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the decompiled code and the calls for #4702 and filed. #4673 had set the row aside because the money is the operator's; the test is who sends and who loses.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
