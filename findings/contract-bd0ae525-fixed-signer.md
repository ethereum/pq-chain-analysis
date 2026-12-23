---
id: contract-bd0ae525-fixed-signer
format: 2
title: An NFT party cannot buy or list once its fixed admin key has real code
status: confirmed
severity: INFORMATIONAL
justification: Members send what one fixed key signs; with real code there the calls fail. The admin can reopen this closed party.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 71
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the admin key's account takes real code, close open parties so members can redeem, and use a new admin key.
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
  note: "tools/verify_card.py, another model, from --prepare: Purchase and marketplace approval recover to the constant admin and members send them; the admin can reopen the closed party but cannot be vouched for in a member's transaction."
  claims: "155d5d3e57de4b461190a21dbb1bf6ba6570f5a004c7aba1a5fcc526801c60ba"
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchase and marketplace approval recover to the constant admin and members send them; the admin can reopen the closed party but cannot be vouched for in a member's transaction."
  claims: "1acb1302fe6d0500aa4e52a0b3857b03b2e50085221ed95ecd1b3c765bd0906a"
related: []
unfixed: third-party
checks:
- id: admin
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  fn: proxyAdmin()(address)
  is: '0xccab4577f1c989228735a34eefc8c9f2df5c354c'
  says: the party names its admin, a constant
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: bought
  tx: '0x2989e93a76774db62ae6501d8f4d777d9adfcc5218edfd05a6918571c96f22fa'
  to: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  ok: true
  says: a member bought the NFT for the party with a signed order
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: listed
  tx: '0x96c4aa262ddfbd2ce4866a2c2792ffb398250c57e0bde276bb7082ab8d5bc994'
  to: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  ok: true
  says: a member approved a marketplace with a signature
  for:
  - what
  - notes
- id: list-real
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  data: '0x7a41b571000000000000000000000000f8ebf7f021571b3d21008b4987b7a95f143c682afe5b45f74fd8ee9d187a5ae248a44b5e83f44e0d1a607d657c8e5d95d64ec28200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041c1e70ffe62f8967beb31bda034c3765fe8922e7ba25299195e7aa44115e6e09f2974a32fedbdfa55d22e67589200bd319a6aac0c56df76d39b69f3ec26a936ca1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x1111111111111111111111111111111111111122'
  says: a third party can still submit that signed approval
  for:
  - what
  - notes
- id: list-other-key
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  data: '0x7a41b571000000000000000000000000f8ebf7f021571b3d21008b4987b7a95f143c682afe5b45f74fd8ee9d187a5ae248a44b5e83f44e0d1a607d657c8e5d95d64ec282000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d5980611b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signatures don't match
  from: '0x1111111111111111111111111111111111111122'
  says: the same approval signed by another key is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  fn: getState()(uint8)
  is: '4'
  says: the party is in state 4, closed
  for:
  - what
  - justification
  - notes
- id: reopen
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  data: '0x56de96db0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0xccab4577f1c989228735a34eefc8c9f2df5c354c'
  says: the admin can set it back to its first state by a direct call
  for:
  - what
  - justification
  - notes
- id: reopen-other
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  data: '0x56de96db0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only admin
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - notes
- id: shares
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  fn: totalSupply()(uint256)
  is: '250'
  says: members still hold 250 units of the party token
  for:
  - whose
  - notes
- id: burn
  call: '0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa'
  fn: burn(uint256)()
  args:
  - 1
  is: 0x
  from: '0x82e8b69e8a38f7c625c8b91a4e56f00c1d75f644'
  says: a member burns party tokens and takes its share of the ETH without a signature
  for:
  - what
  - justification
  - whose
  - notes
- id: no-setter
  selector: '0x6e2fad195d01e8dd08c8bc2709b5a70c5dafbfd9'
  fn: setAdmin(address)
  absent: true
  says: the code has no function that sets another admin
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0x6e2fad195d01e8dd08c8bc2709b5a70c5dafbfd9'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

Members pool ETH here to buy an NFT. They send the purchase, and later the marketplace approval, each signed by one admin key fixed in the code. If that key's account takes real code, both calls fail and a member cannot make it vouch. The party is closed now; the admin can reopen it.

## Evidence

- [A member](https://etherscan.io/tx/0x2989e93a76774db62ae6501d8f4d777d9adfcc5218edfd05a6918571c96f22fa) bought the NFT with an order the admin signed; an approval signed by another key is refused.
- The [decompiled party code](code/d939102ed6d6075536de94caefe3eb5f459fc6307f1d2e12ebe695574f410aee.sol) compares the signer with one constant address and has no function that replaces it.

## Reviewer notes

### Mechanism

The address is a small proxy to 0x6e2fad195d01e8dd08c8bc2709b5a70c5dafbfd9. The purchase (0x49fb1f1a) and the approval of a marketplace (0x7a41b571) recover an ECDSA signature and compare it with the constant 0xccab4577f1c989228735a34eefc8c9f2df5c354c ("Unauthorized! Signatures don't match."); neither checks the caller. burn pays a member its share without a signature once the party is closed. The admin sets the state and the token rate by direct calls, so with real code at its key it could still close an unfilled party and let members redeem. Nothing is locked for good.

### Checks

- eth_getCode at block 26,660,000: 132 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xbd0ae525c7e61042b64197e73878cc3cf3c6afaa: not verified
- value at block 26,660,000: 0.05 ETH + 0 priced tokens = $71
- The purchase was sent by 0xe7b6c934, which is not the admin.
- Ruled out: an ERC-1271 path, a setter for the admin.
- Members can still redeem 0.0475 ETH with burn, which needs no signature.

### History

- 2026-12-23: second reader: added the burn check, so the members' unsigned exit is backed.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the decompiled code and the calls for #4702 and filed. #4673 had set the row aside because the money is the operator's; the test is who sends and who loses.
