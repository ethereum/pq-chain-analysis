---
id: presale-b5f2b7d8-fixed-signer
format: 2
title: 'Presale: dormant claims need a fixed signer without real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, participants lose their deposit or claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0xb5f2b7d8936cc1455b23b178fdb053591996af27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
value:
  usd: 50564
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer 0x3033…82c2 without real code while participants may still need to deposit or claim.
evidence_level: source
checks:
- id: signer
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  line: 691
  has: address constant SIGNER = 0x303353275c411449A92F5509766F5b8a815282C2;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  line: 738
  has: recover(signature) == SIGNER
  says: the recovered address must equal SIGNER
  for:
  - evidence-1
  - what
- id: claim
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  lines:
  - 825
  - 826
  has: _verifySignature(abi.encode(block.chainid, address(this), "claim"), signature);
  says: claim needs the signer's signature
  for:
  - action
  - justification
  - notes
  - what
- id: signer-code
  code: '0x303353275c411449a92f5509766f5b8a815282c2'
  is: empty
  says: the signer has no code
  for:
  - action
  - evidence-2
  - justification
- id: finalize-reverts
  call: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  fn: finalize()()
  from: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  reverts: true
  says: finalize reverts when the owner calls it
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  is: '50614013886'
  says: the sale holds 50,614 USDT
  for:
  - what
  - whose
- id: unclaimed
  call: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  fn: whitelistDeposits(address)(uint256)
  args:
  - '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  is: '50614013886'
  says: all of it is participants' unclaimed deposits
  for:
  - what
  - whose
- id: supply
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no sale token exists yet
  for:
  - what
- id: tok-owner
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: owner()(address)
  is: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  says: the sale token's owner is the Presale's owner
  for:
  - what
- id: set-minter
  selector: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: setMinter(address)
  says: the sale token has setMinter
  for:
  - what
- id: no-1271
  bytecode: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b5f2b7d8-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Presale: deposits and claims need an ECDSA signature from a signer fixed in code. finalize reverts
    even for the owner, so the 50,614 USDT is stuck today whatever the signer does; claim has no finalized gate
    and could still pay if the token''s owner funds the presale, and then needs the signer: liveness. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. The first refuter''s objection was applied by the author; a second refuter checked
    the claim path and agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: participants send the key's signature and lose the deposit or claim; SIGNER is a constant; the USDT has no exit anyway; they cannot make the key vouch"
  claims: "0fa282dc1a2c27ad234f6c829a74525d25520224be59b35a98387d1319a0446c"
related: []
---

## What happens

Deposits and claims need an ECDSA signature of a signer fixed in the code. If its account takes real code, participants lose both and cannot make it vouch. The sale is dormant: finalize reverts for the owner, and claims pay only if the token's owner mints sale tokens to it.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xb5f2b7d8936cc1455b23b178fdb053591996af27#code) requires the recovered address to equal the constant SIGNER.
- The signer [0x3033…82c2](https://etherscan.io/address/0x303353275c411449a92f5509766f5b8a815282c2) has no code at the block.

## Reviewer notes

### Mechanism

SIGNER is a constant (Presale.sol, line 691). _verifySignature (line 738) recovers with ECDSA and requires SIGNER; deposit (749) and claim (825-826) call it. claim pays a share of the Presale's sale-token balance. At the block finalize, called by the owner, reverts, the sale token's supply is 0, and the USDT has no other exit. The sale token's owner is the Presale's owner, a live account, and the token has setMinter, so sale tokens could still reach the Presale; claims would then need SIGNER. No setter or upgrade path exists for SIGNER. Amended text: participants send the key's signature and lose their deposit or claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The 50,614 USDT has no exit whatever the signer does, because finalize reverts, so impact stays liveness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the final selector is absent from the code.
- Ruled out: a setter for SIGNER: it is a constant and the contract is not a proxy.
- Ruled out: the signer locking the USDT: it is already without an exit because finalize reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
