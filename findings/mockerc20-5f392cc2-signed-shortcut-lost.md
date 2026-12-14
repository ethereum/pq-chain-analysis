---
id: mockerc20-5f392cc2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  name: MockERC20
  code: verified
  code_url: https://etherscan.io/address/0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c#code
  copies: 2
  family: 1967c91baa4ef440c9d9a37109160e5a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve before moving the account to real code, instead of relying on a permit signature.
evidence_level: bytecode
checks:
- id: live
  call: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '1099511627776'
  - '28'
  - '0x5dbdc52ffd49ed88e7dfb9bf792801ca47549cfb718b42efe487feb7dca3e9bf'
  - '0x06ddfdb32830d115c6a8ccb52d039243233f4acd52f88f138731a945b5f3e791'
  says: a permit signed by the owner's own key is accepted (the call returns without reverting)
  is: 0x
  for:
  - what
- id: bad
  call: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '1099511627776'
  - '27'
  - '0xb85ff81a98815f4d0b61b15cceba744dcf5da8edfa5e6d6af957d78b7980f069'
  - '0x1bc9e3baaea15c808555376162d8641ecbb1073e445c0e23f61df851179a44f1'
  says: a permit signed by a different key is refused when the named owner has no code
  reverts_with: '0xddafbaef'
  for:
  - evidence-1
- id: badstub
  call: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '1099511627776'
  - '27'
  - '0xb85ff81a98815f4d0b61b15cceba744dcf5da8edfa5e6d6af957d78b7980f069'
  - '0x1bc9e3baaea15c808555376162d8641ecbb1073e445c0e23f61df851179a44f1'
  says: the same refused permit is still refused when the named owner has code that answers the ERC-1271 magic value
  reverts_with: '0xddafbaef'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the holder's direct approve succeeds from an account with that same code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  fn: totalSupply()(uint256)
  args: []
  is: '1393796574908163946346000838784596303675393'
  says: the total supply read at the block
  for:
  - what
- id: code
  code: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  is: contract
  says: the address holds contract code that no source page shows
  for:
  - evidence-1
- id: name
  source: '0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c'
  file: lib/solady/test/utils/mocks/MockERC20.sol
  line: 9
  has: contract MockERC20 is ERC20, Brutalizer {
  says: the verified source declares the contract MockERC20
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5f392cc2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts/evidence-1: header says Code: verified but the evidence bullet and dossier say no verified
    source (bytecode only); fix the code field to bytecode; checks bad/live: the test owner is an EIP-7702 delegation,
    not an account with no code; wording only, the card sentences hold (the card was edited after this answer)'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence): permit accepts the owner''s ECDSA signature
    only, approve works; live (supply nonzero); the refuter''s objection (the evidence bullet said no verified source
    while the header said verified) was fixed by dropping that phrase.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the owner's ECDSA key: badstub (wrong-key permit still reverts with an ERC-1271-answering stub at the owner) and approve (still succeeds) back every sentence; name via source line 9."
  claims: "a63ff2efdc385cede0851739de190c0e4eced0d0e82e554ac136a8d5a52fd379"
related: []
---

## What happens

The token accepts a permit signed by the owner's own key, and its total supply is not zero. A holder whose account takes real code can no longer sign a permit: the signature is not asked of that account through ERC-1271. The holder's direct approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x5f392cc2fa57de4e741d20fa1ef0d9e8179ca84c#code): a permit with a wrong signature is refused even when the named owner has code that answers ERC-1271.

## Reviewer notes

### Mechanism

live: a permit from the owner's key is accepted. bad and badstub: the same wrong-key permit reverts with and without code at the owner that answers the magic value, so no ERC-1271 answer is used. approve: the direct approve succeeds from that account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a differential with the owner's code answering ERC-1271 (badstub) still refuses, so the signed path is not asked through ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
