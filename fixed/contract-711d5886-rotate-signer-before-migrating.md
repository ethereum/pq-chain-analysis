---
id: contract-711d5886-rotate-signer-before-migrating
format: 2
title: Wallet owners and upgrade signers must rotate keys before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner takes real code; both key sets can be rotated first, the upgrade signers
  only by an upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x711d58868565768065182af4956f749e816835a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x711d58868565768065182af4956f749e816835a8#code
  proxy_of: '0x08c62acbf0952af586c1757e1f22991369eca370'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, replace its key in the owner list and, by a 2-of-2 signed upgrade,
  among the upgrade signers.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000008c62acbf0952af586c1757e1f22991369eca370'
  says: the proxy runs the implementation at 0x08c62acb
  for:
  - evidence-1
- id: ecdsa
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 600060018d86868660405160008152602001604052604051612a71
  says: the signature routine calls the ecrecover precompile (address 1) for each signature
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 5369676e6572206973206e6f74206f776e6572
  says: a recovered signer that is not an owner makes the call revert with 'Signer is not owner'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-final
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a contract signer through final ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 20c13b0b
  absent: true
  says: the implementation never asks a contract signer through legacy ERC-1271
  for:
  - evidence-1
  - what
- id: threshold
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the signature threshold the routine compares with (slot 6) is 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold-code
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 6006548110156128fa
  says: the routine requires at least as many signatures as slot 6 holds
  for:
  - what
- id: owner-count
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the owner count (slot 7) is 2
  for:
  - action
  - evidence-2
  - what
- id: add-writes
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: '6007600081548092919061114290'
  says: addOwners increments the owner count in slot 7 after marking each new owner
  for:
  - action
- id: remove-writes
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 4e6f206f776e657273206c65667420616374697665
  says: removeOwners unmarks owners and refuses to leave none ('No owners left active')
  for:
  - action
- id: addowners-sig
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 610ee5828888612841
  says: addOwners runs the threshold signature routine before changing owners
  for:
  - action
  - justification
- id: removeowners-sig
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: '610983828888612841'
  says: removeOwners runs the threshold signature routine before changing owners
  for:
  - action
  - justification
- id: add-self
  call: '0x711d58868565768065182af4956f749e816835a8'
  data: '0x283d8d240000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x711d58868565768065182af4956f749e816835a8'
  reverts_with: Not enough signatures provided
  says: 'addOwners with one signature is refused at the proxy: it needs more signatures than one'
  for:
  - what
- id: add-other
  call: '0x711d58868565768065182af4956f749e816835a8'
  data: '0x283d8d240000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Invalid caller address
  says: an address that is neither an owner nor the wallet cannot call addOwners
  for:
  - notes
- id: initialized
  call: '0x711d58868565768065182af4956f749e816835a8'
  data: '0xfc4f67a800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Contract is already initialized
  says: the proxy is initialized, so its owner set cannot be reset by initialize
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x711d58868565768065182af4956f749e816835a8'
  is: '0'
  says: the proxy holds no ETH
  for:
  - evidence-2
- id: proxy-threshold
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the proxy's own upgrade signature threshold is 2
  for:
  - action
  - justification
  - what
- id: proxy-threshold-code
  bytecode: '0x711d58868565768065182af4956f749e816835a8'
  has: 7f1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c589
  says: the proxy code reads its upgrade threshold from its own namespace (this hash minus 1)
  for:
  - evidence-2
  - what
- id: proxy-owner-code
  bytecode: '0x711d58868565768065182af4956f749e816835a8'
  has: 7f7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  says: the proxy code reads its upgrade signer flags from its own namespace (this hash minus 1)
  for:
  - evidence-2
  - what
- id: proxy-no-1271
  bytecode: '0x711d58868565768065182af4956f749e816835a8'
  has: 1626ba7e
  absent: true
  says: the proxy never asks a contract signer through ERC-1271
  for:
  - what
- id: proxy-exec-one-sig
  call: '0x711d58868565768065182af4956f749e816835a8'
  data: '0xd4fa4534000000000000000000000000711d58868565768065182af4956f749e816835a8000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe600000000000000000000000008c62acbf0952af586c1757e1f22991369eca370000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Not enough signatures provided
  says: an upgrade through the proxy's execute needs more than one upgrade signer's signature
  for:
  - action
  - justification
  - upgradeable
  - what
- id: impl-no-proxy-threshold
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c589
  absent: true
  says: the implementation never refers to the proxy's upgrade threshold namespace
  for:
  - action
  - evidence-2
  - justification
- id: impl-no-proxy-owners
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the implementation never refers to the proxy's upgrade signer namespace, so owner changes do not rotate
    the upgrade signers
  for:
  - action
  - evidence-2
  - justification
- id: owner-a-impl
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0xe846ef434e62413da142b63c7a2906576518f2abba7ee6fc1d0ba034334c6ddc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x00554ccc is a wallet owner (mapping at slot 0)
  for:
  - what
- id: owner-b-impl
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0xb54ac6a88b33ce7358a6dd5b777f90bcd7a739b9e59ea25432acb4c52a131da2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x618bccf8 is a wallet owner (mapping at slot 0)
  for:
  - what
- id: owner-a-proxy
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x00554ccc is an upgrade signer in the proxy's own set
  for:
  - action
  - what
- id: owner-b-proxy
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '0xb6c1c7a87d79bd721528c13310f321210105136879f59684e0189d81e6d77b48'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x618bccf8 is an upgrade signer in the proxy's own set
  for:
  - action
  - what
- id: owner-a-code
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: owner 0x00554ccc has no code today
  for:
  - justification
- id: owner-b-code
  code: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: empty
  says: owner 0x618bccf8 has no code today
  for:
  - justification
- id: eth-multisig
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 6115d6828686612841
  says: the ETH withdrawal 0x4c5fe53f runs the threshold signature routine
  for:
  - what
- id: eth-limit-code
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 6005548511156117c9
  says: the ETH withdrawal 0x52712770 refuses amounts above slot 5
  for:
  - what
- id: eth-limit
  storage: '0x711d58868565768065182af4956f749e816835a8'
  slot: '5'
  is: '0x000000000000000000000000000000000000000000000000008e1bc9bf040000'
  says: slot 5 holds 0.04 ETH
  for:
  - what
- id: eth-onesig
  bytecode: '0x08c62acbf0952af586c1757e1f22991369eca370'
  has: 611848818585612eb4
  says: the ETH withdrawal 0x52712770 uses the routine that needs only one owner signature
  for:
  - what
- id: proxy-upgrade
  selector: '0x711d58868565768065182af4956f749e816835a8'
  fn: upgradeTo(address)
  says: the proxy has an upgrade function
  for:
  - upgradeable
- id: proxy-selfcall
  bytecode: '0x711d58868565768065182af4956f749e816835a8'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461038757
  says: upgradeTo (at 0x319) requires the caller to be the proxy itself, which only its signed execute can be
  for:
  - action
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-711d5886, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/justification: rotating a key with addOwners/removeOwners leaves the proxy''s separate
    2-of-2 upgrade signer set (its own namespaced slots, checked by execute before upgradeTo) unchanged; the card
    should say the upgrade signers must also be rotated, which only a 2-of-2 signed upgrade can do, before an owner
    migrates; what-2: besides owner changes, upgrades (and transfers above the 0.04 ETH single-signature limit)
    also stop when one owner migrates (the card was edited after this answer)'
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17 migration notice: a 2-of-2 multisig whose owners are also the proxy''s
    2-of-2 upgrade signers; owner changes never touch the upgrade set, so both must be rotated before either key''s
    account takes real code. The refuter objected that the card missed the upgrade set and what else stops (upgrades,
    withdrawals above 0.04 ETH); the author corrected both and verify_card accepted the corrected card.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: ecrecover-only owner routine (threshold 2, no 1271), both owners in both sets, proxy execute needs 2 sigs, impl never writes proxy signer namespace"
  claims: "4fb469c06aeca0df0492a7e3beb485f63f46ceb2f7dac82973e7cf123e803500"
related: []
---

## What happens

This multisig wallet pays out, changes owners and upgrades only on ECDSA signatures; its 2 owners are also its 2 upgrade signers, and each set needs both. If one owner takes real code, owner changes, upgrades and withdrawals above 0.04 ETH stop; an EIP-7702 delegation keeps working.

## Evidence

- The [code behind this proxy](https://etherscan.io/address/0x08c62acbf0952af586c1757e1f22991369eca370#code) recovers each signature with ecrecover, requires an owner, and never asks a contract by ERC-1271.
- The [proxy](https://etherscan.io/address/0x711d58868565768065182af4956f749e816835a8#code) has 2 owners, a threshold of 2 and no ETH; it checks its upgrade signers itself, which owner changes never touch.

## Reviewer notes

### Mechanism

The proxy delegates unknown calls to the EIP-1967 implementation. addOwners (0x283d8d24) and removeOwners (0x19db1e34) need an owner or the wallet as caller, the owner-change nonce, and the routine at 0x2841: at least slot-6 (2) signatures, each recovered by ecrecover, strictly increasing and marked in the owner mapping at slot 0; they then set or clear owners and move the count in slot 7. ETH withdrawals use the same routine (0x4c5fe53f), or one owner signature for up to slot 5 = 0.04 ETH (0x52712770). The proxy itself has execute (0xd4fa4534): it requires target = the proxy, recovers signatures with ecrecover, needs at least the threshold at keccak(0x1f71..)-1 (2), each signer flagged under base keccak(0x7205..)-1, then self-calls; upgradeTo/upgradeToAndCall accept only self-calls. The proxy's only SSTOREs are the implementation slot and the execute nonce, and the implementation never names those two namespaces, so only an upgrade to code that writes them changes the upgrade signers. Owners 0x00554ccc and 0x618bccf8 are set in both sets and have no code at block 26,438,999. A remaining owner can still sign withdrawals up to 0.04 ETH per call, so funds are not locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector appears in the implementation, and the final one is absent from the proxy.
- Ruled out: a rated effect under EIP-8151 alone: the precompile calls forward all remaining gas (GAS before STATICCALL), so no fixed gas amount breaks them; both owners have no code today.
- Ruled out: the implementation address itself: it was settled separately as not affected, never initialized there; this card is the proxy in use.
- Ruled out: funds-locked as impact: after one owner migrates, the other can still withdraw up to 0.04 ETH per call with its own signature, and the wallet holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
